function edges = fcn_HandTrace_pavementEdges(region, picture, centerLine, options)
% fcn_HandTrace_pavementEdges
% Where the pavement ends on each side of a road, measured from its center
% line, in the region that fcn_HandTrace_findPavement found.
%
% It looks across the road at every meter. Where the region goes on past the
% farthest place looked at, as at a driveway, or where it does not cover the
% lanes, that side has no edge there, and the places around it count instead.
%
% FORMAT:
%
%       edges = fcn_HandTrace_pavementEdges(region, picture, centerLine, ...
%           (LaneSpan=laneSpan), (Reach=reach), (FigNum=figNum))
%
% INPUTS:
%
%      region, picture: as fcn_HandTrace_findPavement gives them
%
%      centerLine: the center line of the road, N x 2, [latitude longitude]
%      in degrees, with N at least 2. "Right" is right of it, seen from the
%      first point to the last one.
%
%     (OPTIONAL INPUTS, given as Name=Value pairs)
%
%      LaneSpan: from where to where the lanes lie, [left right], in meters
%      from the center line; positive is to the right. Default is
%      [-3.6576 3.6576]: one lane of 12 ft on each side.
%
%      Reach: how far beyond the lanes to look, in meters. Default is 6.5,
%      a little more than a shoulder of 20 ft.
%
%      FigNum: the number of the figure to plot the edges in. Default is []:
%      no plot. If set to -1, no plot, and the input checks are skipped.
%
% OUTPUTS:
%
%      edges: a structure. Each field has two entries, left and right:
%        Offset - 1 x 2, the median distance from the center line, in meters,
%                 positive to the right; NaN if that side was not found
%        Spread - 1 x 2, how much it varies: the range of its middle half, in
%                 meters
%        Share  - 1 x 2, the share of the road where that edge was found, from
%                 0 to 1
%        Lines  - 1 x 2 cell array: the edge as a line, N x 2, [latitude
%                 longitude], a point about every 20 m; empty if that side was
%                 found on less than 30% of the road
%
% DEPENDENCIES:
%
%      Image Processing Toolbox
%
% EXAMPLES:
%
%       See the script:
%       script_test_fcn_HandTrace_pavementEdges for a full test suite.
%
% This function was written on 2027_01_01 by S. Brennan (drafted with Claude)
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.2 (2026-12-16)

% REVISION HISTORY:
%
% 2027_01_01 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - wrote the code, for fcn_HandTrace_labelArea

% TO-DO:
%
% 2027_01_01 by Sean Brennan, sbrennan@psu.edu
% - say where the width changes, such as at a turn lane


% Declare the inputs. This block only names the inputs and sets the
% option defaults. The real input checks are in the gated section below,
% which can be skipped with FigNum=-1 or with the
% MATLABFLAG_HANDTRACE_FLAG_CHECK_INPUTS environment variable.
arguments
    region
    picture
    centerLine
    options.LaneSpan = [-1 1]*12*0.3048   % meters; one lane of 12 ft on each side
    options.Reach = 6.5                   % meters beyond the lanes
    options.FigNum = []       % Figure to plot in; [] for no plot, -1 to also skip the checks
end

%% Debugging and Input checks

% Check if flag_max_speed set. This occurs if the FigNum option is given
% a value of -1, which is not a valid figure number.
flag_max_speed = 0; % The default. This runs code with all error checking
if isequal(options.FigNum,-1)
    flag_do_debug = 0; % Flag to plot the results for debugging
    flag_check_inputs = 0; % Flag to perform input checking
    flag_max_speed = 1;
else
    % Check to see if we are externally setting debug mode to be "on"
    flag_do_debug = 0; % Flag to plot the results for debugging
    flag_check_inputs = 1; % Flag to perform input checking
    MATLABFLAG_HANDTRACE_FLAG_CHECK_INPUTS = getenv("MATLABFLAG_HANDTRACE_FLAG_CHECK_INPUTS");
    MATLABFLAG_HANDTRACE_FLAG_DO_DEBUG = getenv("MATLABFLAG_HANDTRACE_FLAG_DO_DEBUG");
    if ~isempty(MATLABFLAG_HANDTRACE_FLAG_CHECK_INPUTS) && ~isempty(MATLABFLAG_HANDTRACE_FLAG_DO_DEBUG)
        flag_do_debug = str2double(MATLABFLAG_HANDTRACE_FLAG_DO_DEBUG);
        flag_check_inputs  = str2double(MATLABFLAG_HANDTRACE_FLAG_CHECK_INPUTS);
    end
