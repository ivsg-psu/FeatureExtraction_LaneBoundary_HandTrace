function roads = fcn_HandTrace_roadsFromPaths(paths, options)
% fcn_HandTrace_roadsFromPaths
% Turns the paths that vehicles take into roads: paths side by side become the
% lanes of one road.
%
% A path alone is taken as the middle of a road with one lane each way. Two
% or more paths side by side are one road: each path is a lane, its direction
% is the lane's direction, and the center line runs between the two
% directions. If all go the same way, the road is one-way.
%
% FORMAT:
%
%       roads = fcn_HandTrace_roadsFromPaths(paths, ...
%           (MaxDistance=maxDistance), (FigNum=figNum))
%
% INPUTS:
%
%      paths: a cell array; each cell is one path, N x 2, [latitude
%      longitude] in degrees, with N at least 2, in the direction vehicles
%      drive
%
%     (OPTIONAL INPUTS, given as Name=Value pairs)
%
%      MaxDistance: how far apart two paths can be, on average, and still be
%      neighbor lanes of one road, in meters. Default is 6.
%
%      FigNum: the number of the figure to plot the roads in. Default is []:
%      no plot. If set to -1, no plot, and the input checks are skipped.
%
% OUTPUTS:
%
%      roads: a structure array, one entry per road, with the fields
%        CenterLine    - N x 2, [latitude longitude]
%        LanesForward  - lanes in the direction of the center line
%        LanesBackward - lanes the other way
%        LaneWidth     - in meters: the distance between the paths, to the
%                        nearest foot, if that is a usual lane width (2.5 to
%                        4.5 m); otherwise 12 ft
%        Paths         - which paths it was made from
%
% DEPENDENCIES:
%
%      fcn_HandTrace_laneLines
%
% EXAMPLES:
%
%       See the script:
%       script_test_fcn_HandTrace_roadsFromPaths for a full test suite.
%
% This function was written on 2027_01_01 by S. Brennan (drafted with Claude)
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.2 (2026-12-16)

% REVISION HISTORY:
%
% 2027_01_01 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - wrote the code, for fcn_HandTrace_labelArea: in its first use, one path
%   % per direction gave two roads on top of each other

% TO-DO:
%
% 2027_01_01 by Sean Brennan, sbrennan@psu.edu
% - split paths where they part, at junctions


% Declare the inputs. This block only names the inputs and sets the
% option defaults. The real input checks are in the gated section below,
% which can be skipped with FigNum=-1 or with the
% MATLABFLAG_HANDTRACE_FLAG_CHECK_INPUTS environment variable.
arguments
    paths
    options.MaxDistance = 6   % meters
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
        if ~iscell(paths)
            error('HandTrace:roadsFromPaths:badInput', 'The paths must be a cell array, one path in each cell.');
        end
        for ith_path = 1:numel(paths)
            path = paths{ith_path};
            if ~isnumeric(path) || size(path,2)~=2 || size(path,1)<2 || any(~isfinite(path(:)))
                error('HandTrace:roadsFromPaths:badInput', 'Each path must be at least two rows of [latitude longitude].');
            end
        end
        if ~isnumeric(options.MaxDistance) || ~isscalar(options.MaxDistance) || ~(options.MaxDistance>0)
            error('HandTrace:roadsFromPaths:badOption', 'MaxDistance must be one positive number, in meters.');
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

foot = 0.3048;            % meters
usualWidth = 12*foot;
roads = repmat(struct('CenterLine',zeros(0,2),'LanesForward',1,'LanesBackward',1,'LaneWidth',usualWidth,'Paths',[]),0,1);
numPaths = numel(paths);

% In meters, [east north], all from the same origin
inMeters = cell(1,numPaths);
lengths = zeros(1,numPaths);
for ith_path = 1:numPaths
    origin = paths{1}(1,:);
    inMeters{ith_path} = (paths{ith_path}(:,[2 1])-origin([2 1])).*[111320*cosd(origin(1)) 111040];
    lengths(ith_path) = sum(vecnorm(diff(inMeters{ith_path},1,1),2,2));
end

% Which paths run side by side? The shorter one of a pair decides.
areNeighbors = false(numPaths);
for first = 1:numPaths
    for second = first+1:numPaths
        if lengths(first)<=lengths(second)
            [sideways, ~, overlap] = fcn_INTERNAL_beside(inMeters{first},inMeters{second});
        else
            [sideways, ~, overlap] = fcn_INTERNAL_beside(inMeters{second},inMeters{first});
        end
        isBeside = overlap>=0.8 && mean(abs(sideways))<=options.MaxDistance && max(abs(sideways))<=1.5*options.MaxDistance;
        areNeighbors(first,second) = isBeside;
        areNeighbors(second,first) = isBeside;
    end
end

