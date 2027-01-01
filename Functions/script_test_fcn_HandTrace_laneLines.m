% script_test_fcn_HandTrace_laneLines.m
% tests fcn_HandTrace_laneLines.m
%
% IVSG template: test script v1.3 (2026-12-28)

% REVISION HISTORY:
%
% 2027_01_01 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - first write of the code

% TO-DO:
%
% 2027_01_01 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


%% Set up the workspace
close all

%% Code demos start here
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%   _____                              ____   __    _____          _
%  |  __ \                            / __ \ / _|  / ____|        | |
%  | |  | | ___ _ __ ___   ___  ___  | |  | | |_  | |     ___   __| | ___
%  | |  | |/ _ \ '_ ` _ \ / _ \/ __| | |  | |  _| | |    / _ \ / _` |/ _ \
%  | |__| |  __/ | | | | | (_) \__ \ | |__| | |   | |___| (_) | (_| |  __/
%  |_____/ \___|_| |_| |_|\___/|___/  \____/|_|    \_____\___/ \__,_|\___|
%
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Demos%20Of%20Code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figures start with 1

close all;
fprintf(1,'Figure: 1XXXXXX: DEMO cases\n');

%% DEMO case: a road with two lanes, one each way
figNum = 10001;
titleString = sprintf('DEMO case: a road with two lanes, one each way');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% The center line of the road beside the test track, about
centerLine = [40.86387 -77.83840; 40.86308 -77.83787; 40.86227 -77.83731; 40.86146 -77.83652];

% The call, exactly as you would type it:
%   centerLine    - latitude, longitude, in degrees, one row per point
%   LanesForward  - lanes in the direction of the points
%   LanesBackward - lanes the other way
%   LaneWidth     - in meters
%   FigNum        - the figure to plot in (omit it for no plot)
lines = fcn_HandTrace_laneLines(centerLine, LanesForward=1, LanesBackward=1, LaneWidth=3.6, FigNum=figNum);

% For automatic testing only: check the results
assert(isequal({lines.Paint},{'White right edge line','Double solid yellow','White right edge line'}));
assert(isequal([lines.Offset],[-3.6 0 3.6]));
assert(max(abs(lines(2).LatLon-centerLine),[],'all')<1e-12);
assert(~isempty(findall(groot,'Type','figure','Number',figNum)));

%% Check assertions for basic path operations and function testing
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                              _   _
%      /\                     | | (_)
%     /  \   ___ ___  ___ _ __| |_ _  ___  _ __  ___
%    / /\ \ / __/ __|/ _ \ '__| __| |/ _ \| '_ \/ __|
%   / ____ \\__ \__ \  __/ |  | |_| | (_) | | | \__ \
%  /_/    \_\___/___/\___|_|   \__|_|\___/|_| |_|___/
%
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Assertions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figures start with 2

close all;
fprintf(1,'Figure: 2XXXXXX: TEST cases\n');

%% TEST case: lines are on the correct side, at the correct distance
figNum = 20001;
titleString = sprintf('TEST case: lines are on the correct side, at the correct distance');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% Northward: right is east. 0.001 degree of latitude here is 111.04 m (WGS84)
lines = fcn_HandTrace_laneLines([40.86 -77.83; 40.861 -77.83],LanesForward=2,LanesBackward=0,LaneWidth=3.5);
assert(all(lines(3).LatLon(:,2)>-77.83));
metersEast = (lines(3).LatLon(1,2)+77.83)*111320*cosd(40.86);
assert(abs(metersEast-7)<0.05);
assert(isequal({lines.Paint},{'Yellow left edge line','Broken white','White right edge line'}));

% Eastward: right is south
lines = fcn_HandTrace_laneLines([40.86 -77.83; 40.86 -77.829],LanesForward=1,LanesBackward=0,LaneWidth=10);
assert(abs((40.86-lines(2).LatLon(1,1))*111040-10)<0.05);

%% TEST case: lanes keep their width around a right-angle bend
figNum = 20002;
titleString = sprintf('TEST case: lanes keep their width around a right-angle bend');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% North, then east: the corner of the right line is east and south of the bend
lines = fcn_HandTrace_laneLines([40.86 -77.83; 40.861 -77.83; 40.861 -77.829],LanesForward=1,LanesBackward=0,LaneWidth=4);
corner = (lines(2).LatLon(2,:)-[40.861 -77.83]).*[111040 111320*cosd(40.86)];
assert(all(abs(corner-[-4 4])<0.05));

%% TEST case: a point clicked twice changes nothing
figNum = 20003;
titleString = sprintf('TEST case: a point clicked twice changes nothing');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

