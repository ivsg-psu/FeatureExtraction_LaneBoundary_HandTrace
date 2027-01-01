function [windowHandle, tool] = fcn_HandTrace_labelArea(options)
% fcn_HandTrace_labelArea
% Opens the labeling tool: a map, the current task, and one row of steps per
% road.
%
% The top row is for the whole area: outline it, mark where vehicles come in
% and go out, draw the paths they take, split the paths into roads. Each road
% then has its own row: lanes, paint, objects. Click any box that is not
% locked to work on it; the buttons above the roads open the same step of all
% roads at once. "Check" lists what is still missing, at any time.
%
% On the map: drag to move it, turn the mouse wheel to zoom, also while
% drawing. Click to add a point; double-click, right-click or Enter ends the
% line; Backspace takes back the last point; Escape stops drawing; Ctrl+Z
% undoes the last change. Every change is saved at once.
%
% FORMAT:
%
%       [windowHandle, tool] = fcn_HandTrace_labelArea( ...
%           (MapCenter=mapCenter), (ZoomLevel=zoomLevel), ...
%           (LabelFile=labelFile), (Author=author), ...
%           (Visible=visible), (FigNum=figNum))
%
%      All inputs are optional. They are given as Name=Value pairs, in any
%      order. Any option not given takes its default.
%
% INPUTS:
%
%     (OPTIONAL INPUTS, given as Name=Value pairs)
%
%      MapCenter: the middle of the map at the start, [latitude longitude],
%      in degrees. Default is the public road beside the Penn State test
%      track.
%
%      ZoomLevel: how close the map is at the start, from 0 to 25. Default
%      is 18.
%
%      LabelFile: the .mat file the labels are saved in. If it exists, its
%      labels are loaded and the work goes on. Default is '': a file in the
%      folder Data/Labels of this repo, named after MapCenter.
%
%      Author: who makes the labels; kept with each label. Default is '':
%      the name of the user of this computer.
%
%      Visible: 'on' (default) or 'off', for tests that run hidden
%
%      FigNum: app windows have no figure number, so only -1 has a meaning:
%      the input checks are skipped (the window still opens, which is what
%      this function is for). Default is [].
%
% OUTPUTS:
%
%      windowHandle: the handle of the window
%
%      tool: a structure of functions that do what a person does with the
%      mouse, for tests and demos:
%        tool.Open(kind, step, index)  clicks a box; index 0 is all roads
%        tool.Press(tag)               presses a button of the task
%        tool.Set(tag, value)          sets a field or list of the task
%        tool.Click(latLon)            clicks points on the map, N x 2
%        tool.Finish()                 ends the line
%        tool.Drag(fromLatLon, toLatLon)  moves a point of a label
%        tool.Undo()                   undoes the last change
%        tool.Labels()                 gives the labels as they are now
%
% DEPENDENCIES:
%
%      fcn_HandTrace_emptyLabels
%      fcn_HandTrace_labelStatus
%      fcn_HandTrace_laneLines
%      fcn_HandTrace_roadsFromPaths
%      fcn_HandTrace_standardMarkings
%
% EXAMPLES:
%
%       % The road beside the test track
%       fcn_HandTrace_labelArea;
%
%       % The Reber parking lot
%       fcn_HandTrace_labelArea(MapCenter=[40.7937 -77.8642], ZoomLevel=19);
%
%       See the script:
%       script_test_fcn_HandTrace_labelArea for a full test suite.
%
% This function was written on 2027_01_01 by S. Brennan (drafted with Claude)
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.2 (2026-12-16)

% REVISION HISTORY:
%
% 2027_01_01 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - wrote the code: first working version of layout F4 (one row per road) in
%   % Documents/Documentation_HandTrace_interfaceMockups.md
% - after Sean's first use: the zoom level is shown; paths side by side make
%   % one road; points are shown, and can be moved in the roads step too; the
%   % tool in use is orange; every press gets an answer

% TO-DO:
%
% 2027_01_01 by Sean Brennan, sbrennan@psu.edu
% - example pictures (started, good enough, finished) for each step
% - a helper that fills a row of parking stalls
% - a smooth reference line (straights, arcs, spirals) through the center line
% - vehicle paths, and the paint they cannot follow
% - a second view for new students, which opens only the current step


% Declare the inputs. This block only names the inputs and sets the
% option defaults. The real input checks are in the gated section below,
% which can be skipped with FigNum=-1 or with the
% MATLABFLAG_HANDTRACE_FLAG_CHECK_INPUTS environment variable.
arguments
    options.MapCenter = [40.862673 -77.837577] % The public road beside the test track
    options.ZoomLevel = 18
    options.LabelFile = ''   % '' for a file in Data/Labels named after MapCenter
    options.Author = ''      % '' for the user of this computer
    options.Visible = 'on'
    options.FigNum = []      % -1 to skip the checks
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
                abs(options.MapCenter(1))>85 || abs(options.MapCenter(2))>180
            error('HandTrace:labelArea:badOption', 'The MapCenter option must be [latitude longitude], in degrees.');
        end
        if ~isnumeric(options.ZoomLevel) || ~isscalar(options.ZoomLevel) || ~(options.ZoomLevel>=0 && options.ZoomLevel<=25)
            error('HandTrace:labelArea:badOption', 'The ZoomLevel option must be one number from 0 to 25.');
        end
        if ~(ischar(options.LabelFile) || isstring(options.LabelFile)) || ~(ischar(options.Author) || isstring(options.Author))
            error('HandTrace:labelArea:badOption', 'The LabelFile and Author options must be texts.');
        end
        if ~any(strcmp(options.Visible,{'on','off'}))
            error('HandTrace:labelArea:badOption', 'The Visible option must be ''on'' or ''off''.');
        end
    end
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

% Where the labels are saved
labelFile = char(options.LabelFile);
if isempty(labelFile)
    repoFolder = fileparts(fileparts(mfilename('fullpath')));
    labelFile = fullfile(repoFolder,'Data','Labels',sprintf('labels_%.5f_%.5f.mat',options.MapCenter));
end
author = char(options.Author);
if isempty(author)
    author = getenv('USERNAME');
end

% The labels so far, before a window opens: a wrong file must not leave one behind
labels = fcn_HandTrace_emptyLabels(FigNum=-1);
if isfile(labelFile)
    fileContent = load(labelFile);
    if ~isfield(fileContent,'labels') || ~isfield(fileContent.labels,'Version')
        error('HandTrace:labelArea:badFile', 'This file holds no labels of this tool: %s', labelFile);
    end
    labels = fileContent.labels;
end

% Everything the window has to remember is in its UserData
state.Labels = labels;
state.File = labelFile;
state.Author = author;
state.Undo = {};
state.Current = struct('Kind','Area','Step','Outline','Index',1);
state.Mode = '';                                % '', 'draw', 'correct' or 'remove'
state.Draw = struct('Type','','Shape','line');  % what is being drawn
state.Points = zeros(0,2);
state.ToolTag = '';                             % the button of the tool in use
state.Markings = fcn_HandTrace_standardMarkings(FigNum=-1);

windowHandle = uifigure('Name','HandTrace: label an area', 'Position',[60 60 1280 800], ...
    'Visible',options.Visible, 'UserData',state);
fcn_INTERNAL_buildWindow(windowHandle, options.MapCenter, options.ZoomLevel);

% Start where the work stopped: the first step that is not finished
boxes = fcn_HandTrace_labelStatus(labels,FigNum=-1);
toDo = find(ismember({boxes.State},{'open','started','again'}),1);
if isempty(toDo)
    fcn_INTERNAL_openBox(windowHandle,'Area','Check',1);
else
    fcn_INTERNAL_openBox(windowHandle,boxes(toDo).Kind,boxes(toDo).Step,boxes(toDo).Index);
end

% What a person does with the mouse, as functions
tool.Open = @(kind,step,index) fcn_INTERNAL_openBox(windowHandle,kind,step,index);
tool.Press = @(tag) fcn_INTERNAL_press(windowHandle,tag);
tool.Set = @(tag,value) set(findall(windowHandle,'Tag',tag),'Value',value);
tool.Click = @(latLon) fcn_INTERNAL_clicks(windowHandle,latLon);
tool.Finish = @() fcn_INTERNAL_finishShape(windowHandle);
tool.Drag = @(fromLatLon,toLatLon) fcn_INTERNAL_movePoint(windowHandle,fcn_INTERNAL_findPoint(windowHandle,fromLatLon),toLatLon);
tool.Undo = @() fcn_INTERNAL_undo(windowHandle);
tool.Labels = @() windowHandle.UserData.Labels;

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

% Nothing more to plot: the window is the result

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

