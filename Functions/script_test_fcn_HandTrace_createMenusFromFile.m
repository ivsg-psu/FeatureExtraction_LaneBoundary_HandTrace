% script_test_fcn_HandTrace_createMenusFromFile
% This is a script to exercise the function:
% fcn_HandTrace_createMenusFromFile.m
%
% This script was written on 2026_05_15 by S. Brennan
% Questions or comments? sbrennan@psu.edu

% REVISION HISTORY:
%
% As: script_test_fcn_HandTrace_createMenusFromFile
%
% 2026_05_15 by Sean Brennan, sbrennan@psu.edu
% - Wrote the code originally using fcn_GetUserInputPath_getUserInputPath
%   % as a starter
%
%
% 2026_06_10 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_HandTrace_createMenusFromFile
%   % * Added complex test cases that match real usage
%   % * Added simple test cases that match real usage
%
% 2026_12_27 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_HandTrace_createMenusFromFile
%   % * Fixed the first demo case, whose lines lacked the five parts now needed
%   % * Added test case 20001: save then load, at every menu level
%   % * Added test case 20002: edit, show, save and load every drawing type
%   % * Moved the list of road features to Data/MenuCategories.txt
%   % * Added test case 20003: that list has no faulty or repeated line


% TO-DO:
%
% 2026_05_15 by Sean Brennan, sbrennan@psu.edu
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
fprintf(1,'Figure: 1XXXXXX: DEMO cases - all are interactive so commented out\n');



%% DEMO case: basic example
figNum = 10001;
titleString = sprintf('DEMO case: basic example ');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;


% Create a temporary file with menu definitions
% Each line: menu name, color, size, required or notRequired, drawing type
txt = [
    "Signs_Green_Go, [0 1 0], 5, notRequired, oneSidedSegment"
	"Waypoints, [0 0 1], 20, notRequired, points"
    "Segments, 0.5*[1 1 1], 5, notRequired, path"
    "Paints_Red, [1 0 0], 5, notRequired, path"
];

fname = "menu_def.txt";
writelines(txt, fname);

% Create a map figure and build menus from the file
figHandle = figure('Name', 'Menu Example');
fcn_plotRoad_plotLL([],[],(figHandle));
fcn_HandTrace_createMenusFromFile(fname, figHandle);

% Check that the menus exist, at all three levels
menuStruct = get(figHandle,'UserData');
assert(isstruct(menuStruct.Signs.Green.Go)); % three levels: Signs, Green, Go
assert(strcmp(menuStruct.Waypoints.selfDrawingType,'points'));
assert(~isempty(findall(figHandle,'Type','uimenu','Text','Load Data')));

% Clean up (optional)
delete(fname)


%% DEMO case: basic example
figNum = 10002;
titleString = sprintf('DEMO case: example for Hand Trace');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

% Format:
% subcategoryName, defaultColorAs1x3, defaultSize, required (anything else is NOT required), patch or segment or points
% subcategoryName, defaultColorAs1x3, defaultSize, isRequiredAs1or0, isRoot0orisAABB1orIsPatch2orisLine3
% Create a temporary file with menu definitions
txt = [
	"AABBs, 0.5*[1 1 1], 5, notRequired, aabb" % Axis-aligned bounding box - these define the area that is being marked
	"AABBs_LocalRegion, 0.5*[1 1 1], 5, notRequired, aabb"  % Local region is the area in which definitions are valid within this file
	"AABBs_DummyRegion, 0.5*[1 1 1], 5, notRequired, aabb"  % Local region is the area in which definitions are valid within this file
	];

fname = "menu_def.txt";
writelines(txt, fname);

% Create a figure and build menus from the file
figHandle = figure('Name', 'Menu Example');
fcn_plotRoad_plotLL([],[],(figHandle));
set(gca,'MapCenter',[40.793695059681355 -77.864213807810174],'ZoomLevel',20);
	
fcn_HandTrace_createMenusFromFile(fname, figHandle);

% Clean up (optional)
delete(fname)

