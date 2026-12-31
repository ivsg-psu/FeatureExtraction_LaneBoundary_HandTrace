%% script_demo_HandTrace_traceWithMenus
% Demo: how to trace a parking lot with the menus that
% fcn_HandTrace_createMenusFromFile adds to a map. The clicks are prepared
% in advance, so the demo plays by itself. To do it for real, run
% fcn_HandTrace_openTracingMap afterward.
%
% How to run: first run script_demo_HandTrace from the repo root (it puts
% this repo's folders on the path), then type, from the repo root:
%       addpath('Drafts'); script_demo_HandTrace_traceWithMenus
% It is a draft, not in DemoScripts nor in the demo menu: the tracing tool
% it teaches is still changing.
% To open it at a chosen panel (as an explanation file may ask), set
% demoStartPanel first:
%       demoStartPanel = 3; script_demo_HandTrace_traceWithMenus
%
% The map pictures come from the internet. Without it, the clicks are
% still drawn, on an empty map.
%
% It shows its work as panels in one figure, played by
% fcn_HandTrace_demoPanels: the text at the top narrates each panel, and
% the buttons along the bottom go back and forward, pause, and change
% speed. It prints nothing to the Command Window. It ends when the reader
% presses Close (or q, or Escape) or closes the figure.
%
% This script was written on 2026_12_27 by S. Brennan (drafted with Claude)
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: demo script v2.2 (2026-12-28)

% REVISION HISTORY:
%
% 2026_12_27 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - First write of the script
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Every number and map axis has its unit (template v1.11, rule 14)
% - Taken off the demo menu, and moved from DemoScripts to Drafts, until
%   % tracing is easier

% TO-DO:
%
% 2026_12_27 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


%% Settings for this demo
secondsPerStep = 2; % how long each step shows while playing
entryName = 'Regions_Paved_ParkingLot'; % the menu entry to trace, from Data/MenuCategories.txt

%% Check that this repo is set up
% Demo scripts use the repo's functions, so the path must be set first.
if ~exist('fcn_HandTrace_createMenusFromFile','file') || ~exist('fcn_HandTrace_demoPanels','file')
	error('Run script_demo_HandTrace first, from the repo root: it puts this repo''s folders on the path.');
end

%% The goal, and the panel to start at
% The menu sets demoMenuChoice just before it runs this script, so the
% figure carries the option's number. A reader (or an explanation file)
% may set demoStartPanel to open the demo at that panel.
if exist('demoMenuChoice','var')
	demoLabel = sprintf('Demo %s', demoMenuChoice);
	clear demoMenuChoice
else
	demoLabel = 'Demo';
end
goalText = sprintf('%s: how to trace a parking lot with the menus', demoLabel);
if exist('demoStartPanel','var')
	startPanel = demoStartPanel;
	clear demoStartPanel
else
	startPanel = 1;
end

%% The work: the menu entry, and the points that will be "clicked"
dataFolder = fullfile(fileparts(which('fcn_HandTrace_createMenusFromFile')),'..','Data');

% The entry's own line in the list of road features
menuLines = strtrim(readlines(fullfile(dataFolder,'MenuCategories.txt')));
entryLine = char(menuLines(startsWith(menuLines,[entryName ','])));
menuLevels = strsplit(entryName,'_');

% The clicks: the four corners of a box around the parking spaces that were
% traced earlier
loadedData = load(fullfile(dataFolder,'Reber','parkingSpaces_ReberParkingLot.mat'));
spacesLL = loadedData.parkingSpaces; % N x 2: latitude, longitude, in degrees
southWest = min(spacesLL,[],1);
northEast = max(spacesLL,[],1);
clickedLL = [southWest; northEast(1) southWest(2); northEast; southWest(1) northEast(2)];
numClicks = size(clickedLL,1);

% What the drawing function needs, in one structure
sceneData.EntryLine = entryLine;
sceneData.MenuLevels = menuLevels;
sceneData.ClickedLL = clickedLL;

%% The panels: one per step of the story
drawStage = @(stage) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex);
panels = [ ...
	fcn_INTERNAL_makePanel({'Panel 1 (goal): trace the outline of a parking lot, and keep it in a file'}, ...
	1, secondsPerStep, drawStage(1)); ...
	fcn_INTERNAL_makePanel({'Panel 2 (setup): one line of Data/MenuCategories.txt makes one menu entry'}, ...
	1, secondsPerStep, drawStage(2)); ...
	fcn_INTERNAL_makePanel({'Panel 3: show the entry, one menu level at a time, then choose Edit'}, ...
	numel(menuLevels), secondsPerStep, drawStage(3)); ...
	fcn_INTERNAL_makePanel({'Panel 4: click the points on the map'}, ...
	numClicks, secondsPerStep, drawStage(4)); ...
	fcn_INTERNAL_makePanel({'Panel 5: press Enter; the entry''s type is patch, so the outline is closed and filled'}, ...
	1, secondsPerStep, drawStage(5)); ...
	fcn_INTERNAL_makePanel({'Panel 6 (summary): the menu Data, Save Data keeps every trace in one file; Load Data brings them back.'; ...
	'Notice: a trace is a list of points. To try it on a live map, type: fcn_HandTrace_openTracingMap'; ...
	['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
	1, secondsPerStep, drawStage(6))];

%% Play the panels
fcn_HandTrace_demoPanels(panels, Goal=goalText, FigureTag='script_demo_HandTrace_traceWithMenus', StartPanel=startPanel);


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

%% fcn_INTERNAL_makePanel
function panel = fcn_INTERNAL_makePanel(lines, numSteps, secondsPerStep, drawFunction)
% One panel, with the fields fcn_HandTrace_demoPanels reads
panel.Lines = lines;
panel.Nsteps = numSteps;
panel.Seconds = secondsPerStep;
panel.DrawFcn = drawFunction;
end % Ends fcn_INTERNAL_makePanel

%% fcn_INTERNAL_drawScene
function stepLines = fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex)
% Draws the scene of one stage: 1 the goal, 2 the line of the list, 3 the
% menus up to level stepIndex, 4 the clicks up to stepIndex, 5 the finished
% patch, 6 the patch beside its points.
stepLines = {};
clickedLL = sceneData.ClickedLL;
numClicks = size(clickedLL,1);
mainBox = get(demoAxes,'InnerPosition');
switch stage
	case 1
		fcn_INTERNAL_blankPage(demoAxes);
		text(demoAxes,0.5,0.5,{'Choose what to trace from the menus,','click its points on a satellite map,','and save.'}, ...
			'HorizontalAlignment','center','FontSize',14);

	case 2
		fcn_INTERNAL_blankPage(demoAxes);
		lineParts = strtrim(strsplit(sceneData.EntryLine,','));
		partNames = {'name: underscores make the menus','color','line width, in points','shown from the start?','drawing type'};
		text(demoAxes,0.5,0.9,sceneData.EntryLine,'HorizontalAlignment','center','FontName','FixedWidth','FontSize',11,'Interpreter','none');
		for ith_part = 1:numel(lineParts)
			partHeight = 0.78 - 0.14*ith_part;
			text(demoAxes,0.47,partHeight,lineParts{ith_part},'HorizontalAlignment','right','FontWeight','bold','Interpreter','none');
			text(demoAxes,0.53,partHeight,partNames{ith_part},'Color',[0 0 0.7]);
		end

	case 3
		% The menus as boxes, each opening from the one before
		fcn_INTERNAL_blankPage(demoAxes);
		numLevels = numel(sceneData.MenuLevels);
		for ith_level = 1:stepIndex
			boxLeft = 0.05 + 0.3*(ith_level-1);
			boxTop = 0.9 - 0.25*(ith_level-1);
			if ith_level < numLevels
				chosenItem = 'Show Category';
			else
				chosenItem = 'Edit';
			end
			rectangle(demoAxes,'Position',[boxLeft boxTop-0.1 0.28 0.1],'FaceColor',[0.9 0.9 0.9]);
			text(demoAxes,boxLeft+0.02,boxTop-0.05,sceneData.MenuLevels{ith_level},'FontWeight','bold','Interpreter','none');
			rectangle(demoAxes,'Position',[boxLeft boxTop-0.2 0.28 0.1],'FaceColor',[0.75 0.85 1]);
			text(demoAxes,boxLeft+0.02,boxTop-0.15,chosenItem);
		end
		stepLines = {sprintf('Choose: %s, %s', strjoin(sceneData.MenuLevels(1:stepIndex),', '), chosenItem)};

	case {4, 5}
		set(demoAxes,'Visible','off');
		mapAxes = fcn_INTERNAL_getMap(demoAxes, 'demoPanels_panelTile', mainBox, clickedLL);
		if 4 == stage
			geoplot(mapAxes, clickedLL(1:stepIndex,1), clickedLL(1:stepIndex,2), 'r.-', 'MarkerSize', 25, 'LineWidth', 2);
			stepLines = {sprintf('Click %.0f of %.0f: latitude %.6f deg, longitude %.6f deg', stepIndex, numClicks, clickedLL(stepIndex,:))};
		else
			fcn_INTERNAL_drawPatch(mapAxes, clickedLL);
		end

	case 6
		% The patch on the left, its points on the right
		set(demoAxes,'Visible','off');
		mapAxes = fcn_INTERNAL_getMap(demoAxes, 'demoPanels_tile', [mainBox(1) mainBox(2) 0.5*mainBox(3) mainBox(4)], clickedLL);
		fcn_INTERNAL_drawPatch(mapAxes, clickedLL);
		listAxes = axes(ancestor(demoAxes,'figure'),'Units','normalized', ...
			'InnerPosition',[mainBox(1)+0.54*mainBox(3) mainBox(2) 0.46*mainBox(3) mainBox(4)],'Tag','demoPanels_tile');
		hold(listAxes,'on');
		fcn_INTERNAL_blankPage(listAxes);
		text(listAxes,0.05,0.9,'Latitude [deg], Longitude [deg]','FontWeight','bold');
		for ith_click = 1:numClicks
			text(listAxes,0.05,0.9-0.1*ith_click,sprintf('%.0f:  %.6f  %.6f',ith_click,clickedLL(ith_click,:)),'FontName','FixedWidth');
		end
end
end % Ends fcn_INTERNAL_drawScene

%% fcn_INTERNAL_blankPage
function fcn_INTERNAL_blankPage(thisAxes)
% An empty page, from 0 to 1 both ways, without ticks
set(thisAxes,'XTick',[],'YTick',[],'Box','on');
xlim(thisAxes,[0 1]);
ylim(thisAxes,[0 1]);
end % Ends fcn_INTERNAL_blankPage

%% fcn_INTERNAL_getMap
function mapAxes = fcn_INTERNAL_getMap(demoAxes, mapTag, mapBox, pointsLL)
% A satellite map around the given points, with some room at the sides. A
% panel tile is made once and used again by every step of its panel,
% emptied.
demoFigure = ancestor(demoAxes,'figure');
mapAxes = [];
if strcmp(mapTag,'demoPanels_panelTile')
	mapAxes = findall(demoFigure,'Type','geoaxes','Tag',mapTag);
end
if isempty(mapAxes)
	% Room at the left for the latitudes and their label
	mapBox = mapBox + [0.08 0 -0.08 0];
	mapAxes = geoaxes(demoFigure,'Units','normalized','InnerPosition',mapBox,'Basemap','none','Tag',mapTag);
	hold(mapAxes,'on'); % without hold, geoplot resets the axes and its Tag
	geobasemap(mapAxes,'satellite');
	mapAxes.LatitudeLabel.String = 'Latitude [deg]';
	mapAxes.LongitudeLabel.String = 'Longitude [deg]';
	mapAxes.TickLabelFormat = '-dd'; % decimal degrees, as in the list of points
	roomAround = 0.2*(max(pointsLL,[],1) - min(pointsLL,[],1));
	lowLimits = min(pointsLL,[],1) - roomAround;
	highLimits = max(pointsLL,[],1) + roomAround;
	geolimits(mapAxes, [lowLimits(1) highLimits(1)], [lowLimits(2) highLimits(2)]);
else
	delete(get(mapAxes,'Children'));
end
end % Ends fcn_INTERNAL_getMap

%% fcn_INTERNAL_drawPatch
function fcn_INTERNAL_drawPatch(mapAxes, pointsLL)
% The finished trace: a filled area with its corners
geoplot(mapAxes, geopolyshape(pointsLL(:,1), pointsLL(:,2)), 'FaceColor', 0.5*[1 1 1], 'FaceAlpha', 0.5);
geoplot(mapAxes, pointsLL([1:end 1],1), pointsLL([1:end 1],2), '.-', 'Color', 0.3*[1 1 1], 'MarkerSize', 25, 'LineWidth', 2);
end % Ends fcn_INTERNAL_drawPatch
