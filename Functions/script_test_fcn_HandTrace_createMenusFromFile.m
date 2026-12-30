% script_test_fcn_HandTrace_createMenusFromFile
% This is a script to exercise the function:
% fcn_HandTrace_createMenusFromFile.m
%
% This script was written on 2026_05_15 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: test script v1.3 (2026-12-28)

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
%   % * Added test case 20004: the menus use their own figure
%   % * Added test case 20005: wrong inputs
%   % * Moved to the test script template v1.2; took out commented-out code
%   %   % left from the Laps library
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Section title as in the test script template v1.3
% - Added test case 20006: a session saved by an older version loads whole,
%   % without a warning
% - Added test case 20007: the menus say what is shown, also after loading
% - Added test case 20008: the map library is never given NaN
% - Test case 20002 gives a box five points, as GetUserInputPath now does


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
fprintf(1,'Figure: 1XXXXXX: DEMO cases\n');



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


%% DEMO case: two boxes that mark the area being traced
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
set(findobj(figHandle,'Type','geoaxes'),'MapCenter',[40.793695059681355 -77.864213807810174],'ZoomLevel',20);
	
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
set(findobj(figHandle,'Type','geoaxes'),'MapCenter',[40.793695059681355 -77.864213807810174],'ZoomLevel',20);
	
fcn_HandTrace_createMenusFromFile(fname, figHandle);

% Check that the full list became menus
menuStruct = get(figHandle,'UserData');
assert(strcmp(menuStruct.Regions.Paved.Intersection.selfDrawingType,'patch'));

% The list is part of the repo, so it is not deleted here


%% Check assertions for basic path operations and function testing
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
	if strcmp(thisType,'oneSidedSegment')
		clickedPoints = fourPoints([1 3],:);
	elseif strcmp(thisType,'aabb')
		% A box comes back as its four corners, with the first one repeated
		% (GetUserInputPath releases after v2026_06_27)
		clickedPoints = fourPoints([1 2 3 4 1],:);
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

%% TEST case: the menus work on their own figure, even when another is current
% MATLAB can make another figure current at any time, for example when the
% user clicks in it. Save, load and edit must still use the figure whose
% menu was chosen.
figNum = 20004;
titleString = sprintf('TEST case: the menus work on their own figure, even when another is current');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

[standInFolder, cleanupStandIns] = fcn_INTERNAL_makeStandIns;
menuLines = "Waypoints, [1 0 0], 5, notRequired, path";
figHandle = fcn_INTERNAL_makeMenuFigure(figNum, menuLines, standInFolder);
mapAxes = findobj(figHandle,'Type','geoaxes');
set(mapAxes,'MapCenter',[40.7937 -77.8642],'ZoomLevel',18);
drawnow;

% Another figure, with a map of another place, is the current one
otherFigure = figure(figNum+100); clf(otherFigure);
otherAxes = geoaxes(otherFigure);
set(otherAxes,'MapCenter',[30 -90],'ZoomLevel',10);
drawnow;

setappdata(groot,'HandTraceTestClickedPoints',[40.7930 -77.8640; 40.7931 -77.8641]);
fcn_INTERNAL_pressMenu(figHandle,'Edit',otherFigure);
assert(isempty(findobj(otherAxes,'Type','line')),'The trace was drawn in the other figure');

fcn_INTERNAL_pressMenu(figHandle,'Save Data',otherFigure);
savedFiles = dir(fullfile(standInFolder,'*.mat'));
assert(startsWith(savedFiles(1).name,'40.79'),'The file is named after the other figure''s map');

fcn_INTERNAL_pressMenu(figHandle,'Load Data',otherFigure);
assert(all(abs(otherAxes.MapCenter-[30 -90])<0.01),'Loading moved the other figure''s map');
assert(all(abs(mapAxes.MapCenter-[40.7937 -77.8642])<0.001));
assert(isempty(findobj(otherAxes,'Type','line')),'The loaded trace was drawn in the other figure');

close(figHandle); close(otherFigure);
clear cleanupStandIns