%% DEMO case: advanced example
figNum = 10003;
titleString = sprintf('DEMO case: advanced example for Hand Trace');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

% The full list of road features
fname = fullfile(fileparts(which('fcn_HandTrace_createMenusFromFile')),'..','Data','MenuCategories.txt');

% Create a figure and build menus from the file
figHandle = figure('Name', 'Menu Example');
fcn_plotRoad_plotLL([],[],(figHandle));
set(gca,'MapCenter',[40.793695059681355 -77.864213807810174],'ZoomLevel',20);
	
fcn_HandTrace_createMenusFromFile(fname, figHandle);

% Check that the full list became menus
menuStruct = get(figHandle,'UserData');
assert(strcmp(menuStruct.Regions.Paved.Intersection.selfDrawingType,'patch'));

% The list is part of the repo, so it is not deleted here


%% Test cases start here. These are very simple, usually trivial
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%  _______ ______  _____ _______ _____
% |__   __|  ____|/ ____|__   __/ ____|
%    | |  | |__  | (___    | | | (___
%    | |  |  __|  \___ \   | |  \___ \
%    | |  | |____ ____) |  | |  ____) |
%    |_|  |______|_____/   |_| |_____/
%
%
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=TESTS
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figures start with 2

close all;
fprintf(1,'Figure: 2XXXXXX: TEST mode cases\n');

% These cases press the menu items from code. The windows that would wait for
% a person (file choosers, questions, map clicks) are replaced by small
% stand-in functions in a temporary folder, for automatic testing only. No
% map pictures are downloaded, and nothing is saved in the repo.

%% TEST case: saving then loading brings back the points of every menu level
figNum = 20001;
titleString = sprintf('TEST case: saving then loading brings back the points of every menu level');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

[standInFolder, cleanupStandIns] = fcn_INTERNAL_makeStandIns;
menuLines = [
	"Waypoints, [1 0 0], 5, notRequired, path"
	"Stripes_Implied, [0 1 0], 5, notRequired, path"
	"Stripes_Painted_White, [0 0 1], 5, notRequired, path"
	"Stripes_Painted_Yellow, [1 1 0], 5, notRequired, path"
	];
figHandle = fcn_INTERNAL_makeMenuFigure(figNum, menuLines, standInFolder);

% Put different points into one entry of each level, and leave Yellow empty
pointsTop    = [40.7930 -77.8640; 40.7931 -77.8641];
pointsSecond = [40.7932 -77.8642; 40.7933 -77.8643; 40.7934 -77.8644];
pointsThird  = [40.7935 -77.8645; nan nan; 40.7936 -77.8646; 40.7937 -77.8647];
menuStruct = get(figHandle,'UserData');
menuStruct.Waypoints.selfData             = pointsTop;
menuStruct.Stripes.Implied.selfData       = pointsSecond;
menuStruct.Stripes.Painted.White.selfData = pointsThird;
menuStruct.Stripes.selfIsVisible               = true;
menuStruct.Stripes.Painted.selfIsVisible       = true;
menuStruct.Stripes.Painted.White.selfIsVisible = true;
set(figHandle,'UserData',menuStruct);

fcn_INTERNAL_pressMenu(figHandle,'Save Data');
savedFiles = dir(fullfile(standInFolder,'*.mat'));
assert(isscalar(savedFiles));

% Load into a second figure, so nothing can be left over from the first
close(figHandle);
figHandle = fcn_INTERNAL_makeMenuFigure(figNum, menuLines, standInFolder);
fcn_INTERNAL_pressMenu(figHandle,'Load Data');
loadedStruct = get(figHandle,'UserData');

% Check variable values
assert(isequaln(loadedStruct.Stripes.Implied.selfData, pointsSecond));
assert(isequaln(loadedStruct.Stripes.Painted.White.selfData, pointsThird));
assert(isequaln(loadedStruct.Waypoints.selfData, pointsTop));
assert(isequaln(loadedStruct.Stripes.Painted.Yellow.selfData, [nan nan]));