%% fcn_INTERNAL_stepInfo
function info = fcn_INTERNAL_stepInfo(stepName)
% The words and the tools of each step (EDIT HERE).
% Each tool: text on the button, type of the label, shape to draw.
info.CanBeNone = false;   % does "nothing there" make sense?
info.Tools = cell(0,3);
switch stepName
    case 'Outline'
        info.Title = '1  Outline the area';
        info.Box = '1  Outline';
        info.Help = 'What part of the map is labeled? A whole road, a piece of one, or several short pieces are all fine. More can be added later.';
        info.Tools = {'Draw the outline','Outline','polygon'};
    case 'InOut'
        info.Title = '2  In, out, and where';
        info.Box = '2  In, out, where';
        info.Help = ['Draw an arrow at each place where vehicles come in or go out, in the direction they drive. ' ...
            'Then draw where they CAN go, or where they CANNOT: whichever is easier.'];
        info.Tools = {'In','In','arrow'; 'Out','Out','arrow'; 'Both ways','Both ways','arrow'; ...
            'CAN go here','Can go','polygon'; 'CANNOT go here','Cannot go','polygon'};
    case 'Paths'
        info.Title = '3  Travel paths';
        info.Box = '3  Paths';
        info.Help = ['Draw the ways vehicles take, from each way in to each way out, in the direction they drive. ' ...
            'One path per lane is best. One path along the middle of a two-way road works too.'];
        info.Tools = {'Draw a path','Path','line'};
    case 'Split'
        info.Title = '4  Roads and junctions';
        info.Box = '4  Roads';
        info.Help = ['Each road gets its own row of boxes at the bottom of the window. Usually one press of the first button is enough: ' ...
            'paths side by side become one road. Then move points if needed, and press Done.'];
        info.Tools = {'Draw a road by hand','Road','line'; 'Mark a junction','Junction','point'};
    case 'Lanes'
        info.Title = 'Lanes';
        info.Box = 'Lanes';
        info.Help = 'How many lanes, and how wide? The dashed lines on the map show the borders. "Forward" is the way the center line was drawn.';
        info.Tools = {'Draw the center line again','Center line','line'};
    case 'Paint'
        info.Title = 'Paint';
        info.Box = 'Paint';
        info.Help = 'Which lines are painted? Start with the usual ones, then correct what differs in the picture. Trace the paint where it is, even where a vehicle could not follow it.';
        info.CanBeNone = true;
    case 'Objects'
        info.Title = 'Objects';
        info.Box = 'Objects';
        info.Help = 'Signs, poles, driveways and other fixed things beside the road. Leave out parked vehicles.';
        info.CanBeNone = true;
    case 'Connections'
        info.Title = 'Connections';
        info.Box = 'Connections';
        info.Help = 'Draw one line for each way through the junction, from the lane it starts in to the lane it ends in.';
        info.Tools = {'Draw a connection','Connection','line'};
        info.CanBeNone = true;
    otherwise
        info.Title = '6  Check';
        info.Box = '6  Check';
        info.Help = 'What is still missing. The labels can be used as they are, partly done.';
end
end % Ends fcn_INTERNAL_stepInfo

%% fcn_INTERNAL_look
function [symbol, backColor, textColor] = fcn_INTERNAL_look(boxState)
% How a box looks in each state: always a sign as well as a color
textColor = [0.10 0.12 0.15];
switch boxState
    case 'done'
        symbol = char(10003); backColor = [0.82 0.93 0.86];     % check mark
    case 'none'
        symbol = char(8709); backColor = [0.82 0.93 0.86];      % empty set
    case 'unseen'
        symbol = '?'; backColor = [0.87 0.87 0.96];
    case 'again'
        symbol = '!'; backColor = [1.00 0.86 0.70];
    case 'started'
        symbol = char(9680); backColor = [1 1 1];               % half circle
    case 'locked'
        symbol = char([55357 56594]); backColor = [0.90 0.90 0.91]; textColor = [0.42 0.44 0.47]; % lock
    otherwise
        symbol = char(9675); backColor = [1 1 1];               % circle
end
end % Ends fcn_INTERNAL_look

%% fcn_INTERNAL_buildWindow
function fcn_INTERNAL_buildWindow(windowHandle, mapCenter, zoomLevel)
% The fixed parts: message line, map, task panel, rows
state = windowHandle.UserData;
mainGrid = uigridlayout(windowHandle,[4 2],'RowHeight',{34,'1x',30,206},'ColumnWidth',{'1x',340}, ...
    'Padding',[6 6 6 6],'RowSpacing',6,'ColumnSpacing',6);

% What just happened, or what to do now: across the whole window
state.Message = uilabel(mainGrid,'Text','','FontSize',16,'FontWeight','bold','Tag','message');
state.Message.Layout.Row = 1; state.Message.Layout.Column = [1 2];

% The map fills its panel. Its own toolbar is off: a click on it would also
% count as a click on the map. The line below the map has the zoom buttons.
mapPanel = uipanel(mainGrid,'BorderType','none');
mapPanel.Layout.Row = 2; mapPanel.Layout.Column = 1;
state.Map = geoaxes(mapPanel,'Units','normalized','InnerPosition',[0 0 1 1]);
state.Map.Toolbar.Visible = 'off';

% The line below the map
mapLine = uigridlayout(mainGrid,[1 6],'ColumnWidth',{34,34,150,'1x',230,200},'RowHeight',{'1x'},'Padding',[0 0 0 0],'ColumnSpacing',6);
mapLine.Layout.Row = 3; mapLine.Layout.Column = [1 2];
uibutton(mapLine,'Text',char(8722),'FontSize',16,'FontWeight','bold','Tag','zoomOut','Tooltip','Zoom out by one level', ...
    'ButtonPushedFcn',@(~,~) fcn_INTERNAL_zoom(windowHandle,-1));
uibutton(mapLine,'Text','+','FontSize',16,'FontWeight','bold','Tag','zoomIn','Tooltip','Zoom in by one level', ...
    'ButtonPushedFcn',@(~,~) fcn_INTERNAL_zoom(windowHandle,1));
uibutton(mapLine,'Text','Zoom to level 20','FontSize',13,'Tag','zoom20','Tooltip','From level 20 on, the picture is sharp enough to trace paint', ...
    'ButtonPushedFcn',@(~,~) fcn_INTERNAL_zoom(windowHandle,0));
state.Zoom = uilabel(mapLine,'Text','','FontSize',14,'FontWeight','bold','Tag','zoomText');
state.Place = uilabel(mapLine,'Text','','FontSize',12,'FontColor',[0.35 0.38 0.42],'Tag','place');
state.Saved = uilabel(mapLine,'Text','','FontSize',12,'HorizontalAlignment','right','FontColor',[0.35 0.38 0.42],'Tag','saved');

geobasemap(state.Map,'satellite');
state.Map.MapCenter = mapCenter;
state.Map.ZoomLevel = zoomLevel;
state.Map.LatitudeLabel.String = ''; state.Map.LongitudeLabel.String = '';
state.Map.LatitudeAxis.TickLabels = {}; state.Map.LongitudeAxis.TickLabels = {};  % more room for the map
state.Map.Grid = 'off';
hold(state.Map,'on');
state.Map.Interactions = [panInteraction zoomInteraction];

state.TaskPanel = uipanel(mainGrid,'BorderType','line','BackgroundColor',[1 0.97 0.90]);
state.TaskPanel.Layout.Row = 2; state.TaskPanel.Layout.Column = 2;

state.Rows = uigridlayout(mainGrid,[1 6],'Scrollable','on','RowSpacing',5,'ColumnSpacing',8,'Padding',[4 4 4 4]);
state.Rows.Layout.Row = 4; state.Rows.Layout.Column = [1 2];
state.BoxButtons = struct('Button',{},'Kind',{},'Index',{},'Step',{});

windowHandle.UserData = state;

% What the mouse is doing is kept apart from the rest. A press on a button also
% is a press on the window: if both wrote UserData, one could undo the other.
setappdata(windowHandle,'mouse',struct('Press',[],'Drag',[]));
windowHandle.Interruptible = 'off';
windowHandle.WindowButtonDownFcn = @(~,~) fcn_INTERNAL_mouseDown(windowHandle);
windowHandle.WindowButtonMotionFcn = @(~,~) fcn_INTERNAL_mouseMove(windowHandle);
windowHandle.WindowButtonUpFcn = @(~,~) fcn_INTERNAL_mouseUp(windowHandle);
windowHandle.WindowKeyPressFcn = @(~,event) fcn_INTERNAL_key(windowHandle,event);

% A moment after the wheel stops, the zoom is settled (fcn_INTERNAL_settleZoom)
zoomTimer = timer('StartDelay',0.35,'ExecutionMode','singleShot','Name','HandTraceZoom', ...
    'TimerFcn',@(~,~) fcn_INTERNAL_settleZoom(windowHandle));
setappdata(windowHandle,'zoomTimer',zoomTimer);
setappdata(windowHandle,'settledZoom',zoomLevel);
windowHandle.DeleteFcn = @(~,~) fcn_INTERNAL_stopTimer(zoomTimer);
windowHandle.WindowScrollWheelFcn = @(~,~) fcn_INTERNAL_zoomChanged(windowHandle);
try
    zoomListener = addlistener(state.Map,'ZoomLevel','PostSet',@(~,~) fcn_INTERNAL_zoomChanged(windowHandle));
    setappdata(windowHandle,'zoomListener',zoomListener);
catch
    % Without it, the wheel and the movement of the mouse are enough
end
fcn_INTERNAL_showZoom(windowHandle);
end % Ends fcn_INTERNAL_buildWindow

%% fcn_INTERNAL_message
function fcn_INTERNAL_message(windowHandle, text)
% On yellow, so that it is seen; no color when there is nothing to say
label = windowHandle.UserData.Message;
label.Text = text;
label.BackgroundColor = [1 0.95 0.60];
if isempty(text), label.BackgroundColor = 'none'; end
end % Ends fcn_INTERNAL_message

%% fcn_INTERNAL_showZoom
function fcn_INTERNAL_showZoom(windowHandle)
% The zoom level, in words a person can use
state = windowHandle.UserData;
zoomLevel = state.Map.ZoomLevel;
cmPerPixel = 100*156543.03*cosd(state.Map.MapCenter(1))/2^zoomLevel;
% The map changes to its sharper picture at 20 exactly (measured). So the number
% is never rounded up: 19.96 is shown as 19.9.
if zoomLevel>=20
    advice = 'sharp enough to trace paint'; textColor = [0.05 0.42 0.25];
else
    advice = 'for paint, zoom in to 20 or more'; textColor = [0.70 0.33 0];
end
text = sprintf('Zoom level %.1f  (1 pixel = %.0f cm):  %s',floor(zoomLevel*10+1e-6)/10,cmPerPixel,advice);
if ~strcmp(state.Zoom.Text,text)
    state.Zoom.Text = text;
    state.Zoom.FontColor = textColor;
end
end % Ends fcn_INTERNAL_showZoom

