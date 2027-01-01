% script_test_fcn_HandTrace_roadsFromPaths.m
% tests fcn_HandTrace_roadsFromPaths.m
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

%% DEMO case: one path in each direction makes one road
figNum = 10001;
titleString = sprintf('DEMO case: one path in each direction makes one road');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% Two paths on the road beside the test track, about 3 m apart
southward = [40.86308 -77.83760; 40.86227 -77.83708];
northward = [40.86228 -77.83705; 40.86309 -77.83757];

% The call, exactly as you would type it:
%   paths  - a cell array with one path per cell: latitude, longitude
%   FigNum - the figure to plot in (omit it for no plot)
roads = fcn_HandTrace_roadsFromPaths({southward, northward}, FigNum=figNum);

% For automatic testing only: check the results
assert(isscalar(roads));
assert(roads.LanesForward==1 && roads.LanesBackward==1);
assert(isequal(roads.Paths,[1 2]));
% The center line runs between them
halfway = (southward+northward([2 1],:))/2;
assert(max(abs(roads.CenterLine-halfway),[],'all')<5e-6);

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

%% TEST case: a path alone is the middle of a two-way road
figNum = 20001;
titleString = sprintf('TEST case: a path alone is the middle of a two-way road');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

path = [40.86 -77.83; 40.861 -77.83];
roads = fcn_HandTrace_roadsFromPaths({path});
assert(isequal(roads.CenterLine,path));
assert(isequal([roads.LanesForward roads.LanesBackward roads.LaneWidth],[1 1 12*0.3048]));
assert(isempty(fcn_HandTrace_roadsFromPaths({})));

%% TEST case: lanes are counted, each way, with their width
figNum = 20002;
titleString = sprintf('TEST case: lanes are counted, each way, with their width');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% Northward lanes at 0 and 3.5 m; southward lanes at -3.5 and -7 m (to the west)
lon = @(meters) -77.83+meters/(111320*cosd(40.86));
north = @(meters) [40.86 lon(meters); 40.861 lon(meters)];
south = @(meters) flipud(north(meters));
roads = fcn_HandTrace_roadsFromPaths({south(-7), north(0), south(-3.5), north(3.5)});
assert(isscalar(roads));
assert(abs(roads.LaneWidth-11*0.3048)<1e-9);   % 3.5 m is 11.5 ft; the nearest foot is 11
center = (mean(roads.CenterLine(:,2))+77.83)*111320*cosd(40.86);
assert(abs(center+1.75)<0.02);
assert(roads.LanesForward==2 && roads.LanesBackward==2);

%% TEST case: two lanes the same way are a one-way road, with its center line at the left edge
figNum = 20003;
titleString = sprintf('TEST case: two lanes the same way are a one-way road, with its center line at the left edge');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

roads = fcn_HandTrace_roadsFromPaths({north(0), north(3.6)});
assert(roads.LanesForward==2 && roads.LanesBackward==0);
center = (mean(roads.CenterLine(:,2))+77.83)*111320*cosd(40.86);
assert(abs(center+6*0.3048)<0.02);

%% TEST case: crossing paths, and paths far apart, stay separate roads
figNum = 20004;
titleString = sprintf('TEST case: crossing paths, and paths far apart, stay separate roads');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

eastward = [40.8605 -77.831; 40.8605 -77.829];
roads = fcn_HandTrace_roadsFromPaths({north(0), eastward, north(30)});
assert(isequal(numel(roads),3));
% One after the other, in line: also two roads
roads = fcn_HandTrace_roadsFromPaths({north(0), north(0)+[0.0012 0]});
assert(isequal(numel(roads),2));

%% TEST case: wrong inputs are errors
figNum = 20005;
titleString = sprintf('TEST case: wrong inputs are errors');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

badCases = {{path}, {{[40 -77]}}, {{path},'MaxDistance',-1}};
for ith_case = 1:numel(badCases)
    errorID = '';
    try
        fcn_HandTrace_roadsFromPaths(badCases{ith_case}{:});
    catch ME
        errorID = ME.identifier;
    end
    assert(startsWith(errorID,'HandTrace:roadsFromPaths:bad'),'case %.0f: error ID %s',ith_case,errorID);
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
assert(isequal(fcn_HandTrace_roadsFromPaths({path},FigNum=-1),fcn_HandTrace_roadsFromPaths({path})));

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

    %% Fails because the paths must be in a cell array
    fcn_HandTrace_roadsFromPaths([40.86 -77.83; 40.861 -77.83]);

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