end

% flag_do_debug = 1;

if flag_do_debug % If debugging is on, print on entry/exit to the function
    st = dbstack; %#ok<*UNRCH>
    fprintf(1,'STARTING function: %s, in file: %s\n',st(1).name,st(1).file);
end

%% check input arguments?
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   _____                   _
%  |_   _|                 | |
%    | |  _ __  _ __  _   _| |_ ___
%    | | | '_ \| '_ \| | | | __/ __|
%   _| |_| | | | |_) | |_| | |_\__ \
%  |_____|_| |_| .__/ \__,_|\__|___/
%              | |
%              |_|
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Inputs
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
if 0==flag_max_speed
    if flag_check_inputs
        % The option names are checked by the arguments block above
        if ~isstruct(region) || ~isfield(region,'Mask') || ~isstruct(picture) || ~all(isfield(picture,{'Image','XLimits','YLimits'})) || ...
                ~isequal(size(region.Mask),size(picture.Image,[1 2]))
            error('HandTrace:pavementEdges:badInput', 'The region and the picture must come from one call of fcn_HandTrace_findPavement.');
        end
        if ~isnumeric(centerLine) || size(centerLine,2)~=2 || size(centerLine,1)<2 || any(~isfinite(centerLine(:)))
            error('HandTrace:pavementEdges:badInput', 'The center line must be at least two rows of [latitude longitude].');
        end
        if ~isnumeric(options.LaneSpan) || ~isequal(size(options.LaneSpan),[1 2]) || ~(options.LaneSpan(1)<options.LaneSpan(2))
            error('HandTrace:pavementEdges:badOption', 'The LaneSpan option must be [left right], in meters, with left below right.');
        end
        if ~isnumeric(options.Reach) || ~isscalar(options.Reach) || ~(options.Reach>0 && options.Reach<100)
            error('HandTrace:pavementEdges:badOption', 'The Reach option must be one number, in meters, between 0 and 100.');
        end
    end
end

% Does user want to show the plots?
flag_do_plots = 0; % Default is to NOT show plots
if (0==flag_max_speed) && ~isempty(options.FigNum)
    flag_do_plots = 1;
end