% Check that the third-level points are also drawn, and visible
plotHandle = loadedStruct.Stripes.Painted.White.selfDataHandleToDataPlot;
assert(isequaln([plotHandle.LatitudeData(:) plotHandle.LongitudeData(:)], pointsThird));
assert(strcmp(plotHandle.Visible,'on'));

% Saving the loaded session again must keep everything
delete(fullfile(standInFolder,'*.mat'));
fcn_INTERNAL_pressMenu(figHandle,'Save Data');
savedFiles = dir(fullfile(standInFolder,'*.mat'));
secondSave = load(fullfile(savedFiles(1).folder,savedFiles(1).name),'menuStruct');
assert(isequaln(secondSave.menuStruct.Stripes.Painted.White.selfData, pointsThird));
assert(isequaln(secondSave.menuStruct.Waypoints.selfData, pointsTop));
close(figHandle);
clear cleanupStandIns

%% TEST case: every drawing type can be edited, hidden, shown, saved and loaded
figNum = 20002;
titleString = sprintf('TEST case: every drawing type can be edited, hidden, shown, saved and loaded');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

drawingTypes = {'path','points','patch','aabb','directedPath','directedPathTwoWay','oneSidedSegment'};
fourPoints = [40.7930 -77.8640; 40.7932 -77.8640; 40.7932 -77.8643; 40.7930 -77.8643];

for ith_type = 1:length(drawingTypes)
	thisType = drawingTypes{ith_type};
	fprintf(1,'\tDrawing type: %s\n',thisType);

	[standInFolder, cleanupStandIns] = fcn_INTERNAL_makeStandIns;
	menuLines = [
		"Things, [1 0 0], 5, notRequired, path"
		sprintf("Things_Entry, [0 0 1], 4, notRequired, %s",thisType)
		];
	figHandle = fcn_INTERNAL_makeMenuFigure(figNum, menuLines, standInFolder);

	% The stand-in for the map clicks returns these points
	clickedPoints = fourPoints;
	if any(strcmp(thisType,{'aabb','oneSidedSegment'}))
		clickedPoints = fourPoints([1 3],:);
	end
	setappdata(groot,'HandTraceTestClickedPoints',clickedPoints);

	% Edit twice: the first edit creates the drawing, the second reuses it
	fcn_INTERNAL_pressMenu(figHandle,'Edit');
	fcn_INTERNAL_pressMenu(figHandle,'Edit');
	editedStruct = get(figHandle,'UserData');
	assert(isequaln(editedStruct.Things.Entry.selfData, clickedPoints));
	assert(strcmp(editedStruct.Things.Entry.selfDrawingType, thisType));

	% Show and hide the whole category
	fcn_INTERNAL_pressMenu(figHandle,'Show Category');
	fcn_INTERNAL_pressMenu(figHandle,'Hide Category');
	fcn_INTERNAL_pressMenu(figHandle,'Show Category');

	% Save, then load into a new figure
	fcn_INTERNAL_pressMenu(figHandle,'Save Data');
	close(figHandle);
	figHandle = fcn_INTERNAL_makeMenuFigure(figNum, menuLines, standInFolder);
	fcn_INTERNAL_pressMenu(figHandle,'Load Data');
	loadedStruct = get(figHandle,'UserData');
	assert(isequaln(loadedStruct.Things.Entry.selfData, clickedPoints));
	assert(strcmp(loadedStruct.Things.Entry.selfDrawingType, thisType));

	close(figHandle);
	clear cleanupStandIns
end

%% TEST case: the list of road features in the Data folder is sound
figNum = 20003;
titleString = sprintf('TEST case: the list of road features in the Data folder is sound');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

menuFile = fullfile(fileparts(which('fcn_HandTrace_createMenusFromFile')),'..','Data','MenuCategories.txt');
menuLines = strtrim(readlines(menuFile));
menuLines = menuLines(menuLines~="" & ~startsWith(menuLines,"%"));
assert(numel(menuLines)>300);

