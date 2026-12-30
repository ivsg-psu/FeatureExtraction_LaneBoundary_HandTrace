% script_test_fcn_HandTrace_traceLines.m
% tests fcn_HandTrace_traceLines.m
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

%% DEMO case: trace a new set of lines
figNum = 10001;
titleString = sprintf('DEMO case: trace a new set of lines');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% For automatic testing only: work in a temporary folder, and let a stand-in
% give two points in place of a person's clicks
[testFolder, cleanupStandIn] = fcn_INTERNAL_makeStandIn([40.7930 -77.8640; 40.7931 -77.8641]);

% Where the trace will be kept
traceFile = fullfile(testFolder,'myLines.mat');

% The call, exactly as you would type it:
%   traceFile - the file with the earlier trace, if there is one
%   'myLines' - the name of the variable that holds the trace
%   MapCenter - the middle of the map: latitude, longitude, in degrees
%   ZoomLevel - how close the map is; larger is closer
%   FigNum    - the figure to use (omit it for a new one)
[tracedPoints, newTraceFile] = fcn_HandTrace_traceLines(traceFile, 'myLines', MapCenter=[40.7937 -77.8642], ZoomLevel=20, FigNum=figNum);

% For automatic testing only: check the results
% Check variable types
assert(isnumeric(tracedPoints));
assert(ischar(newTraceFile));

% Check variable sizes and values
assert(isequal(tracedPoints,[40.7930 -77.8640; 40.7931 -77.8641]));

% The new file holds the trace, under the name asked for
newData = load(newTraceFile);
assert(isequal(fieldnames(newData),{'myLines'}));
assert(isequal(newData.myLines,tracedPoints));

% Make sure the map opened, at the right place
figHandle = findall(groot,'Type','figure','Number',figNum);
mapAxes = findobj(figHandle,'Type','geoaxes');
assert(isscalar(mapAxes));
assert(all(abs(mapAxes.MapCenter-[40.7937 -77.8642])<1e-3));

close(figHandle);
clear cleanupStandIn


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

%% TEST case: an earlier trace is the start, and is never overwritten
figNum = 20001;
titleString = sprintf('TEST case: an earlier trace is the start, and is never overwritten');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

[testFolder, cleanupStandIn] = fcn_INTERNAL_makeStandIn([1 2; nan nan; 3 4]);
traceFile = fullfile(testFolder,'stopLines.mat');
stopLines = [40.86 -77.83; 40.87 -77.84; nan nan; 40.88 -77.85];
save(traceFile,'stopLines');

% Twice, one right after the other: the second must not replace the first
[~, firstFile]  = fcn_HandTrace_traceLines(traceFile, 'stopLines', FigNum=figNum);
startingPoints = getappdata(groot,'HandTraceTestStartingPoints');
[~, secondFile] = fcn_HandTrace_traceLines(string(traceFile), "stopLines", FigNum=figNum);

assert(isequaln(startingPoints,stopLines),'The earlier points were not the start');
earlierData = load(traceFile);
assert(isequaln(earlierData.stopLines,stopLines),'The earlier file changed');
assert(~strcmp(firstFile,secondFile));
assert(isfile(firstFile) && isfile(secondFile));
assert(numel(dir(fullfile(testFolder,'*.mat')))==3);
newData = load(firstFile);
assert(isequaln(newData.stopLines,[1 2; nan nan; 3 4]));

close(figNum);
clear cleanupStandIn

%% TEST case: a file without the variable gives a warning, and an empty start
figNum = 20002;
titleString = sprintf('TEST case: a file without the variable gives a warning, and an empty start');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

[testFolder, cleanupStandIn] = fcn_INTERNAL_makeStandIn([1 2]);
traceFile = fullfile(testFolder,'other.mat');
somethingElse = 5;
save(traceFile,'somethingElse');

warningState = warning('off','HandTrace:traceLines:noVariable');
lastwarn('');
fcn_HandTrace_traceLines(traceFile, 'stopLines', FigNum=figNum);
[~, warningID] = lastwarn;
warning(warningState);
assert(strcmp(warningID,'HandTrace:traceLines:noVariable'));
assert(isempty(getappdata(groot,'HandTraceTestStartingPoints')));