% Neighbors of neighbors belong to the same road
groupOfPath = conncomp(graph(areNeighbors));
for ith_group = 1:max([groupOfPath 0])
    members = find(groupOfPath==ith_group);
    road = struct('CenterLine',paths{members(1)},'LanesForward',1,'LanesBackward',1,'LaneWidth',usualWidth,'Paths',members);
    if numel(members)>1
        % The longest path is the measure (the first one of about equal
        % length): how far to its right is each path (negative: to the left),
        % and does it go the same way?
        longest = find(lengths(members)>=0.95*max(lengths(members)),1);
        reference = members(longest);
        offsets = zeros(1,numel(members));
        isForward = true(1,numel(members));
        for ith_member = 1:numel(members)
            if members(ith_member)~=reference
                [sideways, sameWay] = fcn_INTERNAL_beside(inMeters{members(ith_member)},inMeters{reference});
                offsets(ith_member) = mean(sideways);
                isForward(ith_member) = sameWay>0;
            end
        end

        % Paths drawn nearly on top of each other are one lane
        forward = fcn_INTERNAL_lanes(offsets(isForward));
        backward = fcn_INTERNAL_lanes(offsets(~isForward));
        road.LanesForward = numel(forward);
        road.LanesBackward = numel(backward);
        spacing = diff(sort([forward backward]));
        if ~isempty(spacing) && median(spacing)>=2.5 && median(spacing)<=4.5
            road.LaneWidth = round(median(spacing)/foot)*foot;
        end

        % The center line: between the two directions, or the left edge of a
        % one-way road
        if isempty(backward)
            centerOffset = min(forward)-road.LaneWidth/2;
        else
            centerOffset = (min(forward)+max(backward))/2;
        end
        road.CenterLine = paths{reference};
        if abs(centerOffset)>0.01
            lines = fcn_HandTrace_laneLines(paths{reference},LanesForward=1,LanesBackward=1,LaneWidth=abs(centerOffset),FigNum=-1);
            road.CenterLine = lines(2+sign(centerOffset)).LatLon;
        end
    end
    roads(end+1,1) = road; %#ok<AGROW>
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
    mapAxes = geoaxes(figHandle);
    geobasemap(mapAxes,'satellite');
    hold(mapAxes,'on');
    for ith_path = 1:numPaths
        geoplot(mapAxes,paths{ith_path}(:,1),paths{ith_path}(:,2),'.-','Color',[0.35 0.65 1],'LineWidth',2,'DisplayName',sprintf('Path %.0f',ith_path));
    end
    for ith_road = 1:numel(roads)
        geoplot(mapAxes,roads(ith_road).CenterLine(:,1),roads(ith_road).CenterLine(:,2),'.-','Color',[1 0.6 0.1],'LineWidth',3,'DisplayName',sprintf('Road %.0f',ith_road));
    end
    legend(mapAxes,'Location','best');
    title(mapAxes,'Paths, and the center lines of their roads');
end

if flag_do_debug
    fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end

end % Ends main function

%% Functions follow
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   ______                _   _
%  |  ____|              | | (_)
%  | |__ _   _ _ __   ___| |_ _  ___  _ __  ___
%  |  __| | | | '_ \ / __| __| |/ _ \| '_ \/ __|
%  | |  | |_| | | | | (__| |_| | (_) | | | \__ \
%  |_|   \__,_|_| |_|\___|\__|_|\___/|_| |_|___/
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Functions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% fcn_INTERNAL_beside
function [sideways, sameWay, overlap] = fcn_INTERNAL_beside(path, reference)
% Walks along a path and looks sideways at the reference: how far to the right
% of it the path is, whether both go the same way (1, or -1), and which part
% of the path has the reference beside it (0 to 1)

% A place every 2 m or so along the path, and the direction there
steps = diff(path,1,1);
stepLengths = vecnorm(steps,2,2);
steps = steps(stepLengths>0,:); starts = path([stepLengths>0; false],:); stepLengths = stepLengths(stepLengths>0);
places = zeros(0,2); headings = zeros(0,2);
for ith_step = 1:numel(stepLengths)
    along = linspace(0,1,max(2,ceil(stepLengths(ith_step)/2)+1))';
    places = [places; starts(ith_step,:)+along*steps(ith_step,:)]; %#ok<AGROW>
    headings = [headings; repmat(steps(ith_step,:)/stepLengths(ith_step),numel(along),1)]; %#ok<AGROW>
end

% The nearest point of the reference, and its direction there
pieces = diff(reference,1,1);
pieceLengths = vecnorm(pieces,2,2);
pieceStarts = reference([pieceLengths>0; false],:); pieces = pieces(pieceLengths>0,:)./pieceLengths(pieceLengths>0); pieceLengths = pieceLengths(pieceLengths>0);
numPieces = numel(pieceLengths);
sideways = zeros(0,1); agreement = zeros(0,1);
for ith_place = 1:size(places,1)
    toPlace = places(ith_place,:)-pieceStarts;
    along = sum(toPlace.*pieces,2);
    nearest = pieceStarts+min(max(along,0),pieceLengths).*pieces;
    [~, piece] = min(vecnorm(places(ith_place,:)-nearest,2,2));
    isPastEnd = (piece==1 && along(1)<-1) || (piece==numPieces && along(end)>pieceLengths(end)+1);
    if ~isPastEnd
        sideways(end+1,1) = toPlace(piece,1)*pieces(piece,2)-toPlace(piece,2)*pieces(piece,1); %#ok<AGROW>
        agreement(end+1,1) = sum(headings(ith_place,:).*pieces(piece,:)); %#ok<AGROW>
    end
end
overlap = numel(sideways)/size(places,1);
sameWay = 1;
if mean(agreement)<0, sameWay = -1; end
if isempty(sideways), sideways = Inf; end
end % Ends fcn_INTERNAL_beside

%% fcn_INTERNAL_lanes
function lanes = fcn_INTERNAL_lanes(offsets)
% One value per lane: offsets less than 1.5 m apart are the same lane
offsets = sort(offsets);
if isempty(offsets)
    lanes = zeros(1,0);
    return
end
lane = cumsum([1 diff(offsets)>=1.5]);
lanes = accumarray(lane',offsets',[],@mean)';
end % Ends fcn_INTERNAL_lanes
