%% script_demo_HandTrace_laneMarkings
% Demo: the pavement markings of United States roads, one at a time, each
% drawn to the sizes of the federal standard, seen from above and from the
% road, with what it tells a driver.
%
% How to run: first run script_demo_HandTrace from the repo root (it puts
% this repo's folders on the path), then either choose this demo from its
% menu, or type:
%       script_demo_HandTrace_laneMarkings
% To open it at a chosen panel (as an explanation file may ask), set
% demoStartPanel first:
%       demoStartPanel = 3; script_demo_HandTrace_laneMarkings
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
% - First write of the script, from the pictures that script_demo_HandTrace
%   % showed in 14 separate figures
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Panel 2 paints the white marks one by one, with no dashed line (template
%   % v1.11, rule 13)
% - Every marking is now drawn to scale from the federal standard
%   % (fcn_HandTrace_standardMarkings), not shown as a picture, and always
%   % both from above and from the road. Markings that the standard does not
%   % have are gone; the missing ones are added.

% TO-DO:
%
% 2026_12_27 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


%% Settings for this demo
secondsPerStep = 2;    % how long a plain step shows while playing
secondsPerMarking = 5; % how long each marking shows: there is more to read

%% Check that this repo is set up
% Demo scripts use the repo's functions, so the path must be set first.
if ~exist('fcn_HandTrace_standardMarkings','file') || ~exist('fcn_HandTrace_demoPanels','file')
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
goalText = sprintf('%s: pavement markings of US roads', demoLabel);
if exist('demoStartPanel','var')
	startPanel = demoStartPanel;
	clear demoStartPanel
else
	startPanel = 1;
end

%% The work: the list of markings, with their sizes and shapes
allMarkings = fcn_HandTrace_standardMarkings;
sceneData.Yellow = allMarkings(strcmp({allMarkings.Group},'yellow'));
sceneData.White  = allMarkings(strcmp({allMarkings.Group},'white'));
sceneData.Across = allMarkings(strcmp({allMarkings.Group},'across'));
numYellow = numel(sceneData.Yellow);
numWhite = numel(sceneData.White);
numAcross = numel(sceneData.Across);

%% The panels: one per step of the story
drawStage = @(stage) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex);
panels = [ ...
	fcn_INTERNAL_makePanel({'Panel 1 (goal): know the markings and their sizes, so each is traced under its own name'}, ...
	1, secondsPerStep, drawStage(1)); ...
	fcn_INTERNAL_makePanel({'Panel 2 (setup): the color says who is on the other side of the line'; ...
	'Yellow: traffic comes the other way. White: traffic goes the same way.'}, ...
	1, secondsPerMarking, drawStage(2)); ...
	fcn_INTERNAL_makePanel({'Panel 3: yellow lines'}, ...
	numYellow, secondsPerMarking, drawStage(3)); ...
	fcn_INTERNAL_makePanel({'Panel 4: white lines'}, ...
	numWhite, secondsPerMarking, drawStage(4)); ...
	fcn_INTERNAL_makePanel({'Panel 5: markings across the road, and one symbol'}, ...
	numAcross, secondsPerMarking, drawStage(5)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 6 (summary): %.0f markings: %.0f yellow lines, %.0f white lines, %.0f across the road.', numel(allMarkings), numYellow, numWhite, numAcross); ...
	'Notice: a broken line may be crossed with care; a solid one discourages or prohibits it.'; ...
	'Not shown: arrows, words, bicycle and railroad markings, and more (see the explanation file).'; ...
	['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
	3, secondsPerMarking, drawStage(6))];

%% Play the panels
fcn_HandTrace_demoPanels(panels, Goal=goalText, FigureTag='script_demo_HandTrace_laneMarkings', StartPanel=startPanel);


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
% Draws the scene of one stage (1 the goal, 2 the two colors, 3 a yellow
% line, 4 a white line, 5 a marking across the road, 6 one group of them
% side by side). At stages 3 to 6, stepIndex says which one.
stepLines = {};
switch stage
	case 1
		set(demoAxes,'XTick',[],'YTick',[],'Box','on');
		xlim(demoAxes,[0 1]);
		ylim(demoAxes,[0 1]);
		text(demoAxes,0.5,0.5,{'Each marking has its own meaning and its own size.', ...
			'They are drawn here to scale, from the federal standard','(MUTCD, 11th Edition, 2023).'}, ...
			'HorizontalAlignment','center','FontSize',14);

	case 2
		fcn_INTERNAL_drawBothViews(demoAxes, fcn_INTERNAL_makeFourLaneRoad);

	case {3, 4, 5}
		groups = {sceneData.Yellow, sceneData.White, sceneData.Across};
		thisMarking = groups{stage-2}(stepIndex);
		fcn_INTERNAL_drawBothViews(demoAxes, thisMarking);
		stepLines = {sprintf('%s: %s.', thisMarking.Name, thisMarking.Meaning); ...
			sprintf('%s. [%s]', thisMarking.SizeText, thisMarking.Source)};

	case 6
		% One group, side by side, seen from the road
		groups = {sceneData.Yellow, sceneData.White, sceneData.Across};
		theseMarkings = groups{stepIndex};
		set(demoAxes,'Visible','off');
		mainBox = get(demoAxes,'InnerPosition');
		numTiles = numel(theseMarkings);
		numRows = 2;
		numColumns = ceil(numTiles/numRows);
		for ith_tile = 1:numTiles
			thisRow = ceil(ith_tile/numColumns);
			thisColumn = ith_tile - (thisRow-1)*numColumns;
			tileBox = [mainBox(1)+(thisColumn-1)*mainBox(3)/numColumns, mainBox(2)+(numRows-thisRow)*mainBox(4)/numRows, ...
				0.94*mainBox(3)/numColumns, 0.80*mainBox(4)/numRows];
			tileAxes = fcn_INTERNAL_makeTile(demoAxes, tileBox);
			fcn_INTERNAL_drawFromRoad(tileAxes, theseMarkings(ith_tile));
			title(tileAxes, theseMarkings(ith_tile).Name,'FontSize',8);
		end
end
end % Ends fcn_INTERNAL_drawScene

%% fcn_INTERNAL_makeFourLaneRoad
function road = fcn_INTERNAL_makeFourLaneRoad
% A road with two lanes each way, to show the two colors: the double yellow
% center line, and a broken white line on each side of it
road = fcn_HandTrace_standardMarkings(Names={'Double solid yellow'});
whiteLine = fcn_HandTrace_standardMarkings(Names={'Broken white'});
road.Road(:,1) = 26*sign(road.Road(:,1));
road.Lanes = [-18 -1; -6 -1; 6 1; 18 1];
road.Context = struct('XY',{},'Color',{});
for sideX = [-12 12]
	for ith_shape = 1:numel(whiteLine.Polygons)
		road.Context(end+1).XY = whiteLine.Polygons{ith_shape} + [sideX 0];
		road.Context(end).Color = whiteLine.Color;
	end
end
end % Ends fcn_INTERNAL_makeFourLaneRoad

%% fcn_INTERNAL_makeTile
function tileAxes = fcn_INTERNAL_makeTile(demoAxes, tileBox)
% New axes in the demo's figure, which demoPanels removes at the next step
tileAxes = axes(ancestor(demoAxes,'figure'),'Units','normalized','InnerPosition',tileBox,'Tag','demoPanels_tile');
hold(tileAxes,'on');
end % Ends fcn_INTERNAL_makeTile

%% fcn_INTERNAL_drawBothViews
function fcn_INTERNAL_drawBothViews(demoAxes, marking)
% One marking twice: from above at the left, from the road at the right
set(demoAxes,'Visible','off');
mainBox = get(demoAxes,'InnerPosition');
leftAxes = fcn_INTERNAL_makeTile(demoAxes, [mainBox(1) mainBox(2)-0.03 0.44*mainBox(3) 0.97*mainBox(4)]);
fcn_INTERNAL_drawFromAbove(leftAxes, marking);
title(leftAxes,'From above, to scale');
rightAxes = fcn_INTERNAL_makeTile(demoAxes, [mainBox(1)+0.50*mainBox(3) mainBox(2)-0.03 0.50*mainBox(3) 0.97*mainBox(4)]);
fcn_INTERNAL_drawFromRoad(rightAxes, marking);
title(rightAxes,'From the road, 10 ft up');
end % Ends fcn_INTERNAL_drawBothViews

%% fcn_INTERNAL_drawPaint
function fcn_INTERNAL_drawPaint(thisAxes, marking, viewFunction)
% The pavement, the road's other paint, then the marking itself, each
% through viewFunction, which turns feet on the road into plot positions
roadXY = viewFunction(marking.Road);
patch(thisAxes,roadXY(:,1),roadXY(:,2),0.35*[1 1 1],'EdgeColor','none','HandleVisibility','off');
for ith_shape = 1:numel(marking.Context)
	shapeXY = viewFunction(marking.Context(ith_shape).XY);
	patch(thisAxes,shapeXY(:,1),shapeXY(:,2),marking.Context(ith_shape).Color,'EdgeColor','none','HandleVisibility','off');
end
for ith_shape = 1:numel(marking.Polygons)
	shapeXY = viewFunction(marking.Polygons{ith_shape});
	patch(thisAxes,shapeXY(:,1),shapeXY(:,2),marking.Color,'EdgeColor','none','HandleVisibility','off');
end
end % Ends fcn_INTERNAL_drawPaint

%% fcn_INTERNAL_drawFromAbove
function fcn_INTERNAL_drawFromAbove(thisAxes, marking)
% The road as a map, in feet, with an arrow per lane and the lengths marked
fcn_INTERNAL_drawPaint(thisAxes, marking, @(xy) xy);
for ith_lane = 1:size(marking.Lanes,1)
	laneArrows = {'\downarrow','\uparrow\downarrow','\uparrow'};
	text(thisAxes,marking.Lanes(ith_lane,1),0.06*marking.ViewLength,laneArrows{marking.Lanes(ith_lane,2)+2}, ...
		'Color','w','FontSize',16,'HorizontalAlignment','center','Clipping','on');
end

% A pink pointer at the marking, since a road can have several lines
firstShape = marking.Polygons{1};
pointerY = (max(min(firstShape(:,2)),0) + min(max(firstShape(:,2)),marking.ViewLength))/2;
plot(thisAxes,min(firstShape(:,1))-1.3,pointerY,'>','MarkerSize',7,'MarkerFaceColor',[1 0.3 0.7],'MarkerEdgeColor','none','HandleVisibility','off');

% The lengths: of the first piece and the first gap, or of the whole marking
roadRight = max(marking.Road(marking.Road(:,2)<=marking.ViewLength,1));
if ~strcmp(marking.Group,'across') && ~isnan(marking.SegmentFeet)
	pieceStart = min(firstShape(:,2));
	pieceEnd = pieceStart + marking.SegmentFeet;
	lengthMarks = [pieceStart pieceEnd; pieceEnd pieceEnd+marking.GapFeet];
elseif strcmp(marking.Group,'across')
	allCorners = vertcat(marking.Polygons{:});
	lengthMarks = [min(allCorners(:,2)) max(allCorners(:,2))];
else
	lengthMarks = zeros(0,2);
end
for ith_mark = 1:size(lengthMarks,1)
	markX = roadRight + 2;
	plot(thisAxes,markX*[1 1],lengthMarks(ith_mark,:),'k-','LineWidth',1.5,'HandleVisibility','off');
	for endY = lengthMarks(ith_mark,:)
		plot(thisAxes,markX+[-1 1],endY*[1 1],'k-','LineWidth',1.5,'HandleVisibility','off');
	end
	text(thisAxes,markX+1.5,mean(lengthMarks(ith_mark,:)),sprintf('%.0f ft',diff(lengthMarks(ith_mark,:))),'FontSize',9);
end

set(thisAxes,'DataAspectRatio',[1 1 1],'Box','on','Color',[0.80 0.88 0.76]);
xlim(thisAxes,[min(marking.Road(:,1))-1, roadRight+11]);
ylim(thisAxes,[0 marking.ViewLength]);
set(thisAxes,'XTick',[],'YTick',0:10:marking.ViewLength);
ylabel(thisAxes,'Along the road [ft]');
end % Ends fcn_INTERNAL_drawFromAbove

%% fcn_INTERNAL_drawFromRoad
function fcn_INTERNAL_drawFromRoad(thisAxes, marking)
% The same road as a camera sees it, looking straight along the road. A
% point appears at (sideways, height) divided by its distance ahead.
cameraHeight = 10; % feet above the road
cameraX = 3;       % feet, a little right of the middle
cameraY = -2;      % feet, just before the part of the road that is drawn
throughCamera = @(xy) [(xy(:,1)-cameraX), -cameraHeight*ones(size(xy,1),1)]./(xy(:,2)-cameraY);
patch(thisAxes,[-3 3 3 -3],[0 0 -10 -10],[0.80 0.88 0.76],'EdgeColor','none','HandleVisibility','off');
fcn_INTERNAL_drawPaint(thisAxes, marking, throughCamera);
set(thisAxes,'DataAspectRatio',[1 1 1],'XTick',[],'YTick',[],'Box','on','Color',[0.78 0.88 0.96]);
xlim(thisAxes,[-0.75 0.60]);
ylim(thisAxes,[-0.85 0.10]);
end % Ends fcn_INTERNAL_drawFromRoad