%% fcn_INTERNAL_zoom
function fcn_INTERNAL_zoom(windowHandle, change)
% The zoom buttons: to the next whole level in or out; 0 goes to level 20. The
% map has one picture per whole level, so in-between values only blur it.
mapAxes = windowHandle.UserData.Map;
zoomLevel = mapAxes.ZoomLevel;
if change==0
    zoomLevel = 20;
elseif change>0
    zoomLevel = floor(zoomLevel+0.01)+1;
else
    zoomLevel = ceil(zoomLevel-0.01)-1;
end
mapAxes.ZoomLevel = min(max(zoomLevel,1),23);
fcn_INTERNAL_settleZoom(windowHandle);
end % Ends fcn_INTERNAL_zoom

%% fcn_INTERNAL_zoomChanged
function fcn_INTERNAL_zoomChanged(windowHandle)
% The zoom is changing: wait until it has been still for a moment
zoomTimer = getappdata(windowHandle,'zoomTimer');
if isempty(zoomTimer) || ~isvalid(zoomTimer) || getappdata(windowHandle,'settledZoom')==windowHandle.UserData.Map.ZoomLevel
    return
end
stop(zoomTimer);
start(zoomTimer);
end % Ends fcn_INTERNAL_zoomChanged

%% fcn_INTERNAL_settleZoom
function fcn_INTERNAL_settleZoom(windowHandle)
% After a zoom: a value just below a whole level goes up to it, where the
% sharper picture starts. Then the level is set once more, a hair higher, so
% that the map fetches the picture that belongs to it.
if ~isvalid(windowHandle)
    return
end
mapAxes = windowHandle.UserData.Map;
zoomLevel = mapAxes.ZoomLevel;
if ceil(zoomLevel)-zoomLevel<=0.1
    zoomLevel = ceil(zoomLevel);
end
zoomLevel = zoomLevel+0.0001;
setappdata(windowHandle,'settledZoom',zoomLevel);
mapAxes.ZoomLevel = zoomLevel;
fcn_INTERNAL_showZoom(windowHandle);
drawnow limitrate
end % Ends fcn_INTERNAL_settleZoom

%% fcn_INTERNAL_stopTimer
function fcn_INTERNAL_stopTimer(zoomTimer)
% When the window closes
if isvalid(zoomTimer)
    stop(zoomTimer);
    delete(zoomTimer);
end
end % Ends fcn_INTERNAL_stopTimer

%% fcn_INTERNAL_showRows
function fcn_INTERNAL_showRows(windowHandle)
% One row for the area, one per road, one per junction
state = windowHandle.UserData;
boxes = fcn_HandTrace_labelStatus(state.Labels,FigNum=-1);
numRoads = numel(state.Labels.Road);
numJunctions = numel(state.Labels.Junction);

% The buttons are made again only when a road or junction was added or removed
if numel(state.BoxButtons)~=numel(boxes)+1
    delete(state.Rows.Children);
    state.BoxButtons = struct('Button',{},'Kind',{},'Index',{},'Step',{});
    state.Rows.ColumnWidth = {130,165,165,165,165,165};
    state.Rows.RowHeight = repmat({32},1,2+numRoads+numJunctions);
    rowName(1,'Whole area');
    addBox('Area',1,'Outline',1,2); addBox('Area',1,'InOut',1,3); addBox('Area',1,'Paths',1,4); addBox('Area',1,'Split',1,5);
    if numRoads>0
        rowName(2,'All roads at once');
        roadSteps = {'Lanes','Paint','Objects'};
        for ith_step = 1:3
            button = uibutton(state.Rows,'Text',sprintf('%s of all roads %s',roadSteps{ith_step},char(9660)),'FontSize',13, ...
                'FontColor',[0.10 0.36 0.66],'Tag',['all' roadSteps{ith_step}], ...
                'ButtonPushedFcn',@(~,~) fcn_INTERNAL_openBox(windowHandle,'Road',roadSteps{ith_step},0));
            button.Layout.Row = 2; button.Layout.Column = 1+ith_step;
        end
    end
    for ith_road = 1:numRoads
        rowName(2+ith_road,state.Labels.Road(ith_road).Name);
        addBox('Road',ith_road,'Lanes',2+ith_road,2); addBox('Road',ith_road,'Paint',2+ith_road,3); addBox('Road',ith_road,'Objects',2+ith_road,4);
    end
    for ith_junction = 1:numJunctions
        rowName(2+numRoads+ith_junction,state.Labels.Junction(ith_junction).Name);
        addBox('Junction',ith_junction,'Connections',2+numRoads+ith_junction,2);
    end
    addBox('Area',1,'Check',1,6);
    windowHandle.UserData = state;
end

% How each box looks now
for ith_button = 1:numel(state.BoxButtons)
    thisBox = state.BoxButtons(ith_button);
    if strcmp(thisBox.Step,'Check')
        boxState = 'open';
    else
        boxState = boxes(ith_button).State;
    end
    [symbol, backColor, textColor] = fcn_INTERNAL_look(boxState);
    isCurrent = strcmp(thisBox.Step,state.Current.Step) && strcmp(thisBox.Kind,state.Current.Kind) && any(thisBox.Index==state.Current.Index);
    weight = 'normal';
    info = fcn_INTERNAL_stepInfo(thisBox.Step);
    boxText = [symbol '  ' info.Box];
    if isCurrent
        backColor = [1 0.80 0.50]; weight = 'bold'; boxText = [char(9654) ' ' boxText];  %#ok<AGROW> triangle
    end
    set(thisBox.Button,'Text',boxText,'BackgroundColor',backColor,'FontColor',textColor,'FontWeight',weight);
end

    % A name at the start of a row
    function rowName(row, name)
        label = uilabel(state.Rows,'Text',name,'FontSize',14,'FontWeight','bold');
        label.Layout.Row = row; label.Layout.Column = 1;
    end % Ends rowName

    % One box
    function addBox(kind, index, stepName, row, column)
        boxButton = uibutton(state.Rows,'FontSize',14,'HorizontalAlignment','left','Tag',sprintf('box_%s_%.0f_%s',kind,index,stepName), ...
            'ButtonPushedFcn',@(~,~) fcn_INTERNAL_openBox(windowHandle,kind,stepName,index));
        boxButton.Layout.Row = row; boxButton.Layout.Column = column;
        state.BoxButtons(end+1) = struct('Button',boxButton,'Kind',kind,'Index',index,'Step',stepName);
    end % Ends addBox
end % Ends fcn_INTERNAL_showRows

%% fcn_INTERNAL_openBox
function fcn_INTERNAL_openBox(windowHandle, kind, stepName, index)
% Opens a step to work on it. Index 0: this step of every road where it is open.
state = windowHandle.UserData;
boxes = fcn_HandTrace_labelStatus(state.Labels,FigNum=-1);
if ~strcmp(stepName,'Check')
    isThisStep = strcmp({boxes.Kind},kind) & strcmp({boxes.Step},stepName);
    isLocked = strcmp({boxes.State},'locked');
    if isequal(index,0)
        index = [boxes(isThisStep & ~isLocked).Index];
    elseif any(isLocked(isThisStep & ismember([boxes.Index],index)))
        index = [];
    end
    if isempty(index)
        needs = struct('InOut','the outline','Paths','"In, out, where"','Split','the paths','Paint','the lanes of the road', ...
            'Objects','the lanes of the road','Connections','the lanes of all roads (two roads or more)','Outline','','Lanes','a road');
        fcn_INTERNAL_message(windowHandle,sprintf('Still locked: first finish %s.',needs.(stepName)));
        return
    end
end
state.Current = struct('Kind',kind,'Step',stepName,'Index',index);
windowHandle.UserData = state;
fcn_INTERNAL_stopTool(windowHandle);
fcn_INTERNAL_message(windowHandle,'');
fcn_INTERNAL_showTask(windowHandle);
fcn_INTERNAL_showRows(windowHandle);
fcn_INTERNAL_showMap(windowHandle);
end % Ends fcn_INTERNAL_openBox

%% fcn_INTERNAL_showTask
function fcn_INTERNAL_showTask(windowHandle)
% The task panel for the current step
state = windowHandle.UserData;
current = state.Current;
info = fcn_INTERNAL_stepInfo(current.Step);
delete(state.TaskPanel.Children);
grid = uigridlayout(state.TaskPanel,[1 2],'ColumnWidth',{'1x','1x'},'RowHeight',{},'Scrollable','on', ...
    'RowSpacing',7,'ColumnSpacing',7,'Padding',[10 10 10 10],'BackgroundColor',[1 0.97 0.90]);
row = 0;

% Which road, which step
title = info.Title;
if strcmp(current.Kind,'Road')
    if isscalar(current.Index)
        title = sprintf('%s: %s',state.Labels.Road(current.Index).Name,lower(info.Title));
    else
        title = sprintf('%s of %.0f roads',info.Title,numel(current.Index));
    end
elseif strcmp(current.Kind,'Junction')
    title = sprintf('%s: %s',state.Labels.Junction(current.Index).Name,lower(info.Title));
end
addText(title,18,'bold',26);
addText(info.Help,13,'normal','fit');
if ~strcmp(current.Step,'Check')
    addText('',13,'bold',20);
    label.Tag = 'soFar';
end