close(figNum);
clear cleanupStandIn

%% TEST case: Wrong inputs are errors, each with its own ID
figNum = 20003;
titleString = sprintf('TEST case: Wrong inputs are errors, each with its own ID');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

oldFlags = {getenv('MATLABFLAG_HANDTRACE_FLAG_CHECK_INPUTS'), getenv('MATLABFLAG_HANDTRACE_FLAG_DO_DEBUG')};
setenv('MATLABFLAG_HANDTRACE_FLAG_CHECK_INPUTS','1');
setenv('MATLABFLAG_HANDTRACE_FLAG_DO_DEBUG','0');
numFiguresBefore = numel(findall(groot,'Type','figure'));

badCases = {
    {3, 'x'},                                    'HandTrace:traceLines:badFile';      % not a name
    {'trace.txt', 'x'},                          'HandTrace:traceLines:badFile';      % not a MAT file
    {fullfile('noSuchFolder','trace.mat'), 'x'}, 'HandTrace:traceLines:badFile';      % no such folder
    {'trace.mat', 'two words'},                  'HandTrace:traceLines:badVariable';  % not a variable name
    {'trace.mat', 'x', 'MapCenter', [1 2 3]},    'HandTrace:traceLines:badOption';    % three numbers
    {'trace.mat', 'x', 'ZoomLevel', 40},         'HandTrace:traceLines:badOption'};   % too close
for ith_case = 1:size(badCases,1)
    errorID = '';
    try
        fcn_HandTrace_traceLines(badCases{ith_case,1}{:});
    catch ME
        errorID = ME.identifier;
    end
    assert(strcmp(errorID,badCases{ith_case,2}),'case %.0f: error ID %s',ith_case,errorID);
end

% No map was opened by a wrong call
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

%% Basic fast mode: the checks are skipped, and the tracing still works
% (No speed comparison: the time is that of the person who clicks.)
figNum = 80001;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);

[testFolder, cleanupStandIn] = fcn_INTERNAL_makeStandIn([1 2; 3 4]);
[tracedPoints, newTraceFile] = fcn_HandTrace_traceLines(fullfile(testFolder,'fast.mat'), 'fast', FigNum=-1);
assert(isequal(tracedPoints,[1 2; 3 4]));
assert(isfile(newTraceFile));
close all;
clear cleanupStandIn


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

    %% Fails because the folder does not exist
    fcn_HandTrace_traceLines(fullfile('noSuchFolder','trace.mat'), 'trace');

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

%% fcn_INTERNAL_makeStandIn
function [testFolder, cleanupObject] = fcn_INTERNAL_makeStandIn(clickedPoints)
% Makes a temporary folder with a stand-in for the function that waits for a
% person's clicks: it notes the points it is given, and returns the prepared
% ones. When cleanupObject is cleared, the path and the folder go back to
% how they were.
testFolder = tempname;
standInFolder = fullfile(testFolder,'standIn');
mkdir(standInFolder);
oldPath = path;
writelines([
    "function points = fcn_GetUserInputPath_getUserInputPath(startingPoints, varargin)"
    "setappdata(groot,'HandTraceTestStartingPoints',startingPoints);"
    "points = getappdata(groot,'HandTraceTestClickedPoints');"
    "end"], fullfile(standInFolder,'fcn_GetUserInputPath_getUserInputPath.m'));
setappdata(groot,'HandTraceTestClickedPoints',clickedPoints);
addpath(standInFolder,'-begin');
rehash path
cleanupObject = onCleanup(@() fcn_INTERNAL_removeStandIn(testFolder, oldPath));
end % Ends fcn_INTERNAL_makeStandIn

%% fcn_INTERNAL_removeStandIn
function fcn_INTERNAL_removeStandIn(testFolder, oldPath)
path(oldPath);
for dataName = {'HandTraceTestClickedPoints','HandTraceTestStartingPoints'}
    if isappdata(groot,dataName{1})
        rmappdata(groot,dataName{1});
    end
end
if isfolder(testFolder)
    rmdir(testFolder,'s');
end
end % Ends fcn_INTERNAL_removeStandIn