%% TEST case: wrong inputs stop with a clear error
figNum = 20005;
titleString = sprintf('TEST case: wrong inputs stop with a clear error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

oldFlags = {getenv('MATLABFLAG_HANDTRACE_FLAG_CHECK_INPUTS'), getenv('MATLABFLAG_HANDTRACE_FLAG_DO_DEBUG')};
setenv('MATLABFLAG_HANDTRACE_FLAG_CHECK_INPUTS','1');
setenv('MATLABFLAG_HANDTRACE_FLAG_DO_DEBUG','0');

figHandle = figure(figNum); clf(figHandle);
menuFile = fullfile(fileparts(which('fcn_HandTrace_createMenusFromFile')),'..','Data','MenuCategories.txt');
badCases = {
	'noSuchFile.txt', figHandle, 'HandTrace:createMenusFromFile:badFile'
	3,                figHandle, 'HandTrace:createMenusFromFile:badFile'
	menuFile,         -5,        'HandTrace:createMenusFromFile:badFigure'
	};
for ith_case = 1:size(badCases,1)
	errorID = '';
	try
		fcn_HandTrace_createMenusFromFile(badCases{ith_case,1}, badCases{ith_case,2});
	catch thisError
		errorID = thisError.identifier;
	end
	assert(strcmp(errorID,badCases{ith_case,3}),'Case %.0f gave: %s',ith_case,errorID);
end
assert(isempty(findall(figHandle,'Type','uimenu','Text','Load Data')),'A wrong input still made menus');

setenv('MATLABFLAG_HANDTRACE_FLAG_CHECK_INPUTS',oldFlags{1});
setenv('MATLABFLAG_HANDTRACE_FLAG_DO_DEBUG',oldFlags{2});
close(figHandle);

%% TEST case: a session saved by an older version loads whole, without a warning
figNum = 20006;
titleString = sprintf('TEST case: a session saved by an older version loads whole, without a warning');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% A copy of a session in the Data folder, saved in June 2026
[standInFolder, cleanupStandIns] = fcn_INTERNAL_makeStandIns;
sessionName = '40.79334732N_77.86493867W_40.79404280N_77.86348894W_20.000.mat';
dataFolder = fullfile(fileparts(which('fcn_HandTrace_createMenusFromFile')),'..','Data');
copyfile(fullfile(dataFolder,sessionName),standInFolder);

menuLines = "Waypoints, [1 0 0], 5, notRequired, path";
figHandle = fcn_INTERNAL_makeMenuFigure(figNum, menuLines, standInFolder);
printedText = evalc('fcn_INTERNAL_pressMenu(figHandle,''Load Data'');');
assert(~contains(printedText,'Warning'),'Loading printed: %s',printedText);

% The menus are now those of the session, with its one trace: a box
loadedStruct = get(figHandle,'UserData');
assert(~isfield(loadedStruct,'Waypoints'));
assert(isequal(size(loadedStruct.AABBs.LocalRegion.selfData),[2 2]));
assert(all(isfinite(loadedStruct.AABBs.LocalRegion.selfData(:))));

close(figHandle);
clear cleanupStandIns

%% TEST case: the menus say what is shown, also after loading
figNum = 20007;
titleString = sprintf('TEST case: the menus say what is shown, also after loading');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

[standInFolder, cleanupStandIns] = fcn_INTERNAL_makeStandIns;
menuLines = [
	"Regions, [1 0 0], 5, notRequired, patch"
	"Regions_ParkingLot, [1 0 0], 5, notRequired, path"
	"Regions_Paved_Road, [1 0 0], 5, notRequired, path"
	"Stripes, [0 0 1], 5, notRequired, path"
	"Stripes_White, [0 0 1], 5, notRequired, path"
	];
figHandle = fcn_INTERNAL_makeMenuFigure(figNum, menuLines, standInFolder);
setappdata(groot,'HandTraceTestClickedPoints',[40.7930 -77.8640; 40.7931 -77.8641]);

% Open the first menu (Regions), then edit its entry twice
menuStruct = get(figHandle,'UserData');
assert(strcmp(menuStruct.Regions.ParkingLot.selfHandle.Visible,'off'));
callback = menuStruct.Regions.selfHandleShowOnFig.MenuSelectedFcn;
callback(menuStruct.Regions.selfHandleShowOnFig,[]);
for ith_edit = 1:2
	callback = menuStruct.Regions.ParkingLot.selfHandleEdit.MenuSelectedFcn;
	callback(menuStruct.Regions.ParkingLot.selfHandleEdit,[]);
	assert(strcmp(menuStruct.Regions.ParkingLot.selfHandleShowOnFig.Text,'Hide on Figure'),'After edit %.0f the menu says: %s', ...
		ith_edit, menuStruct.Regions.ParkingLot.selfHandleShowOnFig.Text);
end
% The same for the entry one level deeper: open its menu, then edit it
callback = menuStruct.Regions.Paved.selfHandleShowOnFig.MenuSelectedFcn;
callback(menuStruct.Regions.Paved.selfHandleShowOnFig,[]);
callback = menuStruct.Regions.Paved.Road.selfHandleEdit.MenuSelectedFcn;
callback(menuStruct.Regions.Paved.Road.selfHandleEdit,[]);
fcn_INTERNAL_pressMenu(figHandle,'Save Data');
close(figHandle);

% After loading, the opened menu is open, and the closed one closed
figHandle = fcn_INTERNAL_makeMenuFigure(figNum, menuLines, standInFolder);
fcn_INTERNAL_pressMenu(figHandle,'Load Data');
menuStruct = get(figHandle,'UserData');
assert(strcmp(menuStruct.Regions.selfHandleShowOnFig.Text,'Hide Category'));
assert(strcmp(menuStruct.Regions.ParkingLot.selfHandle.Visible,'on'));
assert(strcmp(menuStruct.Regions.ParkingLot.selfHandleShowOnFig.Text,'Hide on Figure'));
assert(strcmp(menuStruct.Regions.ParkingLot.selfDataHandleToDataPlot.Visible,'on'));
assert(strcmp(menuStruct.Regions.Paved.selfHandleShowOnFig.Text,'Hide Category'));
assert(strcmp(menuStruct.Regions.Paved.Road.selfHandle.Visible,'on'));
assert(strcmp(menuStruct.Regions.Paved.Road.selfDataHandleToDataPlot.Visible,'on'));
assert(strcmp(menuStruct.Stripes.selfHandleShowOnFig.Text,'Show Category'));
assert(strcmp(menuStruct.Stripes.White.selfHandle.Visible,'off'));

% Hiding the top menu hides every trace in it, at every level, and closes
% its menus
callback = menuStruct.Regions.selfHandleShowOnFig.MenuSelectedFcn;
callback(menuStruct.Regions.selfHandleShowOnFig,[]);
menuStruct = get(figHandle,'UserData');
assert(strcmp(menuStruct.Regions.Paved.Road.selfDataHandleToDataPlot.Visible,'off'));
assert(strcmp(menuStruct.Regions.Paved.selfHandleShowOnFig.Text,'Show Category'));
assert(strcmp(menuStruct.Regions.selfHandleShowOnFig.Text,'Show Category'));
assert(strcmp(menuStruct.Regions.ParkingLot.selfHandle.Visible,'off'));
assert(strcmp(menuStruct.Regions.ParkingLot.selfHandleShowOnFig.Text,'Show on Figure'));
assert(strcmp(menuStruct.Regions.ParkingLot.selfDataHandleToDataPlot.Visible,'off'));

close(figHandle);
clear cleanupStandIns

%% TEST case: the map library is only given real points, never NaN
% The released fcn_plotRoad_plotLL was not made for an empty trace, [nan nan].
% One computer had a copy changed by hand that accepts it, which hid that the
% menus needed it.
figNum = 20008;
titleString = sprintf('TEST case: the map library is only given real points, never NaN');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

[standInFolder, cleanupStandIns] = fcn_INTERNAL_makeStandIns;
fcn_INTERNAL_writeStandIn(standInFolder,'fcn_plotRoad_plotLL','function h = fcn_plotRoad_plotLL(LLdata,~,figNum)', ...
	['assert(~any(isnan(LLdata(:))),''fcn_plotRoad_plotLL was given NaN''); ' ...
	'figHandle = figure(figNum); mapAxes = findobj(figHandle,''Type'',''geoaxes''); ' ...
	'if isempty(mapAxes), mapAxes = geoaxes(figHandle); end; hold(mapAxes,''on''); ' ...
	'if isempty(LLdata), LLdata = [40.86 -77.83]; end; h = geoplot(mapAxes,LLdata(:,1),LLdata(:,2));']);
rehash path
menuLines = [
	"Regions_Paved_Road, [1 0 0], 5, notRequired, patch"
	"Waypoints, [0 0 1], 5, notRequired, path"
	];
setappdata(groot,'HandTraceTestClickedPoints',[40.7930 -77.8640; 40.7931 -77.8641]);

figHandle = fcn_INTERNAL_makeMenuFigure(figNum, menuLines, standInFolder);
mapAxes = findobj(figHandle,'Type','geoaxes');
set(mapAxes,'MapCenter',[40.7937 -77.8642],'ZoomLevel',18);
fcn_INTERNAL_pressMenu(figHandle,'Edit');
fcn_INTERNAL_pressMenu(figHandle,'Save Data');
fcn_INTERNAL_pressMenu(figHandle,'Load Data');
assert(isscalar(findobj(figHandle,'Type','geoaxes')));
assert(all(abs(mapAxes.MapCenter-[40.7937 -77.8642])<0.001));
close(figHandle);

% A figure without a map still gets one
menuFile = fullfile(standInFolder,'menu_def.txt');
figHandle = figure(figNum); clf(figHandle);
fcn_HandTrace_createMenusFromFile(menuFile, figHandle);
assert(isscalar(findobj(figHandle,'Type','geoaxes')));
close(figHandle);
clear cleanupStandIns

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
function fcn_INTERNAL_pressMenu(figHandle, menuText, currentFigure)
% Does what clicking the first menu item with this text does. currentFigure
% (optional) is the figure that is current at that moment.
if nargin<3
	currentFigure = figHandle;
end
set(groot,'CurrentFigure',currentFigure);
menuHandle = findall(figHandle,'Type','uimenu','Text',menuText);
assert(~isempty(menuHandle),'No menu item named: %s',menuText);
menuHandle = menuHandle(1);
callback = menuHandle.MenuSelectedFcn;
callback(menuHandle,[]);
end % Ends fcn_INTERNAL_pressMenu