% The tools of this step
switch current.Step
    case 'Check'
        [~, missing] = fcn_HandTrace_labelStatus(state.Labels,FigNum=-1);
        if isempty(missing), missing = {'Nothing is missing.'}; end
        row = row+1;
        list = uitextarea(grid,'Value',missing,'Editable','off','FontSize',13,'Tag','missing');
        list.Layout.Row = row; list.Layout.Column = [1 2]; grid.RowHeight{row} = '1x';
        return
    case 'Outline'
        addButton('Use what is on the screen','useScreen',@(~,~) fcn_INTERNAL_useScreen(windowHandle),false,[1 2]);
    case 'Split'
        addButton('Make the roads from the paths','roadsFromPaths',@(~,~) fcn_INTERNAL_roadsFromPaths(windowHandle),true,[1 2]);
    case 'Lanes'
        settings = state.Labels.Road(current.Index(1)).Lanes.Items(1).Settings;
        addSpinner('Lanes forward','lanesForward',settings.LanesForward,[0 10],1);
        addSpinner('Lanes backward (0: one-way)','lanesBackward',settings.LanesBackward,[0 10],1);
        addSpinner('Width of a lane, meters','laneWidth',settings.LaneWidth,[1 10],0.1);
        addButton(fcn_INTERNAL_forAll('Use these lanes',current.Index),'setLanes',@(~,~) fcn_INTERNAL_setLanes(windowHandle),true,[1 2]);
    case 'Paint'
        addButton(fcn_INTERNAL_forAll('Put the usual lines',current.Index),'usualPaint',@(~,~) fcn_INTERNAL_usualPaint(windowHandle),true,[1 2]);
        names = {state.Markings.Name};
        [~, firstName] = unique(names,'stable');
        addList('paintType',[names(firstName) {'Cannot see (hidden part)'}],'Double solid yellow');
        addButton('Trace this kind by hand','drawPaint',@(~,~) fcn_INTERNAL_startDrawing(windowHandle, ...
            fcn_INTERNAL_value(windowHandle,'paintType'),'line','drawPaint'),false,[1 2]);
    case 'Objects'
        addList('objectType',{'Sign','Pole','Traffic light','Driveway','Barrier','Curb','Tree','Building','Other'},'Sign');
        addButton('Place a point','objectPoint',@(~,~) fcn_INTERNAL_startDrawing(windowHandle, ...
            fcn_INTERNAL_value(windowHandle,'objectType'),'point','objectPoint'),true,1);
        addButton('Draw a line','objectLine',@(~,~) fcn_INTERNAL_startDrawing(windowHandle, ...
            fcn_INTERNAL_value(windowHandle,'objectType'),'line','objectLine'),false,2);
end
for ith_tool = 1:size(info.Tools,1)
    column = [1 2];
    if strcmp(current.Step,'InOut')
        places = {1, 2, [1 2], 1, 2}; % In and Out side by side; CAN and CANNOT too
        column = places{ith_tool};
    end
    if strcmp(current.Step,'Lanes') && ~isscalar(current.Index)
        continue   % a center line belongs to one road
    end
    toolTag = ['draw' strrep(info.Tools{ith_tool,2},' ','')];
    addButton(info.Tools{ith_tool,1},toolTag, ...
        @(~,~) fcn_INTERNAL_startDrawing(windowHandle,info.Tools{ith_tool,2},info.Tools{ith_tool,3},toolTag),false,column);
end

% Corrections, the same in every step
addButton('Move a point','correct',@(~,~) fcn_INTERNAL_startMode(windowHandle,'correct'),false,1);
if strcmp(current.Step,'Lanes')
    addButton('Undo','undo',@(~,~) fcn_INTERNAL_undo(windowHandle),false,2);
else
    addButton('Remove','removeLabel',@(~,~) fcn_INTERNAL_startMode(windowHandle,'remove'),false,2);
    addButton('Undo','undo',@(~,~) fcn_INTERNAL_undo(windowHandle),false,[1 2]);
end

% The answer
if info.CanBeNone
    addButton('Nothing there','answerNone',@(~,~) fcn_INTERNAL_answer(windowHandle,'none'),false,1);
    addButton('Cannot see','answerCannotSee',@(~,~) fcn_INTERNAL_answer(windowHandle,'cannotSee'),false,2);
end
addButton(fcn_INTERNAL_forAll('Done',current.Index),'answerDone',@(~,~) fcn_INTERNAL_answer(windowHandle,'present'),true,[1 2]);
fcn_INTERNAL_showSoFar(windowHandle);

    function addText(text, fontSize, weight, height)
        row = row+1; grid.RowHeight{row} = height;
        label = uilabel(grid,'Text',text,'FontSize',fontSize,'FontWeight',weight,'WordWrap','on');
        label.Layout.Row = row; label.Layout.Column = [1 2];
    end % Ends addText

    function addButton(text, tag, action, isMain, column)
        if ~isequal(column,2)
            row = row+1; grid.RowHeight{row} = 32;
        end
        button = uibutton(grid,'Text',text,'FontSize',14,'Tag',tag,'ButtonPushedFcn',action);
        button.Layout.Row = row; button.Layout.Column = column;
        if isMain
            set(button,'BackgroundColor',[0.10 0.36 0.66],'FontColor',[1 1 1],'FontWeight','bold');
        else
            set(button,'BackgroundColor',[1 1 1],'FontColor',[0.10 0.36 0.66]);
        end
    end % Ends addButton

    function addSpinner(text, tag, value, limits, stepSize)
        row = row+1; grid.RowHeight{row} = 28;
        label = uilabel(grid,'Text',text,'FontSize',13,'WordWrap','on');
        label.Layout.Row = row; label.Layout.Column = 1;
        spinner = uispinner(grid,'Value',value,'Limits',limits,'Step',stepSize,'FontSize',14,'Tag',tag);
        spinner.Layout.Row = row; spinner.Layout.Column = 2;
    end % Ends addSpinner

    function addList(tag, items, value)
        row = row+1; grid.RowHeight{row} = 30;
        list = uidropdown(grid,'Items',items,'Value',value,'FontSize',14,'Tag',tag);
        list.Layout.Row = row; list.Layout.Column = [1 2];
    end % Ends addList
end % Ends fcn_INTERNAL_showTask

%% fcn_INTERNAL_showSoFar
function fcn_INTERNAL_showSoFar(windowHandle)
% Counts in the task panel what this step holds, so that every change is seen
state = windowHandle.UserData;
label = findall(state.TaskPanel,'Tag','soFar');
if isempty(label), return, end
if strcmp(state.Current.Step,'Split')
    text = sprintf('So far: %.0f paths, %.0f roads, %.0f junctions',numel(state.Labels.Area.Paths.Items),numel(state.Labels.Road),numel(state.Labels.Junction));
elseif strcmp(state.Current.Step,'Lanes')
    text = 'So far:';
    for ith_road = state.Current.Index
        settings = state.Labels.Road(ith_road).Lanes.Items(1).Settings;
        text = sprintf('%s %.0f + %.0f lanes of %.1f m;',text,settings.LanesForward,settings.LanesBackward,settings.LaneWidth);
    end
    text = text(1:end-1);
else
    numItems = 0;
    for ith_index = state.Current.Index
        numItems = numItems+numel(fcn_INTERNAL_getStep(state.Labels,state.Current,ith_index).Items);
    end
    text = sprintf('So far: %.0f drawn',numItems);
end
label.Text = text;
end % Ends fcn_INTERNAL_showSoFar

%% fcn_INTERNAL_forAll
function text = fcn_INTERNAL_forAll(text, index)
% Says on a button that it works on several roads
if numel(index)>1
    text = sprintf('%s, all %.0f roads',text,numel(index));
end
end % Ends fcn_INTERNAL_forAll

%% fcn_INTERNAL_value
function value = fcn_INTERNAL_value(windowHandle, tag)
field = findall(windowHandle.UserData.TaskPanel,'Tag',tag);
value = field.Value;
end % Ends fcn_INTERNAL_value

%% fcn_INTERNAL_press
function fcn_INTERNAL_press(windowHandle, tag)
% Presses a button, as the mouse does
button = findall(windowHandle,'Type','uibutton','Tag',tag);
if ~isscalar(button)
    error('HandTrace:labelArea:noButton', 'There is no button "%s" now.', tag);
end
button.ButtonPushedFcn(button,[]);
end % Ends fcn_INTERNAL_press

%% fcn_INTERNAL_startDrawing
function fcn_INTERNAL_startDrawing(windowHandle, type, shape, toolTag)
% Enter also presses the button that was clicked last: a line being drawn is
% then finished, never thrown away
state = windowHandle.UserData;
if strcmp(state.Mode,'draw') && strcmp(state.Draw.Type,type) && size(state.Points,1)>1
    fcn_INTERNAL_finishShape(windowHandle);
    return
end
fcn_INTERNAL_stopTool(windowHandle);
state = windowHandle.UserData;
state.Mode = 'draw';
state.Draw = struct('Type',type,'Shape',shape);
windowHandle.UserData = state;
fcn_INTERNAL_markTool(windowHandle,toolTag);
switch shape
    case 'point'
        howTo = 'click each place. Escape when done.';
    case 'arrow'
        howTo = 'click where the arrow starts, then where it points.';
    otherwise
        howTo = 'click its points on the map. Double-click, right-click or Enter ends it.';
end
% The map service has another picture from zoom 20 on. Beside the test track it
% lies 1.1 m to the side of the one at zoom 19 (measured 2027-01-01), so lines
% that need to be exact are traced on the sharper picture.
if any(strcmp(state.Current.Step,{'Lanes','Paint'})) && state.Map.ZoomLevel<20
    howTo = sprintf('%s Zoom in first (now %.1f): the picture is sharper from 20 on.',howTo,state.Map.ZoomLevel);
end
fcn_INTERNAL_message(windowHandle,sprintf('%s: %s',type,howTo));
windowHandle.Pointer = 'crosshair';
end % Ends fcn_INTERNAL_startDrawing

%% fcn_INTERNAL_startMode
function fcn_INTERNAL_startMode(windowHandle, mode)
% Moving points, or removing labels
fcn_INTERNAL_stopTool(windowHandle);
state = windowHandle.UserData;
state.Mode = mode;
if strcmp(mode,'correct')
    if isempty(fcn_INTERNAL_targets(state.Labels,state.Current))
        fcn_INTERNAL_message(windowHandle,'There are no points to move in this step yet.');
        return
    end
    windowHandle.UserData = state;
    fcn_INTERNAL_markTool(windowHandle,'correct');
    % While a point can be dragged, dragging must not move the map
    state.Map.Interactions = zoomInteraction;
    fcn_INTERNAL_message(windowHandle,'Drag a white circle to its place. The wheel still zooms. Escape when done.');
    fcn_INTERNAL_showMap(windowHandle);
