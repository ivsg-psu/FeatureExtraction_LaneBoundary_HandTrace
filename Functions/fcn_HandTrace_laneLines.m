function lines = fcn_HandTrace_laneLines(centerLine, options)
% fcn_HandTrace_laneLines
% From a road's center line and its lanes, gives the line at each lane border.
%
% Each border comes with the paint that is usual there, as a first guess:
% double yellow between the two directions, broken white between lanes that go
% the same way, white at the edges of the road. It is a guess from the number
% of lanes only, not from the picture: a person has to check it.
%
% FORMAT:
%
%       lines = fcn_HandTrace_laneLines(centerLine, ...
%           (LanesForward=lanesForward), (LanesBackward=lanesBackward), ...
%           (LaneWidth=laneWidth), (ShoulderLeft=shoulderLeft), ...
%           (ShoulderRight=shoulderRight), (FigNum=figNum))
%
% INPUTS:
%
%      centerLine: the line that separates the two directions, an N x 2 list
%      of [latitude longitude] in degrees, with N at least 2. "Forward" is the
%      direction from the first point to the last one. On a one-way road, it
%      is the left edge.
%
%     (OPTIONAL INPUTS, given as Name=Value pairs)
%
%      LanesForward: the number of lanes that go forward; they lie to the
%      right of the center line. Default is 1.
%
%      LanesBackward: the number of lanes that go backward; they lie to the
%      left. 0 means a one-way road. Default is 1.
%
%      LaneWidth: the width of each lane, in meters. Default is 3.6576,
%      which is 12 ft exactly, the usual width in the US.
%
%      ShoulderLeft, ShoulderRight: the width of the paved shoulder on each
%      side, seen forward, in meters. Default is 0: no shoulder.
%
%      FigNum: the number of the figure to plot the lines in. Default is []:
%      no plot. If set to -1, no plot, and the input checks are skipped.
%
% OUTPUTS:
%
%      lines: a structure array, one entry per lane border, and one per outer
%      edge of a shoulder, from the left edge of the road to the right edge,
%      with the fields
%        LatLon  - the line, N x 2, [latitude longitude] in degrees
%        Offset  - its distance from the center line, in meters; positive is
%                  to the right, seen forward
%        Paint   - the usual paint there, a name that
%                  fcn_HandTrace_standardMarkings lists; '' at the outer
%                  edge of a shoulder, where there usually is none
%
% DEPENDENCIES:
%
%      (none)
%
% EXAMPLES:
%
%       See the script:
%       script_test_fcn_HandTrace_laneLines for a full test suite.
%
% This function was written on 2027_01_01 by S. Brennan (drafted with Claude)
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.2 (2026-12-16)

% REVISION HISTORY:
%
% 2027_01_01 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - wrote the code, for fcn_HandTrace_labelArea
% - added shoulders, each with its own width; the usual lane is 12 ft exactly

% TO-DO:
%
% 2027_01_01 by Sean Brennan, sbrennan@psu.edu
% - lanes that start or end along the road, and lanes of different widths


% Declare the inputs. This block only names the inputs and sets the
% option defaults. The real input checks are in the gated section below,
% which can be skipped with FigNum=-1 or with the
% MATLABFLAG_HANDTRACE_FLAG_CHECK_INPUTS environment variable.
arguments
    centerLine
    options.LanesForward = 1
    options.LanesBackward = 1
    options.LaneWidth = 12*0.3048   % meters; 12 ft
    options.ShoulderLeft = 0        % meters
    options.ShoulderRight = 0       % meters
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
        if ~isnumeric(centerLine) || size(centerLine,2)~=2 || size(centerLine,1)<2 || any(~isfinite(centerLine(:)))
            error('HandTrace:laneLines:badInput', 'The center line must be at least two rows of [latitude longitude].');
        end
        counts = {options.LanesForward, options.LanesBackward};
        for ith_count = 1:2
            count = counts{ith_count};
            if ~isnumeric(count) || ~isscalar(count) || ~(count>=0 && count<=10) || count~=round(count)
                error('HandTrace:laneLines:badOption', 'LanesForward and LanesBackward must be whole numbers from 0 to 10.');
            end
        end
        if options.LanesForward+options.LanesBackward==0
            error('HandTrace:laneLines:badOption', 'The road must have at least one lane.');
        end
        if ~isnumeric(options.LaneWidth) || ~isscalar(options.LaneWidth) || ~(options.LaneWidth>0 && options.LaneWidth<20)
            error('HandTrace:laneLines:badOption', 'LaneWidth must be one number, in meters, between 0 and 20.');
        end
        shoulders = {options.ShoulderLeft, options.ShoulderRight};
        for ith_side = 1:2
            if ~isnumeric(shoulders{ith_side}) || ~isscalar(shoulders{ith_side}) || ~(shoulders{ith_side}>=0 && shoulders{ith_side}<20)
                error('HandTrace:laneLines:badOption', 'ShoulderLeft and ShoulderRight must each be one number, in meters, from 0 to 20.');
            end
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
isRepeat = [false; all(diff(centerLine,1,1)==0,2)];
centerLine = centerLine(~isRepeat,:);
if size(centerLine,1)<2
    error('HandTrace:laneLines:badInput', 'The center line must have at least two different points.');
