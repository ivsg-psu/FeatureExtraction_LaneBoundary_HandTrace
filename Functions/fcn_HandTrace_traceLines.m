function [tracedPoints, newTraceFile] = fcn_HandTrace_traceLines(traceFile, variableName, options)
% fcn_HandTrace_traceLines
% Lets a person trace one set of lines on a live satellite map, and saves
% the result in a new file. It starts from the points traced earlier, if
% the file has any.
%
% MATLAB waits until the tracing is done: click points on the map, then
% press Enter in the figure. (The keys are those of
% fcn_GetUserInputPath_getUserInputPath.)
%
% An earlier trace is never overwritten: the result goes into a NEW file, in
% the same folder, with the date and time added to the name. To keep the new
% trace, rename its file by hand.
%
% FORMAT:
%
%       [tracedPoints, newTraceFile] = fcn_HandTrace_traceLines( ...
%           traceFile, variableName, ...
%           (MapCenter=mapCenter), (ZoomLevel=zoomLevel), (FigNum=figNum))
%
%      Optional inputs are given as Name=Value pairs after the required
%      inputs, in any order. Any option not given takes its default.
%
% INPUTS:
%
%      traceFile: the name of the MAT file with the earlier trace. The file
%      need not exist (the trace then starts empty), but its folder must.
%
%      variableName: the name of the variable that holds the trace, in the
%      earlier file and in the new one
%
%     (OPTIONAL INPUTS, given as Name=Value pairs)
%
%      MapCenter: the middle of the map, [latitude longitude], in degrees.
%      Default is []: the map's place set by fcn_plotRoad_plotLL, which is
%      the Penn State test track.
%
%      ZoomLevel: how close the map is, a number from 0 (the whole world)
%      to 25. Default is []: as set by fcn_plotRoad_plotLL.
%
%      FigNum: the number of the figure to use; it is cleared first. Default
%      is []: a new figure. If set to -1, a new figure is used and the input
%      checks are skipped (the map still opens, which is what this function
%      is for).
%
% OUTPUTS:
%
%      tracedPoints: an N x 2 array of points, latitude then longitude, in
%      degrees; a row of NaN values separates one line from the next
%
%      newTraceFile: the name of the new file
%
% DEPENDENCIES:
%
%      fcn_plotRoad_plotLL
%      fcn_GetUserInputPath_getUserInputPath
%
% EXAMPLES:
%
%       % The parking spaces of the Reber parking lot
%       traceFile = fullfile('Data','Reber','parkingSpaces_ReberParkingLot.mat');
%       fcn_HandTrace_traceLines(traceFile, 'parkingSpaces', ...
%           MapCenter=[40.7937 -77.8642], ZoomLevel=20);
%
%       The files traced so far, with their variables, are listed in
%       Data/README_DATA.md.
%
%       See the script:
%       script_test_fcn_HandTrace_traceLines for a full test suite.
%
% This function was written on 2026_12_27 by S. Brennan (drafted with Claude)
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.2 (2026-12-16)

% REVISION HISTORY:
%
% 2026_12_27 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - wrote the code as a script, from demo case 2 of script_demo_HandTrace
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - made it a function with Name=Value inputs: DemoScripts is only for demos
%   % that play by themselves (template v1.11)

% TO-DO:
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu
% - from the 2026_02_17 list of script_demo_HandTrace: options for the save
%   % and load file names, merging the two, and the marker's color and kind


% Declare the inputs. This block only names the inputs and sets the
% option defaults. The real input checks are in the gated section below,
% which can be skipped with FigNum=-1 or with the
% MATLABFLAG_HANDTRACE_FLAG_CHECK_INPUTS environment variable.
arguments
    traceFile
    variableName
    options.MapCenter = []   % [] for the plotting library's own place
    options.ZoomLevel = []   % [] for the plotting library's own zoom
    options.FigNum = []      % Figure to use; [] for a new one, -1 to skip the checks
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
        % The number of inputs and the option names are checked by the
        % arguments block above. Everything is checked before the map opens,
        % so no clicks are lost to a wrong name.
        if ~((ischar(traceFile) && isrow(traceFile)) || (isstring(traceFile) && isscalar(traceFile))) || ~endsWith(traceFile,'.mat')
            error('HandTrace:traceLines:badFile', 'traceFile must be the name of a MAT file, ending in .mat.');
        end
        folderOfFile = fileparts(char(traceFile));
        if ~isempty(folderOfFile) && ~isfolder(folderOfFile)
            error('HandTrace:traceLines:badFile', 'The folder of traceFile does not exist: %s', folderOfFile);
        end
        if ~isvarname(variableName)
            error('HandTrace:traceLines:badVariable', 'variableName must be a valid MATLAB variable name.');
        end
        if ~isempty(options.MapCenter) && (~isnumeric(options.MapCenter) || ~isequal(size(options.MapCenter),[1 2]) || ...
                any(~isfinite(options.MapCenter)) || abs(options.MapCenter(1))>90 || abs(options.MapCenter(2))>180)
            error('HandTrace:traceLines:badOption', 'The MapCenter option must be [latitude longitude], in degrees.');
        end
        if ~isempty(options.ZoomLevel) && (~isnumeric(options.ZoomLevel) || ~isscalar(options.ZoomLevel) || ...
                ~(options.ZoomLevel>=0 && options.ZoomLevel<=25))
            error('HandTrace:traceLines:badOption', 'The ZoomLevel option must be one number from 0 to 25.');
        end
    end
end
traceFile = char(traceFile);
variableName = char(variableName);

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

% Load the points traced earlier, if there are any
priorPoints = [];
if isfile(traceFile)
    priorData = load(traceFile);
    if isfield(priorData,variableName)
        priorPoints = priorData.(variableName);
    else
        warning('HandTrace:traceLines:noVariable', 'There is no variable %s in %s: the trace starts empty.', variableName, traceFile);
    end
end

% Show the map
if isempty(options.FigNum) || isequal(options.FigNum,-1)
    figHandle = figure;
else
    figHandle = figure(options.FigNum);
    clf(figHandle);
end
fcn_plotRoad_plotLL([],[],figHandle);
mapAxes = findobj(figHandle,'Type','geoaxes');
if ~isempty(options.MapCenter)
    set(mapAxes,'MapCenter',options.MapCenter);
end
if ~isempty(options.ZoomLevel)
    set(mapAxes,'ZoomLevel',options.ZoomLevel);
end

% Click the points. MATLAB waits here until Enter is pressed in the figure.
fprintf(1,'Tracing: %s. Click points on the map; press Enter in figure %.0f to finish.\n',variableName,figHandle.Number);
tracedPoints = fcn_GetUserInputPath_getUserInputPath((priorPoints),(figHandle.Number));

% Save into a new file, next to the earlier one. If the name is taken (two
% traces within one second), a number is added.
newData = struct;
newData.(variableName) = tracedPoints;
[traceFolder, traceName] = fileparts(traceFile);
newName = sprintf('%s_%s',traceName,char(datetime('now','Format','yyyy_MM_dd_HHmmss')));
newTraceFile = fullfile(traceFolder,[newName '.mat']);
ith_copy = 1;
while isfile(newTraceFile)
    ith_copy = ith_copy + 1;
    newTraceFile = fullfile(traceFolder,sprintf('%s_%.0f.mat',newName,ith_copy));
end
save(newTraceFile,'-struct','newData');
fprintf(1,'Saved the new trace in: %s\n',newTraceFile);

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

% Nothing more to plot: the trace is on the map already

if flag_do_debug
    fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end

end % Ends main function