else
    windowHandle.UserData = state;
    fcn_INTERNAL_markTool(windowHandle,'removeLabel');
    fcn_INTERNAL_message(windowHandle,'Click a line or point of this step to remove it. Escape when done.');
end
windowHandle.Pointer = 'hand';
end % Ends fcn_INTERNAL_startMode

%% fcn_INTERNAL_markTool
function fcn_INTERNAL_markTool(windowHandle, toolTag)
% Shows which tool is in use: its button turns orange. '' for none.
state = windowHandle.UserData;
button = findall(state.TaskPanel,'Type','uibutton','Tag',state.ToolTag);
if ~isempty(state.ToolTag) && ~isempty(button)
    set(button,'BackgroundColor',[1 1 1],'FontColor',[0.10 0.36 0.66],'FontWeight','normal');
end
state.ToolTag = toolTag;
windowHandle.UserData = state;
button = findall(state.TaskPanel,'Type','uibutton','Tag',toolTag);
if ~isempty(toolTag) && ~isempty(button)
    set(button,'BackgroundColor',[1 0.80 0.50],'FontColor',[0.10 0.12 0.15],'FontWeight','bold');
end
end % Ends fcn_INTERNAL_markTool

%% fcn_INTERNAL_stopTool
function fcn_INTERNAL_stopTool(windowHandle)
state = windowHandle.UserData;
state.Mode = ''; state.Points = zeros(0,2);
windowHandle.UserData = state;
setappdata(windowHandle,'mouse',struct('Press',[],'Drag',[]));
fcn_INTERNAL_markTool(windowHandle,'');
state.Map.Interactions = [panInteraction zoomInteraction];
delete(findall(state.Map,'Tag','drawing'));
windowHandle.Pointer = 'arrow';
end % Ends fcn_INTERNAL_stopTool

%% fcn_INTERNAL_mouseDown
function fcn_INTERNAL_mouseDown(windowHandle)
state = windowHandle.UserData;
place = getpixelposition(state.Map,true);
pixel = windowHandle.CurrentPoint;
isOnMap = all(pixel>=place(1:2)) && all(pixel<=place(1:2)+place(3:4));
mouse = struct('Press',[],'Drag',[]);
if isOnMap && ~isempty(state.Mode)
    mouse.Press = pixel;
    if strcmp(state.Mode,'correct')
        mouse.Drag = fcn_INTERNAL_findPoint(windowHandle,state.Map.CurrentPoint(1,1:2));
        if isempty(mouse.Drag)
            fcn_INTERNAL_message(windowHandle,'No point there. Press on a white circle, and drag it.');
        end
    end
end
setappdata(windowHandle,'mouse',mouse);
end % Ends fcn_INTERNAL_mouseDown

%% fcn_INTERNAL_mouseMove
function fcn_INTERNAL_mouseMove(windowHandle)
% Shows where the next line, or the moved point, would be
state = windowHandle.UserData;
mouse = getappdata(windowHandle,'mouse');
if strcmp(state.Mode,'draw') && ~isempty(state.Points)
    fcn_INTERNAL_showDrawing(windowHandle,[state.Points; state.Map.CurrentPoint(1,1:2)]);
elseif strcmp(state.Mode,'correct') && ~isempty(mouse.Drag)
    fcn_INTERNAL_showDrawing(windowHandle,state.Map.CurrentPoint(1,1:2));
end
fcn_INTERNAL_showZoom(windowHandle);
fcn_INTERNAL_zoomChanged(windowHandle);
latLon = state.Map.CurrentPoint(1,1:2);
state.Place.Text = sprintf('Mouse at %.6f, %.6f',latLon);
end % Ends fcn_INTERNAL_mouseMove

%% fcn_INTERNAL_mouseUp
function fcn_INTERNAL_mouseUp(windowHandle)
% A click is a press and release at one place; otherwise the map was dragged
state = windowHandle.UserData;
mouse = getappdata(windowHandle,'mouse');
if isempty(mouse.Press)
    return
end
setappdata(windowHandle,'mouse',struct('Press',[],'Drag',[]));
hasMoved = norm(windowHandle.CurrentPoint-mouse.Press)>4;
latLon = state.Map.CurrentPoint(1,1:2);
if strcmp(state.Mode,'correct')
    if hasMoved && ~isempty(mouse.Drag)
        fcn_INTERNAL_movePoint(windowHandle,mouse.Drag,latLon);
    end
elseif ~hasMoved
    if strcmp(windowHandle.SelectionType,'alt') || (strcmp(windowHandle.SelectionType,'open') && ~isempty(state.Points))
        fcn_INTERNAL_finishShape(windowHandle);  % right-click, or the second click of two
    else
        fcn_INTERNAL_clicks(windowHandle,latLon);
    end
end
end % Ends fcn_INTERNAL_mouseUp

%% fcn_INTERNAL_key
function fcn_INTERNAL_key(windowHandle, event)
state = windowHandle.UserData;
switch event.Key
    case 'return'
        if strcmp(state.Mode,'draw') && ~isempty(state.Points)
            fcn_INTERNAL_finishShape(windowHandle);
        end
    case 'escape'
        fcn_INTERNAL_stopTool(windowHandle);
        fcn_INTERNAL_message(windowHandle,'');
        fcn_INTERNAL_showMap(windowHandle);
    case 'backspace'
        if strcmp(state.Mode,'draw') && ~isempty(state.Points)
            state.Points(end,:) = [];
            windowHandle.UserData = state;
            fcn_INTERNAL_showDrawing(windowHandle,state.Points);
        end
    case 'z'
        if any(strcmp(event.Modifier,'control')) || any(strcmp(event.Modifier,'command'))
            fcn_INTERNAL_undo(windowHandle);
        end
end
end % Ends fcn_INTERNAL_key

%% fcn_INTERNAL_clicks
function fcn_INTERNAL_clicks(windowHandle, latLon)
% One or more clicks on the map, in the current mode
for ith_click = 1:size(latLon,1)
    state = windowHandle.UserData;
    switch state.Mode
        case 'draw'
            state.Points(end+1,:) = latLon(ith_click,:);
            windowHandle.UserData = state;
            fcn_INTERNAL_showDrawing(windowHandle,state.Points);
            if strcmp(state.Draw.Shape,'point') || (strcmp(state.Draw.Shape,'arrow') && size(state.Points,1)==2)
                fcn_INTERNAL_finishShape(windowHandle);
            end
        case 'remove'
            fcn_INTERNAL_removeAt(windowHandle,latLon(ith_click,:));
    end
end
end % Ends fcn_INTERNAL_clicks

%% fcn_INTERNAL_finishShape
function fcn_INTERNAL_finishShape(windowHandle)
% The line is complete: it becomes a label
state = windowHandle.UserData;
if ~strcmp(state.Mode,'draw')
    return
end
points = state.Points;
if size(points,1)>1
    points = points([true; any(diff(points,1,1)~=0,2)],:);  % a double-click may give a point twice
end
fewest = struct('point',1,'line',2,'arrow',2,'polygon',3);
if size(points,1)<fewest.(state.Draw.Shape)
    fcn_INTERNAL_message(windowHandle,sprintf('%s: needs at least %.0f points.',state.Draw.Type,fewest.(state.Draw.Shape)));
    return
end
state.Points = zeros(0,2);
windowHandle.UserData = state;
delete(findall(state.Map,'Tag','drawing'));

labels = state.Labels;
current = state.Current;
item = fcn_INTERNAL_newItem(state,state.Draw.Type,points,'hand');
switch state.Draw.Type
    case 'Road'
        labels = fcn_INTERNAL_addRoad(labels,item);
        labels.Area.Split.Answer = 'started';
    case 'Junction'
        junction = fcn_HandTrace_emptyLabels(Part='junction',FigNum=-1);
        junction.Name = fcn_INTERNAL_nextName({labels.Junction.Name},'Junction');
        junction.LatLon = points;
        labels.Junction(end+1,1) = junction;
        labels.Area.Split.Answer = 'started';
    case 'Center line'
        item.Settings = labels.Road(current.Index).Lanes.Items(1).Settings;
        labels.Road(current.Index).Lanes.Items = item;
        labels = fcn_INTERNAL_lanesChanged(labels,current.Index);
    otherwise
        index = current.Index;
        if numel(index)>1
            index = fcn_INTERNAL_nearestRoad(labels,index,points);
        end
        step = fcn_INTERNAL_getStep(labels,current,index);
        step.Items(end+1,1) = item;
        step.Answer = 'started';
        labels = fcn_INTERNAL_setStep(labels,current,index,step);
        if strcmp(current.Step,'Paths') && ~strcmp(labels.Area.Split.Answer,'notLooked')
            labels.Area.Split.Answer = 'checkAgain';  % the new path may need a road
        end
end
fcn_INTERNAL_change(windowHandle,labels);

% A center line is drawn once; anything else can be drawn again at once
switch state.Draw.Type
    case 'Center line'
        fcn_INTERNAL_stopTool(windowHandle);
        fcn_INTERNAL_message(windowHandle,'The center line is replaced.');
    case {'Road','Junction'}
        fcn_INTERNAL_message(windowHandle,sprintf('%s is added, with its own row at the bottom. Draw the next one, or press Done.', ...
            labels.(state.Draw.Type)(end).Name));
    otherwise
        fcn_INTERNAL_message(windowHandle,sprintf('%s: added. Draw the next one, or press Escape to stop.',state.Draw.Type));