for ith_line = 1:numel(menuLines)
	lineParts = strtrim(split(menuLines(ith_line),','));
	assert(numel(lineParts)==5,'Not five parts: %s',menuLines(ith_line));
	menuLevels = split(lineParts(1),'_');
	assert(numel(menuLevels)<=3,'More than three levels: %s',lineParts(1));
	assert(all(arrayfun(@isvarname,menuLevels)),'Not a valid name: %s',lineParts(1));
	assert(~contains(lineParts(1),'self'),'Names may not contain "self": %s',lineParts(1));
	assert(any(strcmpi(lineParts(5),{'path','points','patch','aabb','directedPath','directedPathTwoWay','oneSidedSegment'})), ...
		'Unknown drawing type: %s',menuLines(ith_line));
end
menuNames = strtrim(extractBefore(menuLines,','));
assert(numel(unique(menuNames))==numel(menuNames),'A name is in the list twice');

% Intersections are traced as regions, drawn as patches
intersectionLine = menuLines(menuNames=="Regions_Paved_Intersection");
assert(isscalar(intersectionLine));
assert(endsWith(intersectionLine,'patch'));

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
fprintf(1,'Figure: 8XXXXXX: FAST mode cases - none because this is a plotting function\n');

% %% Basic example - NO FIGURE
% figNum = 80001;
% fprintf(1,'Figure: %.0f: FAST mode, empty figNum\n',figNum);
% figure(figNum); close(figNum);
%
% dataSetNumber = 9;
%
% % Load some test data
% tempXYdata = fcn_INTERNAL_loadExampleData(dataSetNumber);
%
% start_definition = [10 3 0 0]; % Radius 10, 3 points must pass near [0,0]
% end_definition = [30 3 0 -60]; % Radius 30, 3 points must pass near [0,-60]
% excursion_definition = []; % empty
%
% [cell_array_of_lap_indices, ...
%     cell_array_of_entry_indices, cell_array_of_exit_indices] = ...
%     fcn_Laps_breakDataIntoLapIndices(...
%     tempXYdata,...
%     start_definition,...
%     end_definition,...
%     excursion_definition,...
%     ([]));
%
% % Check variable types
% assert(iscell(cell_array_of_lap_indices));
% assert(iscell(cell_array_of_entry_indices));
% assert(iscell(cell_array_of_exit_indices));
%
% % Check variable sizes
% Nlaps = 3;
% assert(isequal(Nlaps,length(cell_array_of_lap_indices)));
% assert(isequal(Nlaps,length(cell_array_of_entry_indices)));
% assert(isequal(Nlaps,length(cell_array_of_exit_indices)));
%
% % Check variable values
% % Are the laps starting at expected points?
% assert(isequal(2,min(cell_array_of_lap_indices{1})));
% assert(isequal(102,min(cell_array_of_lap_indices{2})));
% assert(isequal(215,min(cell_array_of_lap_indices{3})));
%
% % Are the laps ending at expected points?
% assert(isequal(88,max(cell_array_of_lap_indices{1})));
% assert(isequal(199,max(cell_array_of_lap_indices{2})));
% assert(isequal(293,max(cell_array_of_lap_indices{3})));
%
% % Make sure plot did NOT open up
% figHandles = get(groot, 'Children');
% assert(~any(figHandles==figNum));
%
%
% %% Basic fast mode - NO FIGURE, FAST MODE
% figNum = 80002;
% fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
% figure(figNum); close(figNum);
%
% dataSetNumber = 9;
%
% % Load some test data
% tempXYdata = fcn_INTERNAL_loadExampleData(dataSetNumber);
%
% start_definition = [10 3 0 0]; % Radius 10, 3 points must pass near [0,0]
% end_definition = [30 3 0 -60]; % Radius 30, 3 points must pass near [0,-60]
% excursion_definition = []; % empty
%
% [cell_array_of_lap_indices, ...
%     cell_array_of_entry_indices, cell_array_of_exit_indices] = ...
%     fcn_Laps_breakDataIntoLapIndices(...
%     tempXYdata,...
%     start_definition,...
%     end_definition,...
%     excursion_definition,...
%     (-1));
%
% % Check variable types
% assert(iscell(cell_array_of_lap_indices));
% assert(iscell(cell_array_of_entry_indices));
% assert(iscell(cell_array_of_exit_indices));
%
% % Check variable sizes
% Nlaps = 3;
% assert(isequal(Nlaps,length(cell_array_of_lap_indices)));
% assert(isequal(Nlaps,length(cell_array_of_entry_indices)));
% assert(isequal(Nlaps,length(cell_array_of_exit_indices)));
%
% % Check variable values
% % Are the laps starting at expected points?
% assert(isequal(2,min(cell_array_of_lap_indices{1})));
% assert(isequal(102,min(cell_array_of_lap_indices{2})));
% assert(isequal(215,min(cell_array_of_lap_indices{3})));
%
% % Are the laps ending at expected points?
% assert(isequal(88,max(cell_array_of_lap_indices{1})));
% assert(isequal(199,max(cell_array_of_lap_indices{2})));
% assert(isequal(293,max(cell_array_of_lap_indices{3})));
%
% % Make sure plot did NOT open up
% figHandles = get(groot, 'Children');
% assert(~any(figHandles==figNum));
%
%
% %% Compare speeds of pre-calculation versus post-calculation versus a fast variant
% figNum = 80003;
% fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);
% figure(figNum);
% close(figNum);
%
% dataSetNumber = 9;
%
% % Load some test data
% tempXYdata = fcn_INTERNAL_loadExampleData(dataSetNumber);
%
% start_definition = [10 3 0 0]; % Radius 10, 3 points must pass near [0,0]
% end_definition = [30 3 0 -60]; % Radius 30, 3 points must pass near [0,-60]
% excursion_definition = []; % empty
%
%
% Niterations = 50;
%
% % Do calculation without pre-calculation
% tic;
% for ith_test = 1:Niterations
%     % Call the function
%     [cell_array_of_lap_indices, ...
%         cell_array_of_entry_indices, cell_array_of_exit_indices] = ...
%         fcn_Laps_breakDataIntoLapIndices(...
%         tempXYdata,...
%         start_definition,...
%         end_definition,...
%         excursion_definition,...
%         ([]));
% end
% slow_method = toc;
%
% % Do calculation with pre-calculation, FAST_MODE on
% tic;
% for ith_test = 1:Niterations
%     % Call the function
%     [cell_array_of_lap_indices, ...
%         cell_array_of_entry_indices, cell_array_of_exit_indices] = ...
%         fcn_Laps_breakDataIntoLapIndices(...
%         tempXYdata,...
%         start_definition,...
%         end_definition,...
%         excursion_definition,...
%         (-1));
% end
% fast_method = toc;
%
% % Make sure plot did NOT open up
% figHandles = get(groot, 'Children');
% assert(~any(figHandles==figNum));
%
% % Plot results as bar chart
% figure(373737);
% clf;
% hold on;
%
% X = categorical({'Normal mode','Fast mode'});
% X = reordercats(X,{'Normal mode','Fast mode'}); % Forces bars to appear in this exact order, not alphabetized
% Y = [slow_method fast_method ]*1000/Niterations;
% bar(X,Y)
% ylabel('Execution time (Milliseconds)')
%
%
% % Make sure plot did NOT open up
% figHandles = get(groot, 'Children');
% assert(~any(figHandles==figNum));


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

