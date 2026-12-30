% script_test_fcn_HandTrace_openTracingMap.m
% tests fcn_HandTrace_openTracingMap.m
%
% IVSG template: test script v1.3 (2026-12-28)

% REVISION HISTORY:
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - first write of the code

% TO-DO:
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu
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

%% DEMO case: the test track, with the full list of features
figNum = 10001;
titleString = sprintf('DEMO case: the test track, with the full list of features');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% The call, exactly as you would type it:
%   MapCenter - the middle of the map: latitude, longitude, in degrees
%   ZoomLevel - how close the map is; larger is closer
%   FigNum    - the figure to use (omit it for a new one)
figHandle = fcn_HandTrace_openTracingMap(MapCenter=[40.8637 -77.8345], ZoomLevel=16.5, FigNum=figNum);

% For automatic testing only: check the results
% Check variable types and sizes
assert(isscalar(figHandle));
assert(isgraphics(figHandle,'figure'));
assert(isequal(figHandle.Number,figNum));

% The map is where it was asked to be
mapAxes = findobj(figHandle,'Type','geoaxes');
assert(isscalar(mapAxes));
assert(all(abs(mapAxes.MapCenter-[40.8637 -77.8345])<1e-3));
assert(abs(mapAxes.ZoomLevel-16.5)<1e-3);

% The menus of the full list are there
menuStruct = get(figHandle,'UserData');
assert(isstruct(menuStruct.Regions.Paved.ParkingLot));
assert(isstruct(menuStruct.Stripes.Painted.WhiteSingleSolid));
assert(~isempty(findall(figHandle,'Type','uimenu','Text','Load Data')));

close(figHandle);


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

%% TEST case: a list of one's own, in a new figure
figNum = 20001;
titleString = sprintf('TEST case: a list of one''s own, in a new figure');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

menuFile = [tempname '.txt'];
writelines(["% my own list"; "Waypoints, [1 0 0], 5, notRequired, path"], menuFile);
otherFigure = figure(figNum);

figHandle = fcn_HandTrace_openTracingMap(MenuFile=menuFile);
delete(menuFile);

% A new figure, not the one that was open
assert(~isequal(figHandle,otherFigure));
assert(isempty(findall(otherFigure,'Type','uimenu','Text','Load Data')));

% Only the features of the list given
menuStruct = get(figHandle,'UserData');
assert(isstruct(menuStruct.Waypoints));
assert(~isfield(menuStruct,'Regions'));

close(figHandle); close(otherFigure);

%% TEST case: opening again in the same figure leaves one set of menus
figNum = 20002;
titleString = sprintf('TEST case: opening again in the same figure leaves one set of menus');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

menuFile = [tempname '.txt'];
writelines("Waypoints, [1 0 0], 5, notRequired, path", menuFile);
fcn_HandTrace_openTracingMap(MenuFile=menuFile, FigNum=figNum);
figHandle = fcn_HandTrace_openTracingMap(MenuFile=menuFile, FigNum=figNum);
delete(menuFile);

assert(isscalar(findall(figHandle,'Type','uimenu','Text','Load Data')));
assert(isscalar(findobj(figHandle,'Type','geoaxes')));
close(figHandle);

%% TEST case: Wrong inputs are errors, each with its own ID
figNum = 20003;
titleString = sprintf('TEST case: Wrong inputs are errors, each with its own ID');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

oldFlags = {getenv('MATLABFLAG_HANDTRACE_FLAG_CHECK_INPUTS'), getenv('MATLABFLAG_HANDTRACE_FLAG_DO_DEBUG')};
setenv('MATLABFLAG_HANDTRACE_FLAG_CHECK_INPUTS','1');
setenv('MATLABFLAG_HANDTRACE_FLAG_DO_DEBUG','0');
numFiguresBefore = numel(findall(groot,'Type','figure'));

badCases = {
    {'MapCenter', [40 -77 3]};  % three numbers
    {'MapCenter', [-77 240]};   % not on Earth
    {'MapCenter', 'Reber'};     % not numbers
    {'ZoomLevel', 26};          % too close
    {'ZoomLevel', [18 19]};     % two numbers
    {'MenuFile', 3}};           % not a file name
for ith_case = 1:size(badCases,1)
    errorID = '';
    try
        fcn_HandTrace_openTracingMap(badCases{ith_case}{:});
    catch ME
        errorID = ME.identifier;
    end
    assert(strcmp(errorID,'HandTrace:openTracingMap:badOption'),'case %.0f: error ID %s',ith_case,errorID);
end

% No figure was opened by a wrong call
assert(isequal(numFiguresBefore,numel(findall(groot,'Type','figure'))));
setenv('MATLABFLAG_HANDTRACE_FLAG_CHECK_INPUTS',oldFlags{1});
setenv('MATLABFLAG_HANDTRACE_FLAG_DO_DEBUG',oldFlags{2});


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

%% Basic fast mode: the checks are skipped, and the map still opens
% (No speed comparison: nearly all the time goes to drawing the map.)
figNum = 80001;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);

menuFile = [tempname '.txt'];
writelines("Waypoints, [1 0 0], 5, notRequired, path", menuFile);
figHandle = fcn_HandTrace_openTracingMap(MenuFile=menuFile, FigNum=-1);
delete(menuFile);
assert(isscalar(findobj(figHandle,'Type','geoaxes')));
close(figHandle);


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

    %% Fails because the menu file does not exist
    fcn_HandTrace_openTracingMap(MenuFile='noSuchFile.txt');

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