end
end % Ends fcn_INTERNAL_finishShape

%% fcn_INTERNAL_newItem
function item = fcn_INTERNAL_newItem(state, type, latLon, madeBy)
% A label, with who made it, when, and from which picture
item = fcn_HandTrace_emptyLabels(Part='item',FigNum=-1);
item.Type = type;
item.LatLon = latLon;
item.MadeBy = madeBy;
item.Checked = strcmp(madeBy,'hand');
item.Author = state.Author;
item.Date = char(datetime('now','Format','yyyy-MM-dd HH:mm'));
item.Picture = sprintf('MATLAB basemap "%s", zoom %.1f',char(state.Map.Basemap),state.Map.ZoomLevel);
end % Ends fcn_INTERNAL_newItem

%% fcn_INTERNAL_addRoad
function [labels, name] = fcn_INTERNAL_addRoad(labels, item)
% A new road with this center line, and two lanes until someone says otherwise
road = fcn_HandTrace_emptyLabels(Part='road',FigNum=-1);
name = fcn_INTERNAL_nextName({labels.Road.Name},'Road');
road.Name = name;
item.Type = 'Center line';
item.Settings = struct('LanesForward',1,'LanesBackward',1,'LaneWidth',3.6);
road.Lanes.Items = item;
road.Lanes.Answer = 'started';
labels.Road(end+1,1) = road;
end % Ends fcn_INTERNAL_addRoad

%% fcn_INTERNAL_nextName
function name = fcn_INTERNAL_nextName(names, word)
% "Road 4" after "Road 3", also when "Road 2" was removed
numbers = [0 cellfun(@(text) sscanf([text ' 0'],[word ' %f'],1), names)];
name = sprintf('%s %.0f',word,max(numbers)+1);
end % Ends fcn_INTERNAL_nextName

%% fcn_INTERNAL_getStep
function step = fcn_INTERNAL_getStep(labels, current, index)
if strcmp(current.Kind,'Area')
    step = labels.Area.(current.Step);
else
    step = labels.(current.Kind)(index).(current.Step);
end
end % Ends fcn_INTERNAL_getStep

%% fcn_INTERNAL_setStep
function labels = fcn_INTERNAL_setStep(labels, current, index, step)
if strcmp(current.Kind,'Area')
    labels.Area.(current.Step) = step;
else
    labels.(current.Kind)(index).(current.Step) = step;
end
end % Ends fcn_INTERNAL_setStep

%% fcn_INTERNAL_lanesChanged
function labels = fcn_INTERNAL_lanesChanged(labels, index)
% What was done with the old lanes is kept, and marked "check again"
for ith_road = index
    labels.Road(ith_road).Lanes.Answer = 'started';
    laterSteps = {'Paint','Objects'};
    for ith_step = 1:2
        if ~any(strcmp(labels.Road(ith_road).(laterSteps{ith_step}).Answer,{'notLooked','started'}))
            labels.Road(ith_road).(laterSteps{ith_step}).Answer = 'checkAgain';
        end
    end
end
for ith_junction = 1:numel(labels.Junction)
    if ~any(strcmp(labels.Junction(ith_junction).Connections.Answer,{'notLooked','started'}))
        labels.Junction(ith_junction).Connections.Answer = 'checkAgain';
    end
end
end % Ends fcn_INTERNAL_lanesChanged

%% fcn_INTERNAL_change
function fcn_INTERNAL_change(windowHandle, labels)
% Every change goes through here: remember the old labels, save, show
state = windowHandle.UserData;
state.Undo{end+1} = state.Labels;
if numel(state.Undo)>50
    state.Undo(1) = [];
end
state.Labels = labels;
windowHandle.UserData = state;
fcn_INTERNAL_save(windowHandle);
fcn_INTERNAL_showRows(windowHandle);
fcn_INTERNAL_showMap(windowHandle);
fcn_INTERNAL_showSoFar(windowHandle);
end % Ends fcn_INTERNAL_change

%% fcn_INTERNAL_undo
function fcn_INTERNAL_undo(windowHandle)
fcn_INTERNAL_stopTool(windowHandle);
state = windowHandle.UserData;
if isempty(state.Undo)
    fcn_INTERNAL_message(windowHandle,'There is nothing to undo.');
    return
end
state.Labels = state.Undo{end};
state.Undo(end) = [];
% The road or junction being worked on may be gone now
if ~strcmp(state.Current.Kind,'Area') && any(state.Current.Index>numel(state.Labels.(state.Current.Kind)))
    state.Current = struct('Kind','Area','Step','Split','Index',1);
end
windowHandle.UserData = state;
fcn_INTERNAL_save(windowHandle);
fcn_INTERNAL_showTask(windowHandle);
fcn_INTERNAL_showRows(windowHandle);
fcn_INTERNAL_showMap(windowHandle);
fcn_INTERNAL_message(windowHandle,'The last change is undone.');
end % Ends fcn_INTERNAL_undo

%% fcn_INTERNAL_save
function fcn_INTERNAL_save(windowHandle)
% Writes a new file first, then puts it in place of the old one, so that a
% computer that stops in between never leaves half a file
state = windowHandle.UserData;
labels = state.Labels; % saved by its name, below
[folder, name] = fileparts(state.File);
if ~isempty(folder) && ~isfolder(folder)
    mkdir(folder);
end
newFile = fullfile(folder,[name '_new.mat']);
try
    save(newFile,'labels');
    movefile(newFile,state.File,'f');
    state.Saved.Text = sprintf('Saved %s',char(datetime('now','Format','h:mm:ss a')));
    state.Saved.Tooltip = state.File;
    state.Saved.FontColor = [0.35 0.38 0.42];
catch ME
    state.Saved.Text = 'NOT SAVED';
    state.Saved.Tooltip = ME.message;
    state.Saved.FontColor = [0.8 0 0];
    fcn_INTERNAL_message(windowHandle,sprintf('The labels could not be saved: %s',ME.message));
end
end % Ends fcn_INTERNAL_save

%% fcn_INTERNAL_useScreen
function fcn_INTERNAL_useScreen(windowHandle)
% The outline is what the map shows now
state = windowHandle.UserData;
latitudes = state.Map.LatitudeLimits; longitudes = state.Map.LongitudeLimits;
corners = [latitudes([1 1 2 2])' longitudes([1 2 2 1])'];
labels = state.Labels;
item = fcn_INTERNAL_newItem(state,'Outline',corners,'hand');
item.Settings.FromScreen = true;
labels.Area.Outline.Items(end+1,1) = item;
labels.Area.Outline.Answer = 'started';
fcn_INTERNAL_change(windowHandle,labels);
end % Ends fcn_INTERNAL_useScreen

%% fcn_INTERNAL_roadsFromPaths
function fcn_INTERNAL_roadsFromPaths(windowHandle)
% Roads from the paths that have none yet; paths side by side are one road
fcn_INTERNAL_stopTool(windowHandle);
state = windowHandle.UserData;
labels = state.Labels;
paths = labels.Area.Paths.Items;
hasRoad = false(1,numel(paths));
for ith_path = 1:numel(paths)
    hasRoad(ith_path) = isfield(paths(ith_path).Settings,'Road') && any(strcmp(paths(ith_path).Settings.Road,{labels.Road.Name}));
end
newPaths = find(~hasRoad);
if isempty(newPaths)
    fcn_INTERNAL_message(windowHandle,'Every path has its road already: see the rows at the bottom. Press Done to go on.');
    return
end
newRoads = fcn_HandTrace_roadsFromPaths({paths(newPaths).LatLon},FigNum=-1);
note = '';
for ith_road = 1:numel(newRoads)
    item = fcn_INTERNAL_newItem(state,'Center line',newRoads(ith_road).CenterLine,'helper');
    [labels, name] = fcn_INTERNAL_addRoad(labels,item);
    labels.Road(end).Lanes.Items(1).Settings = struct('LanesForward',newRoads(ith_road).LanesForward, ...
        'LanesBackward',newRoads(ith_road).LanesBackward,'LaneWidth',newRoads(ith_road).LaneWidth);
    for ith_path = newPaths(newRoads(ith_road).Paths)
        labels.Area.Paths.Items(ith_path).Settings.Road = name;
    end
    note = sprintf('%s%s from %.0f path(s), ',note,name,numel(newRoads(ith_road).Paths));
end
labels.Area.Split.Answer = 'started';
fcn_INTERNAL_change(windowHandle,labels);
fcn_INTERNAL_message(windowHandle,sprintf('Made: %s. See the rows at the bottom. Press Done to go on to the lanes.',note(1:end-2)));
end % Ends fcn_INTERNAL_roadsFromPaths

%% fcn_INTERNAL_setLanes
function fcn_INTERNAL_setLanes(windowHandle)
% The number of lanes and their width, for every road chosen
state = windowHandle.UserData;
settings = struct('LanesForward',fcn_INTERNAL_value(windowHandle,'lanesForward'), ...
    'LanesBackward',fcn_INTERNAL_value(windowHandle,'lanesBackward'), 'LaneWidth',fcn_INTERNAL_value(windowHandle,'laneWidth'));
settings.LanesForward = round(settings.LanesForward); settings.LanesBackward = round(settings.LanesBackward);
if settings.LanesForward+settings.LanesBackward==0
    fcn_INTERNAL_message(windowHandle,'A road needs at least one lane.');
    return
end
labels = state.Labels;
for ith_road = state.Current.Index
    labels.Road(ith_road).Lanes.Items(1).Settings = settings;
end
labels = fcn_INTERNAL_lanesChanged(labels,state.Current.Index);
fcn_INTERNAL_change(windowHandle,labels);
end % Ends fcn_INTERNAL_setLanes