%% Fail conditions
if 1==0
	%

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
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%§

%% fcn_INTERNAL_makeStandIns
function [standInFolder, cleanupObject] = fcn_INTERNAL_makeStandIns
% Makes a temporary folder of functions that answer for a person, and puts it
% at the front of the path. When cleanupObject is cleared, the path, the map
% setting and the folder go back to how they were.
standInFolder = tempname;
mkdir(standInFolder);
oldPath = path;
oldBasemap = get(groot,'defaultGeoaxesBasemap');

% Answers to the questions and file choosers of Save Data and Load Data
fcn_INTERNAL_writeStandIn(standInFolder,'menu',       'function choice = menu(varargin)', 'choice = 1;');
fcn_INTERNAL_writeStandIn(standInFolder,'uiconfirm',  'function choice = uiconfirm(varargin)', 'choice = ''Yes'';');
fcn_INTERNAL_writeStandIn(standInFolder,'uiputfile',  'function [file, path] = uiputfile(defaultFull, varargin)', ...
	'[~,name,ext] = fileparts(defaultFull); file = [name ext]; path = fileparts(mfilename(''fullpath''));');
fcn_INTERNAL_writeStandIn(standInFolder,'uigetfile',  'function [file, path] = uigetfile(varargin)', ...
	'path = fileparts(mfilename(''fullpath'')); listing = dir(fullfile(path,''*.mat'')); file = listing(1).name;');