end

% Meters per degree, here (WGS84 ellipsoid): good enough for an area of a few km
origin = centerLine(1,:);
equatorRadius = 6378137; eccentricitySquared = 0.00669437999014;
bend = 1-eccentricitySquared*sind(origin(1))^2;
metersPerDegree = pi/180*equatorRadius*[(1-eccentricitySquared)/bend^1.5, cosd(origin(1))/sqrt(bend)]; % north, east

% The center line in meters: [east north]
northEast = (centerLine-origin).*metersPerDegree;
eastNorth = northEast(:,[2 1]);

% At each point, the direction to the right of the road. At a bend it is halfway
% between the two sides, and longer, so that the lanes keep their width.
segments = diff(eastNorth,1,1);
segments = segments./vecnorm(segments,2,2);
rightOfSegment = [segments(:,2) -segments(:,1)];
before = rightOfSegment([1 1:end],:);
after = rightOfSegment([1:end end],:);
toTheRight = before+after;
toTheRight = toTheRight./max(vecnorm(toTheRight,2,2),eps);
stretch = 1./max(sum(toTheRight.*before,2),0.5); % at most twice as long, at a sharp bend
toTheRight = toTheRight.*stretch;

% The lines, from the left edge to the right one
numBack = options.LanesBackward;
numAhead = options.LanesForward;
borders = -numBack:numAhead;
lines = repmat(struct('LatLon',zeros(0,2),'Offset',0,'Paint',''), numel(borders), 1);
for ith_line = 1:numel(borders)
    offset = borders(ith_line)*options.LaneWidth;
    shifted = eastNorth+offset*toTheRight;
    lines(ith_line).LatLon = origin+shifted(:,[2 1])./metersPerDegree;
    lines(ith_line).Offset = offset;

    % The usual paint there
    if borders(ith_line)==0 && numBack>0 && numAhead>0
        paint = 'Double solid yellow';
    elseif ith_line==1 && numBack==0
        paint = 'Yellow left edge line';   % one-way road
    elseif ith_line==1 || ith_line==numel(borders)
        % The right edge, for the traffic beside it. A road whose lanes all
        % go backward has its left edge, seen that way, at the other end.
        if numAhead==0 && ith_line==numel(borders)
            paint = 'Yellow left edge line';
        else
            paint = 'White right edge line';
        end
    else
        paint = 'Broken white';
    end
    lines(ith_line).Paint = paint;
end

% The outer edges of the shoulders, beyond the lanes
outerEdge = struct('LatLon',zeros(0,2),'Offset',0,'Paint','');
if options.ShoulderLeft>0
    outerEdge.Offset = -numBack*options.LaneWidth-options.ShoulderLeft;
    shifted = eastNorth+outerEdge.Offset*toTheRight;
    outerEdge.LatLon = origin+shifted(:,[2 1])./metersPerDegree;
    lines = [outerEdge; lines];
end
if options.ShoulderRight>0
    outerEdge.Offset = numAhead*options.LaneWidth+options.ShoulderRight;
    shifted = eastNorth+outerEdge.Offset*toTheRight;
    outerEdge.LatLon = origin+shifted(:,[2 1])./metersPerDegree;
    lines = [lines; outerEdge];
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
    for ith_line = 1:numel(lines)
        lineColor = [1 1 1];
        if contains(lower(lines(ith_line).Paint),'yellow'), lineColor = [1 0.8 0]; end
        lineStyle = '-';
        if contains(lines(ith_line).Paint,'Broken'), lineStyle = '--'; end
        lineName = lines(ith_line).Paint;
        if isempty(lineName), lineName = 'Edge of the shoulder (no paint)'; lineColor = [0.3 1 0.8]; end
        geoplot(mapAxes, lines(ith_line).LatLon(:,1), lines(ith_line).LatLon(:,2), lineStyle, ...
            'Color',lineColor, 'LineWidth',2, 'DisplayName',lineName);
    end
    legend(mapAxes,'Location','best');
    title(mapAxes,'The borders of the lanes, with their usual paint');
end

if flag_do_debug
    fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end

end % Ends main function