%% fcn_INTERNAL_usualPaint
function fcn_INTERNAL_usualPaint(windowHandle)
% Helper: the usual lines along the lanes, for every road chosen. What a
% person drew or accepted stays; what the helper made before is replaced.
state = windowHandle.UserData;
labels = state.Labels;
for ith_road = state.Current.Index
    lanes = labels.Road(ith_road).Lanes.Items(1);
    lines = fcn_HandTrace_laneLines(lanes.LatLon,LanesForward=lanes.Settings.LanesForward, ...
        LanesBackward=lanes.Settings.LanesBackward,LaneWidth=lanes.Settings.LaneWidth,FigNum=-1);
    paint = labels.Road(ith_road).Paint;
    paint.Items = paint.Items([paint.Items.Checked]==true);
    for ith_line = 1:numel(lines)
        paint.Items(end+1,1) = fcn_INTERNAL_newItem(state,lines(ith_line).Paint,lines(ith_line).LatLon,'helper');
    end
    paint.Answer = 'started';
    labels.Road(ith_road).Paint = paint;
end
fcn_INTERNAL_change(windowHandle,labels);
fcn_INTERNAL_message(windowHandle,'Compare with the picture: move or remove what is wrong. "Done" accepts the lines.');
end % Ends fcn_INTERNAL_usualPaint

%% fcn_INTERNAL_answer
function fcn_INTERNAL_answer(windowHandle, answer)
% The answer for the current step, for every road chosen; then the next step
state = windowHandle.UserData;
if strcmp(state.Current.Step,'Lanes')
    % Numbers changed in the panel count, also without "Use these lanes"
    settings = state.Labels.Road(state.Current.Index(1)).Lanes.Items(1).Settings;
    shown = [fcn_INTERNAL_value(windowHandle,'lanesForward') fcn_INTERNAL_value(windowHandle,'lanesBackward') fcn_INTERNAL_value(windowHandle,'laneWidth')];
    if any(abs(shown-[settings.LanesForward settings.LanesBackward settings.LaneWidth])>1e-6)
        if sum(shown(1:2))==0
            fcn_INTERNAL_message(windowHandle,'A road needs at least one lane.');
            return
        end
        fcn_INTERNAL_setLanes(windowHandle);
        state = windowHandle.UserData;
    end
end
labels = state.Labels;
current = state.Current;
fcn_INTERNAL_stopTool(windowHandle);
for ith_index = current.Index
    step = fcn_INTERNAL_getStep(labels,current,ith_index);
    if strcmp(current.Step,'Split')
        isEmptyStep = isempty(labels.Road);
    else
        isEmptyStep = isempty(step.Items);
    end
    if strcmp(answer,'present') && isEmptyStep
        fcn_INTERNAL_message(windowHandle,'Nothing is labeled here yet. Draw it first, or choose "Nothing there" where the task offers it.');
        return
    end
    if ~strcmp(answer,'present') && ~isEmptyStep
        fcn_INTERNAL_message(windowHandle,'There are labels in this step. Remove them first, or choose "Done".');
        return
    end
    step.Answer = answer;
    for ith_item = 1:numel(step.Items)
        step.Items(ith_item).Checked = true;
    end
    labels = fcn_INTERNAL_setStep(labels,current,ith_index,step);
end
fcn_INTERNAL_change(windowHandle,labels);

% What comes next
switch current.Step
    case 'Outline', fcn_INTERNAL_openBox(windowHandle,'Area','InOut',1);
    case 'InOut',   fcn_INTERNAL_openBox(windowHandle,'Area','Paths',1);
    case 'Paths',   fcn_INTERNAL_openBox(windowHandle,'Area','Split',1);
    case 'Split',   fcn_INTERNAL_openBox(windowHandle,'Road','Lanes',1);
    case 'Lanes',   fcn_INTERNAL_openBox(windowHandle,'Road','Paint',current.Index);
    case 'Paint',   fcn_INTERNAL_openBox(windowHandle,'Road','Objects',current.Index);
    otherwise
        boxes = fcn_HandTrace_labelStatus(labels,FigNum=-1);
        toDo = find(ismember({boxes.State},{'open','started','again'}),1);
        if isempty(toDo)
            fcn_INTERNAL_openBox(windowHandle,'Area','Check',1);
        else
            fcn_INTERNAL_openBox(windowHandle,boxes(toDo).Kind,boxes(toDo).Step,boxes(toDo).Index);
        end
end
end % Ends fcn_INTERNAL_answer

%% fcn_INTERNAL_toMeters
function eastNorth = fcn_INTERNAL_toMeters(latLon, origin)
% Near enough for finding what was clicked
eastNorth = [(latLon(:,2)-origin(2))*111320*cosd(origin(1)), (latLon(:,1)-origin(1))*111320];
end % Ends fcn_INTERNAL_toMeters

%% fcn_INTERNAL_reach
function meters = fcn_INTERNAL_reach(windowHandle)
% How near a click must be: 12 pixels, in meters, at this zoom
state = windowHandle.UserData;
meters = 12*156543.03*cosd(state.Map.MapCenter(1))/2^state.Map.ZoomLevel;
end % Ends fcn_INTERNAL_reach

%% fcn_INTERNAL_distanceToLine
function distance = fcn_INTERNAL_distanceToLine(latLon, line)
% From one place to a line of one or more points, in meters
points = fcn_INTERNAL_toMeters(line,latLon);
if size(points,1)==1
    distance = norm(points);
    return
end
starts = points(1:end-1,:); steps = diff(points,1,1);
along = -sum(starts.*steps,2)./max(sum(steps.^2,2),eps);
nearest = starts+min(max(along,0),1).*steps;
distance = min(vecnorm(nearest,2,2));
end % Ends fcn_INTERNAL_distanceToLine

%% fcn_INTERNAL_nearestRoad
function index = fcn_INTERNAL_nearestRoad(labels, candidates, points)
% Which of these roads a new label belongs to: the nearest on average
distances = zeros(size(candidates));
for ith_road = 1:numel(candidates)
    centerLine = labels.Road(candidates(ith_road)).Lanes.Items(1).LatLon;
    each = zeros(size(points,1),1);
    for ith_point = 1:size(points,1)
        each(ith_point) = fcn_INTERNAL_distanceToLine(points(ith_point,:),centerLine);
    end
    distances(ith_road) = mean(each);
end
[~, nearest] = min(distances);
index = candidates(nearest);
end % Ends fcn_INTERNAL_nearestRoad

%% fcn_INTERNAL_findPoint
function found = fcn_INTERNAL_findPoint(windowHandle, latLon)
% The point of the current step nearest to a click: its entry of
% fcn_INTERNAL_targets, with the number of the point. [] if none is near.
state = windowHandle.UserData;
found = [];
best = fcn_INTERNAL_reach(windowHandle);
targets = fcn_INTERNAL_targets(state.Labels,state.Current);
for ith_target = 1:numel(targets)
    distances = vecnorm(fcn_INTERNAL_toMeters(targets(ith_target).LatLon,latLon),2,2);
    [distance, ith_point] = min(distances);
    if distance<=best
        best = distance;
        found = targets(ith_target);
        found.Point = ith_point;
    end
end
end % Ends fcn_INTERNAL_findPoint

%% fcn_INTERNAL_targets
function targets = fcn_INTERNAL_targets(labels, current)
% Everything of the current step whose points can be moved. In the step that
% splits the area into roads, these are the center lines and the junctions.
targets = struct('Kind',{},'Step',{},'Index',{},'Item',{},'LatLon',{});
switch current.Step
    case 'Check'
        return
    case 'Split'
        for ith_road = 1:numel(labels.Road)
            targets(end+1) = struct('Kind','Road','Step','Lanes','Index',ith_road,'Item',1,'LatLon',labels.Road(ith_road).Lanes.Items(1).LatLon); %#ok<AGROW>
        end
        for ith_junction = 1:numel(labels.Junction)
            targets(end+1) = struct('Kind','Junction','Step','','Index',ith_junction,'Item',0,'LatLon',labels.Junction(ith_junction).LatLon); %#ok<AGROW>
        end
    otherwise
        for ith_index = current.Index
            step = fcn_INTERNAL_getStep(labels,current,ith_index);
            for ith_item = 1:numel(step.Items)
                targets(end+1) = struct('Kind',current.Kind,'Step',current.Step,'Index',ith_index,'Item',ith_item,'LatLon',step.Items(ith_item).LatLon); %#ok<AGROW>
            end
        end
end
end % Ends fcn_INTERNAL_targets

%% fcn_INTERNAL_movePoint
function fcn_INTERNAL_movePoint(windowHandle, which, latLon)
state = windowHandle.UserData;
delete(findall(state.Map,'Tag','drawing'));
if isempty(which)
    return
end
labels = state.Labels;
if which.Item==0
    labels.Junction(which.Index).LatLon = latLon;
else
    place = struct('Kind',which.Kind,'Step',which.Step);
    step = fcn_INTERNAL_getStep(labels,place,which.Index);
    step.Items(which.Item).LatLon(which.Point,:) = latLon;
    step.Items(which.Item).Checked = true;   % a person has looked at it now
    labels = fcn_INTERNAL_setStep(labels,place,which.Index,step);
    if strcmp(which.Step,'Lanes')
        labels = fcn_INTERNAL_lanesChanged(labels,which.Index);
    end
end
fcn_INTERNAL_change(windowHandle,labels);
fcn_INTERNAL_message(windowHandle,'Moved. Drag the next white circle, or press Escape when done.');
end % Ends fcn_INTERNAL_movePoint

%% fcn_INTERNAL_removeAt
function fcn_INTERNAL_removeAt(windowHandle, latLon)
% Removes the label of the current step nearest to the click
state = windowHandle.UserData;
labels = state.Labels;
best = fcn_INTERNAL_reach(windowHandle);
found = {};
if strcmp(state.Current.Step,'Split')
    for ith_road = 1:numel(labels.Road)
        compare(labels.Road(ith_road).Lanes.Items(1).LatLon,{'Road',ith_road});
    end
    for ith_junction = 1:numel(labels.Junction)
        compare(labels.Junction(ith_junction).LatLon,{'Junction',ith_junction});
    end
    if ~isempty(found)
        labels.(found{1})(found{2}) = [];
        labels.Area.Split.Answer = 'started';
    end