% The map clicks: same input check as the library, then the prepared points
fcn_INTERNAL_writeStandIn(standInFolder,'fcn_GetUserInputPath_getUserInputPath', ...
	'function points = fcn_GetUserInputPath_getUserInputPath(~, ~, inputType)', ...
	['assert(any(strcmpi(inputType,{''path'',''points'',''patch'',''aabb'',''directedpath'',''onesidedsegment''})),' ...
	'''Drawing type %s is not accepted by GetUserInputPath'',inputType); ' ...
	'points = getappdata(groot,''HandTraceTestClickedPoints'');']);

% No map pictures from the internet
fcn_INTERNAL_writeStandIn(standInFolder,'geobasemap', 'function geobasemap(varargin)', '');
set(groot,'defaultGeoaxesBasemap','none');

addpath(standInFolder,'-begin');
rehash path
cleanupObject = onCleanup(@() fcn_INTERNAL_removeStandIns(standInFolder, oldPath, oldBasemap));
end % Ends fcn_INTERNAL_makeStandIns

%% fcn_INTERNAL_writeStandIn
function fcn_INTERNAL_writeStandIn(folder, functionName, firstLine, bodyLine)
writelines([string(firstLine); string(bodyLine); "end"], fullfile(folder,[functionName '.m']));
end % Ends fcn_INTERNAL_writeStandIn

%% fcn_INTERNAL_removeStandIns
function fcn_INTERNAL_removeStandIns(standInFolder, oldPath, oldBasemap)
path(oldPath);
set(groot,'defaultGeoaxesBasemap',oldBasemap);
if isappdata(groot,'HandTraceTestClickedPoints')
	rmappdata(groot,'HandTraceTestClickedPoints');
end
if isfolder(standInFolder)
	rmdir(standInFolder,'s');
end
end % Ends fcn_INTERNAL_removeStandIns

%% fcn_INTERNAL_makeMenuFigure
function figHandle = fcn_INTERNAL_makeMenuFigure(figNum, menuLines, folder)
% Makes a map figure with the given menu lines
menuFile = fullfile(folder,'menu_def.txt');
writelines(menuLines, menuFile);
figHandle = figure(figNum); clf(figHandle);
fcn_plotRoad_plotLL([],[],figHandle);
fcn_HandTrace_createMenusFromFile(menuFile, figHandle);
set(groot,'CurrentFigure',figHandle);
end % Ends fcn_INTERNAL_makeMenuFigure

%% fcn_INTERNAL_pressMenu
function fcn_INTERNAL_pressMenu(figHandle, menuText)
% Does what clicking the first menu item with this text does
set(groot,'CurrentFigure',figHandle);
menuHandle = findall(figHandle,'Type','uimenu','Text',menuText);
assert(~isempty(menuHandle),'No menu item named: %s',menuText);
menuHandle = menuHandle(1);
callback = menuHandle.MenuSelectedFcn;
callback(menuHandle,[]);
end % Ends fcn_INTERNAL_pressMenu
