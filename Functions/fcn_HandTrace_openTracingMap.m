function figHandle = fcn_HandTrace_openTracingMap(options)
% fcn_HandTrace_openTracingMap
% Opens a live satellite map with the tracing menus, ready to trace.
%
% In the figure: choose a menu, "Show Category", then an entry and "Edit",
% and click its points. Press Enter to finish the entry. The menu "Data"
% saves all the traces in a file, and loads them again. The demo
% script_demo_HandTrace_traceWithMenus shows these steps (it is not in the
% demo menu; type its name).
%
% FORMAT:
%
%       figHandle = fcn_HandTrace_openTracingMap( ...
%           (MapCenter=mapCenter), (ZoomLevel=zoomLevel), ...
%           (MenuFile=menuFile), (FigNum=figNum))
%
%      All inputs are optional. They are given as Name=Value pairs, in any
%      order. Any option not given takes its default.
%
% INPUTS:
%
%     (OPTIONAL INPUTS, given as Name=Value pairs)
%
%      MapCenter: the middle of the map, [latitude longitude], in degrees.
%      Default is the Reber parking lot at Penn State.
%
%      ZoomLevel: how close the map is, a number from 0 (the whole world)
%      to 25. Default is 20, which shows about one parking lot.
%
%      MenuFile: the text file with the list of features that become menus
%      (see fcn_HandTrace_createMenusFromFile for its format). To trace
%      fewer, copy Data/MenuCategories.txt, delete the lines not needed, and
%      give the name of the copy. Default is '': Data/MenuCategories.txt of
%      this repo.
%
%      FigNum: the number of the figure to use; it is cleared first. Default
%      is []: a new figure. If set to -1, a new figure is used and the input
%      checks are skipped (the map still opens, which is what this function
%      is for).
%
% OUTPUTS:
%
%      figHandle: the handle of the figure with the map and the menus
%
% DEPENDENCIES:
%
%      fcn_HandTrace_createMenusFromFile
%      fcn_plotRoad_plotLL
%
% EXAMPLES:
%
%       % The Reber parking lot
%       fcn_HandTrace_openTracingMap;
%
%       % The Penn State test track
%       fcn_HandTrace_openTracingMap(MapCenter=[40.8637 -77.8345], ZoomLevel=16.5);
%
%       See the script:
%       script_test_fcn_HandTrace_openTracingMap for a full test suite.
%
% This function was written on 2026_12_27 by S. Brennan (drafted with Claude)
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.2 (2026-12-16)

% REVISION HISTORY:
%
% 2026_12_27 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - wrote the code as a script, from demo case 1 of script_demo_HandTrace
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - made it a function with Name=Value inputs: DemoScripts is only for demos
%   % that play by themselves (template v1.11)

% TO-DO:
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


% Declare the inputs. This block only names the inputs and sets the
% option defaults. The real input checks are in the gated section below,
% which can be skipped with FigNum=-1 or with the
% MATLABFLAG_HANDTRACE_FLAG_CHECK_INPUTS environment variable.
arguments
    options.MapCenter = [40.793695059681355 -77.864213807810174] % The Reber parking lot
    options.ZoomLevel = 20   % About one parking lot
    options.MenuFile = ''    % '' for Data/MenuCategories.txt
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
        % The option names are checked by the arguments block above
        if ~isnumeric(options.MapCenter) || ~isequal(size(options.MapCenter),[1 2]) || any(~isfinite(options.MapCenter)) || ...
                abs(options.MapCenter(1))>90 || abs(options.MapCenter(2))>180
            error('HandTrace:openTracingMap:badOption', 'The MapCenter option must be [latitude longitude], in degrees.');
        end
        if ~isnumeric(options.ZoomLevel) || ~isscalar(options.ZoomLevel) || ~(options.ZoomLevel>=0 && options.ZoomLevel<=25)
            error('HandTrace:openTracingMap:badOption', 'The ZoomLevel option must be one number from 0 to 25.');
        end
        if ~isempty(options.MenuFile) && ~(ischar(options.MenuFile) || isstring(options.MenuFile))
            error('HandTrace:openTracingMap:badOption', 'The MenuFile option must be the name of a text file.');
        end
    end
end

% Which list of features?
menuFile = options.MenuFile;
if isempty(menuFile) || strlength(menuFile)==0
    thisFolder = fileparts(mfilename('fullpath'));
    menuFile = fullfile(fileparts(thisFolder),'Data','MenuCategories.txt');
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

% Which figure?
if isempty(options.FigNum) || isequal(options.FigNum,-1)
    figHandle = figure;
else
    figHandle = figure(options.FigNum);
    clf(figHandle);
end

% The map
fcn_plotRoad_plotLL([],[],figHandle);
mapAxes = findobj(figHandle,'Type','geoaxes');
set(mapAxes,'MapCenter',options.MapCenter,'ZoomLevel',options.ZoomLevel);

% The menus
fprintf(1,'Making the menus (about 5 s)...\n');
fcn_HandTrace_createMenusFromFile(menuFile, figHandle);
fprintf(1,'Ready. In figure %.0f, choose a menu, Show Category, then an entry and Edit.\n',figHandle.Number);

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

% Nothing more to plot: the map is the result

if flag_do_debug
    fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end

end % Ends main function