else
    for ith_index = state.Current.Index
        step = fcn_INTERNAL_getStep(labels,state.Current,ith_index);
        for ith_item = 1:numel(step.Items)
            line = step.Items(ith_item).LatLon;
            if any(strcmp(step.Items(ith_item).Type,{'Outline','Can go','Cannot go'}))
                line = line([1:end 1],:);
            end
            compare(line,{ith_index,ith_item});
        end
    end
    if ~isempty(found)
        step = fcn_INTERNAL_getStep(labels,state.Current,found{1});
        step.Items(found{2}) = [];
        step.Answer = 'started';
        if isempty(step.Items), step.Answer = 'notLooked'; end
        labels = fcn_INTERNAL_setStep(labels,state.Current,found{1},step);
    end
end
if isempty(found)
    fcn_INTERNAL_message(windowHandle,'No label of this step is that near. Click on the line itself.');
    return
end
fcn_INTERNAL_change(windowHandle,labels);

    function compare(line, which)
        distance = fcn_INTERNAL_distanceToLine(latLon,line);
        if distance<=best
            best = distance; found = which;
        end
    end % Ends compare
end % Ends fcn_INTERNAL_removeAt

%% fcn_INTERNAL_showDrawing
function fcn_INTERNAL_showDrawing(windowHandle, points)
% The line while it is being drawn
mapAxes = windowHandle.UserData.Map;
delete(findall(mapAxes,'Tag','drawing'));
if ~isempty(points)
    geoplot(mapAxes,points(:,1),points(:,2),'o-','Color',[1 0.5 0],'MarkerFaceColor',[1 1 1],'MarkerSize',7,'LineWidth',2, ...
        'Tag','drawing','HitTest','off');
end
end % Ends fcn_INTERNAL_showDrawing

%% fcn_INTERNAL_showMap
function fcn_INTERNAL_showMap(windowHandle)
% Draws all labels again. The current step is drawn strongest.
state = windowHandle.UserData;
mapAxes = state.Map;
labels = state.Labels;
current = state.Current;
delete(findall(mapAxes,'Tag','label'));
if isempty(state.Points)
    delete(findall(mapAxes,'Tag','drawing'));
end

for ith_item = 1:numel(labels.Area.Outline.Items)
    drawLine(closeIt(labels.Area.Outline.Items(ith_item).LatLon),[0.1 0.9 1],2,'-');
end

% Arrows and areas: only while they matter, so that they do not hide the roads
if any(strcmp(current.Step,{'InOut','Paths','Check'}))
    for ith_item = 1:numel(labels.Area.InOut.Items)
        item = labels.Area.InOut.Items(ith_item);
        switch item.Type
            case 'Can go'
                drawArea(item.LatLon,[0.2 0.55 0.95]);
            case 'Cannot go'
                drawArea(item.LatLon,[0.9 0.1 0.1]);
            otherwise
                arrowColor = [0.2 0.9 0.3];
                if strcmp(item.Type,'Out'), arrowColor = [1 0.55 0.1]; end
                if strcmp(item.Type,'Both ways'), arrowColor = [1 1 1]; end
                drawArrow(item.LatLon,arrowColor,strcmp(item.Type,'Both ways'));
                drawText(item.LatLon(1,:),item.Type,arrowColor*0.5);
        end
    end
end
if any(strcmp(current.Step,{'Paths','Split'}))
    for ith_item = 1:numel(labels.Area.Paths.Items)
        pathWidth = 3;
        if ~isempty(labels.Road), pathWidth = 1; end   % the roads matter more now
        drawLine(labels.Area.Paths.Items(ith_item).LatLon,[0.35 0.65 1],pathWidth,'-');
    end
end

for ith_road = 1:numel(labels.Road)
    road = labels.Road(ith_road);
    isCurrent = strcmp(current.Kind,'Road') && any(current.Index==ith_road);
    lanes = road.Lanes.Items(1);
    laneColor = [0.3 1 0.8];
    if isCurrent, laneColor = [1 0.6 0.1]; end
    if strcmp(current.Step,'Lanes') || isempty(road.Paint.Items)
        lines = fcn_HandTrace_laneLines(lanes.LatLon,LanesForward=lanes.Settings.LanesForward, ...
            LanesBackward=lanes.Settings.LanesBackward,LaneWidth=lanes.Settings.LaneWidth,FigNum=-1);
        for ith_line = 1:numel(lines)
            drawLine(lines(ith_line).LatLon,laneColor,1.5,'--');
        end
    end
    if any(strcmp(current.Step,{'Split','Lanes'}))
        drawLine(lanes.LatLon,laneColor,3,'-');   % the center line, which can be moved
    end
    for ith_item = 1:numel(road.Paint.Items)
        item = road.Paint.Items(ith_item);
        if ~item.Checked
            drawLine(item.LatLon,[1 0.3 0.9],6,'-',0.45);  % pink behind it: not accepted yet
        end
        [paintColor, lineStyle] = fcn_INTERNAL_paintLook(item.Type,state.Markings);
        drawLine(item.LatLon,paintColor,2,lineStyle);
    end
    for ith_item = 1:numel(road.Objects.Items)
        item = road.Objects.Items(ith_item);
        drawLine(item.LatLon,[1 0.4 0.3],2.5,'-');
        if size(item.LatLon,1)==1
            drawPoints(item.LatLon,[1 0.4 0.3]);
        end
        drawText(item.LatLon(1,:),item.Type,[0.5 0.1 0.05]);
    end
    nameColor = [0.05 0.35 0.25];
    if isCurrent, nameColor = [0.75 0.35 0]; end
    middle = floor(size(lanes.LatLon,1)/2);
    drawText(mean(lanes.LatLon(middle:middle+1,:),1),road.Name,nameColor);  % between two points, so that it hides none
end
for ith_junction = 1:numel(labels.Junction)
    junction = labels.Junction(ith_junction);
    drawPoints(junction.LatLon,[0.6 0.4 1]);
    drawText(junction.LatLon,junction.Name,[0.3 0.15 0.6]);
    for ith_item = 1:numel(junction.Connections.Items)
        drawLine(junction.Connections.Items(ith_item).LatLon,[0.75 0.6 1],2.5,'-');
    end
end

% The points of this step, always; larger while they can be moved
pointSize = 5;
if strcmp(state.Mode,'correct'), pointSize = 11; end
targets = fcn_INTERNAL_targets(labels,current);
for ith_target = 1:numel(targets)
    drawPoints(targets(ith_target).LatLon,[1 1 1],pointSize);
end

    function latLon = closeIt(latLon)
        latLon = latLon([1:end 1],:);
    end % Ends closeIt

    function drawLine(latLon, lineColor, lineWidth, lineStyle, opacity)
        if nargin<5, opacity = 1; end
        geoplot(mapAxes,latLon(:,1),latLon(:,2),lineStyle,'Color',[lineColor opacity],'LineWidth',lineWidth,'Tag','label','HitTest','off');
    end % Ends drawLine

    function drawPoints(latLon, faceColor, markerSize)
        if nargin<3, markerSize = 8; end
        geoplot(mapAxes,latLon(:,1),latLon(:,2),'o','MarkerSize',markerSize,'MarkerFaceColor',faceColor,'MarkerEdgeColor',[0 0 0],'Tag','label','HitTest','off');
    end % Ends drawPoints

    function drawArea(latLon, areaColor)
        outline = closeIt(latLon);
        drawLine(outline,areaColor,2.5,'-');
        geoplot(mapAxes,geopolyshape(outline(:,1),outline(:,2)),'FaceColor',areaColor,'FaceAlpha',0.25,'EdgeColor','none','Tag','label','HitTest','off');
    end % Ends drawArea

    function drawText(latLon, text_, backColor)
        text(mapAxes,latLon(1),latLon(2),text_,'FontSize',11,'FontWeight','bold','Color',[1 1 1],'BackgroundColor',backColor, ...
            'Margin',2,'Tag','label','HitTest','off','Interpreter','none','Clipping','on');
    end % Ends drawText

    function drawArrow(latLon, arrowColor, isBothWays)
        drawLine(latLon,arrowColor,4,'-');
        drawHead(latLon(1,:),latLon(2,:),arrowColor);
        if isBothWays, drawHead(latLon(2,:),latLon(1,:),arrowColor); end
    end % Ends drawArrow

    function drawHead(tail, tip, arrowColor)
        % Two short strokes at the tip, 35 degrees off the arrow
        back = fcn_INTERNAL_toMeters(tail,tip);
        back = back/max(norm(back),eps)*min(0.4*norm(back),6);
        turn = @(angle) back*[cosd(angle) sind(angle); -sind(angle) cosd(angle)];
        strokes = [turn(35); 0 0; turn(-35)];
        drawLine([tip(1)+strokes(:,2)/111320, tip(2)+strokes(:,1)/(111320*cosd(tip(1)))],arrowColor,4,'-');
    end % Ends drawHead
end % Ends fcn_INTERNAL_showMap

%% fcn_INTERNAL_paintLook
function [paintColor, lineStyle] = fcn_INTERNAL_paintLook(type, markings)
% Color and dashes of a kind of paint, from the list of standard markings
paintColor = [0.6 0.6 1]; lineStyle = ':';   % "Cannot see", and kinds not in the list
which = find(strcmp({markings.Name},type),1);
if ~isempty(which)
    paintColor = markings(which).Color;
    lineStyle = '-';
    if isfinite(markings(which).SegmentFeet), lineStyle = '--'; end
end
end % Ends fcn_INTERNAL_paintLook