once = fcn_HandTrace_laneLines([40.86 -77.83; 40.861 -77.83]);
twice = fcn_HandTrace_laneLines([40.86 -77.83; 40.861 -77.83; 40.861 -77.83]);
assert(isequal(once,twice));

%% TEST case: every kind of paint is in the list of standard markings
figNum = 20004;
titleString = sprintf('TEST case: every kind of paint is in the list of standard markings');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

markings = fcn_HandTrace_standardMarkings;
for ith_forward = 0:3
    for ith_backward = (ith_forward==0):3
        lines = fcn_HandTrace_laneLines([40.86 -77.83; 40.861 -77.83],LanesForward=ith_forward,LanesBackward=ith_backward);
        assert(isequal(numel(lines),ith_forward+ith_backward+1));
        assert(all(ismember({lines.Paint},{markings.Name})));
    end
end

%% TEST case: shoulders lie outside the lanes, each with its own width, and have no paint
figNum = 20005;
titleString = sprintf('TEST case: shoulders lie outside the lanes, each with its own width, and have no paint');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

lines = fcn_HandTrace_laneLines([40.86 -77.83; 40.861 -77.83],LaneWidth=3,ShoulderLeft=1,ShoulderRight=2.5);
assert(max(abs([lines.Offset]-[-4 -3 0 3 5.5]))<1e-12);
assert(isequal({lines.Paint},{'','White right edge line','Double solid yellow','White right edge line',''}));
metersEast = (lines(end).LatLon(1,2)+77.83)*111320*cosd(40.86);
assert(abs(metersEast-5.5)<0.05);

%% TEST case: wrong inputs are errors
figNum = 20006;
titleString = sprintf('TEST case: wrong inputs are errors');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

good = [40.86 -77.83; 40.861 -77.83];
badCases = {
    {[40 -77]};                                 % one point
    {[40 -77; 41 NaN]};                         % not a number
    {good, 'LanesForward', 1.5};                % half a lane
    {good, 'LanesForward', 0, 'LanesBackward', 0}; % no lanes
    {good, 'ShoulderLeft', -1};                 % less than none
    {good, 'LaneWidth', 0}};                    % no width
for ith_case = 1:numel(badCases)
    errorID = '';
    try
        fcn_HandTrace_laneLines(badCases{ith_case}{:});
    catch ME
        errorID = ME.identifier;
    end
    assert(startsWith(errorID,'HandTrace:laneLines:bad'),'case %.0f: error ID %s',ith_case,errorID);
end

%% Fast Mode Tests
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%  ______        _     __  __           _        _______        _
% |  ____|      | |   |  \/  |         | |      |__   __|      | |
% | |__ __ _ ___| |_  | \  / | ___   __| | ___     | | ___  ___| |_ ___
% |  __/ _` / __| __| | |\/| |/ _ \ / _` |/ _ \    | |/ _ \/ __| __/ __|
% | | | (_| \__ \ |_  | |  | | (_) | (_| |  __/    | |  __/\__ \ |_\__ \
% |_|  \__,_|___/\__| |_|  |_|\___/ \__,_|\___|    |_|\___||___/\__|___/
%
%
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Fast%20Mode%20Tests
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figures start with 8

close all;
fprintf(1,'Figure: 8XXXXXX: FAST mode cases\n');

%% Basic fast mode: the same result, without the checks and the plot
figNum = 80001;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
centerLine = [40.86 -77.83; 40.861 -77.83];
assert(isequal(fcn_HandTrace_laneLines(centerLine,FigNum=-1),fcn_HandTrace_laneLines(centerLine)));

%% BUG cases
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%  ____  _    _  _____
% |  _ \| |  | |/ ____|
% | |_) | |  | | |  __    ___ __ _ ___  ___  ___
% |  _ <| |  | | | |_ |  / __/ _` / __|/ _ \/ __|
% | |_) | |__| | |__| | | (_| (_| \__ \  __/\__ \
% |____/ \____/ \_____|  \___\__,_|___/\___||___/
%
% See: http://patorjk.com/software/taag/#p=display&v=0&f=Big&t=BUG%20cases
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% All bug case figures start with the number 9

% close all;

%% BUG
% (none yet)

%% Fail conditions
if 1==0

    %% Fails because a line needs two points
    fcn_HandTrace_laneLines([40.86 -77.83]);

end


%% Functions follow
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   ______                _   _
%  |  ____|              | | (_)
%  | |__ _   _ _ __   ___| |_ _  ___  _ __  ___
%  |  __| | | | '_ \ / __| __| |/ _ \| '_ \/ __|
%  | |  | |_| | | | | (__| |_| | (_) | | | \__ \
%  |_|   \__,_|_| |_|\___|\__|_|\___/|_| |_|___/
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Functions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