%% Main code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _
%  |  \/  |     (_)
%  | \  / | __ _ _ _ __
%  | |\/| |/ _` | | '_ \
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Points clicked twice have no direction: keep one of them
centerLine = centerLine([true; any(diff(centerLine,1,1)~=0,2)],:);
if size(centerLine,1)<2
    error('HandTrace:pavementEdges:badInput', 'The center line must have at least two different points.');
end

% The center line on the map's own plane, in meters on the ground: [east north].
% The map stretches everything by the same factor here, so right angles stay.
stretch = cosd(mean(centerLine(:,1)));
toPlane = @(latLon) stretch*6378137*[deg2rad(latLon(:,2)) asinh(tand(latLon(:,1)))];
toLatLon = @(plane) [atand(sinh(plane(:,2)/stretch/6378137)) rad2deg(plane(:,1)/stretch/6378137)];
points = toPlane(centerLine);
along = [0; cumsum(vecnorm(diff(points,1,1),2,2))];

% One place every meter, and the direction to the right of the road there
stations = linspace(0,along(end),max(ceil(along(end)),2))';
places = interp1(along,points,stations);
directions = diff(points,1,1)./diff(along);
piece = min(discretize(stations,along),size(directions,1));
toTheRight = [directions(piece,2) -directions(piece,1)];

% Look across the road, every 5 cm: is it pavement?
stepAcross = 0.05;
offsets = options.LaneSpan(1)-options.Reach:stepAcross:options.LaneSpan(2)+options.Reach;
east = places(:,1)+toTheRight(:,1).*offsets;
north = places(:,2)+toTheRight(:,2).*offsets;
columns = floor((east/stretch-picture.XLimits(1))/diff(picture.XLimits)*size(picture.Image,2))+1;
rows = floor((picture.YLimits(2)-north/stretch)/diff(picture.YLimits)*size(picture.Image,1))+1;
isInside = columns>=1 & columns<=size(picture.Image,2) & rows>=1 & rows<=size(picture.Image,1);
isPaved = false(size(columns));
isPaved(isInside) = region.Mask(sub2ind(size(region.Mask),rows(isInside),columns(isInside)));

% In each look, the piece of pavement that covers most of the lanes. Gaps up to
% 0.6 m, such as a yellow line between two lanes, do not split it.
offsetFound = nan(numel(stations),2);
isLane = offsets>options.LaneSpan(1) & offsets<options.LaneSpan(2);
longestGap = round(0.6/stepAcross);
for ith_station = 1:numel(stations)
    found = find(isPaved(ith_station,:));
    if isempty(found), continue, end
    breaks = find(diff(found)>longestGap);
    firsts = found([1 breaks+1]); lasts = found([breaks numel(found)]);
    covered = zeros(size(firsts));
    for ith_piece = 1:numel(firsts)
        covered(ith_piece) = nnz(isLane(firsts(ith_piece):lasts(ith_piece)));
    end
    [mostCovered, best] = max(covered);
    if mostCovered==0, continue, end
    % An edge at the end of the look is no edge: the pavement goes on. An edge
    % more than 0.6 m inside the lanes is a part that was not found.
    if firsts(best)>1 && offsets(firsts(best))<options.LaneSpan(1)+0.6
        offsetFound(ith_station,1) = offsets(firsts(best));
    end
    if lasts(best)<numel(offsets) && offsets(lasts(best))>options.LaneSpan(2)-0.6
        offsetFound(ith_station,2) = offsets(lasts(best));
    end
end

edges = struct('Offset',[NaN NaN], 'Spread',[NaN NaN], 'Share',[0 0], 'Lines',{cell(1,2)});
for ith_side = 1:2
    thisSide = offsetFound(:,ith_side);
    isFound = isfinite(thisSide);
    edges.Share(ith_side) = mean(isFound);
    if ~any(isFound), continue, end
    edges.Offset(ith_side) = median(thisSide(isFound));
    edges.Spread(ith_side) = iqr(thisSide(isFound));
    if edges.Share(ith_side)<0.3, continue, end

    % The line: the median of 11 m around each place, so that a pole's shadow or
    % a tuft of grass does not show; a point every 20 m or so, and at each bend
    smooth = movmedian(thisSide,11,'omitnan');
    known = isfinite(smooth);
    smooth = interp1(stations(known),smooth(known),stations,'linear','extrap');
    smooth = min(max(smooth,min(thisSide)),max(thisSide));   % no wild ends
    wanted = unique([linspace(0,along(end),max(ceil(along(end)/20),1)+1)'; along(2:end-1)]);
    linePoints = interp1(stations,places+smooth.*toTheRight,wanted);
    edges.Lines{ith_side} = toLatLon(linePoints);
end

%% Plot the results (for debugging)?
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   _____       _
%  |  __ \     | |
%  | |  | | ___| |__  _   _  __ _
%  | |  | |/ _ \ '_ \| | | |/ _` |
%  | |__| |  __/ |_) | |_| | (_| |
%  |_____/ \___|_.__/ \__,_|\__, |
%                            __/ |
%                           |___/
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

if flag_do_plots
    figHandle = figure(options.FigNum);
    clf(figHandle);
    sideAxes = axes(figHandle);
    plot(sideAxes,stations,offsetFound(:,1),'.',stations,offsetFound(:,2),'.');
    hold(sideAxes,'on');
    yline(sideAxes,options.LaneSpan,'-','edge of the lanes');
    grid(sideAxes,'on');
    xlabel(sideAxes,'Along the road [m]');
    ylabel(sideAxes,'From the center line, positive to the right [m]');
    legend(sideAxes,{'Left edge of the pavement','Right edge of the pavement'},'Location','best');
    title(sideAxes,'The edges of the pavement, one look across the road per meter');
end

if flag_do_debug
    fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end

end % Ends main function
