%% script_demo_HandTrace_laneMarkings
% Demo: the kinds of lane marking that can be traced, one picture at a
% time, with what each one tells a driver.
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

% TO-DO:
%
% 2026_12_27 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


%% Settings for this demo
secondsPerStep = 2; % how long each step shows while playing

% The markings: picture (in Images), name, and what it means. The first
% five are yellow, the others white. The words are those of README.md,
% "Lane Marks".
markingTable = {
	'solidSingleYellowLaneMarkings',       'Solid single yellow',        'separates opposing traffic; no passing';
	'solidDoubleYellowLaneMarkings',       'Solid double yellow',        'separates opposing traffic; no passing in either direction';
	'dashedSingleYellowLaneMarkings',      'Dashed single yellow',       'separates opposing traffic; passing allowed when safe';
	'dashedDoubleYellowLaneMarkings',      'Dashed double yellow',       'separates opposing traffic; passing allowed both ways when safe';
	'solidDashedDoubleYellowLaneMarkings', 'Solid and dashed yellow',    'passing allowed only from the dashed side';
	'solidSingleWhiteLaneMarkings',        'Solid single white',         'separates lanes, or marks the road edge; lane changes discouraged';
	'solidDoubleWhiteLaneMarkings',        'Solid double white',         'separates lanes; no lane changes';
	'dashedSingleWhiteLaneMarkings',       'Dashed single white',        'separates lanes; lane changes allowed when safe';
	'shortDashedWhiteLaneMarkings',        'Short dashed white',         'marks merging or transition areas';
	'dottedDashedWhiteLaneMarkings',       'Dotted white',               'marks merge, exit or continuation zones';
	'dashedDoubleWhiteLaneMarkings',       'Dashed double white',        'separates lanes; lane changes allowed both ways when safe';
	'solidDashedDoubleWhiteLaneMarkings',  'Solid and dashed white',     'lane changes allowed only from the dashed side';
	'stopLineWhiteLaneMarkings',           'Stop line',                  'where to stop at an intersection or signal';
	'crosswalkWhiteLaneMarkings',          'Crosswalk',                  'a pedestrian crossing: vehicles must yield or stop'};
numYellow = 5;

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
goalText = sprintf('%s: the kinds of lane marking that can be traced', demoLabel);
if exist('demoStartPanel','var')
	startPanel = demoStartPanel;
	clear demoStartPanel
else
	startPanel = 1;
end

%% The work: every picture the panels show, read first
imagesFolder = fullfile(fileparts(which('fcn_HandTrace_createMenusFromFile')),'..','Images');
numMarkings = size(markingTable,1);
markingPictures = cell(numMarkings,1);
for ith_marking = 1:numMarkings
	markingPictures{ith_marking} = fcn_INTERNAL_readPicture(fullfile(imagesFolder,[markingTable{ith_marking,1} '.png']));
end

% What the drawing function needs, in one structure
sceneData.Names = markingTable(:,2);
sceneData.Meanings = markingTable(:,3);
sceneData.Pictures = markingPictures;
sceneData.NumYellow = numYellow;

%% The panels: one per step of the story
drawStage = @(stage) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex);
panels = [ ...
	fcn_INTERNAL_makePanel({'Panel 1 (goal): know the lane markings, so each is traced under its own name'}, ...
	1, secondsPerStep, drawStage(1)); ...
	fcn_INTERNAL_makePanel({'Panel 2 (setup): the color says who is on the other side of the line'}, ...
	1, secondsPerStep, drawStage(2)); ...
	fcn_INTERNAL_makePanel({'Panel 3: yellow markings'}, ...
	numYellow, secondsPerStep, drawStage(3)); ...
	fcn_INTERNAL_makePanel({'Panel 4: white markings'}, ...
	numMarkings-numYellow, secondsPerStep, drawStage(4)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 5 (summary): the %.0f markings: %.0f yellow, %.0f white.', numMarkings, numYellow, numMarkings-numYellow); ...
	'Notice: in both colors, a dashed line may be crossed when it is safe.'; ...
	['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
	1, secondsPerStep, drawStage(5))];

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

%% fcn_INTERNAL_readPicture
function picture = fcn_INTERNAL_readPicture(pictureFile)
% Reads a picture as red, green and blue, whatever way the file stores its
% colors, and makes a large one smaller (at most about 600 pixels wide)
[picture, colorMap] = imread(pictureFile);
if ~isempty(colorMap)
	picture = ind2rgb(picture, colorMap);
elseif 1 == size(picture,3)
	picture = repmat(picture,[1 1 3]);
end
pixelStep = max(1,round(size(picture,2)/600));
picture = picture(1:pixelStep:end, 1:pixelStep:end, 1:3);
end % Ends fcn_INTERNAL_readPicture

%% fcn_INTERNAL_drawScene
function stepLines = fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex)
% Draws the scene of one stage (1 the goal, 2 the setup, 3 one yellow
% marking, 4 one white marking, 5 all of them) into cleared axes. At
% stages 3 and 4, stepIndex says which marking.
stepLines = {};
switch stage
	case {1, 2}
		set(demoAxes,'XTick',[],'YTick',[],'Box','on');
		xlim(demoAxes,[0 1]);
		ylim(demoAxes,[0 1]);
		if 2 == stage
			% A road seen from above, with the two colors
			patch(demoAxes,[0.2 0.8 0.8 0.2],[0 0 1 1],0.45*[1 1 1],'EdgeColor','none','HandleVisibility','off');
			plot(demoAxes,[0.5 0.5],[0 1],'-','Color',[1 0.85 0],'LineWidth',5,'DisplayName','Yellow: traffic comes the other way');
			% The white marks are painted one by one, as on a road
			for thisX = [0.35 0.65]
				for markStart = 0.03:0.14:0.9
					patch(demoAxes,thisX+0.004*[-1 1 1 -1],markStart+0.08*[0 0 1 1],[1 1 1],'EdgeColor','none','HandleVisibility','off');
				end
			end
			plot(demoAxes,NaN,NaN,'-','Color',0.7*[1 1 1],'LineWidth',5,'DisplayName','White: traffic goes the same way');
			for thisX = [0.575 0.725]
				text(demoAxes,thisX,0.5,'\uparrow','Color','w','FontSize',28,'HorizontalAlignment','center');
			end
			for thisX = [0.275 0.425]
				text(demoAxes,thisX,0.5,'\downarrow','Color','w','FontSize',28,'HorizontalAlignment','center');
			end
			legend(demoAxes);
		else
			text(demoAxes,0.5,0.5,{'Each marking has its own meaning,','so each is traced as its own kind of line.'}, ...
				'HorizontalAlignment','center','FontSize',14);
		end

	case {3, 4}
		markingIndex = stepIndex;
		if 4 == stage
			markingIndex = sceneData.NumYellow + stepIndex;
		end
		fcn_INTERNAL_showPicture(demoAxes, sceneData.Pictures{markingIndex});
		title(demoAxes, sceneData.Names{markingIndex});
		stepLines = {sprintf('%s: %s', sceneData.Names{markingIndex}, sceneData.Meanings{markingIndex})};

	case 5
		% All the pictures, side by side
		set(demoAxes,'Visible','off');
		demoFigure = ancestor(demoAxes,'figure');
		mainBox = get(demoAxes,'InnerPosition');
		numPictures = numel(sceneData.Pictures);
		numColumns = 4;
		numRows = ceil(numPictures/numColumns);
		for ith_picture = 1:numPictures
			thisRow = ceil(ith_picture/numColumns);
			thisColumn = ith_picture - (thisRow-1)*numColumns;
			tileBox = [mainBox(1)+(thisColumn-1)*mainBox(3)/numColumns, mainBox(2)+(numRows-thisRow)*mainBox(4)/numRows, ...
				0.94*mainBox(3)/numColumns, 0.80*mainBox(4)/numRows];
			tileAxes = axes(demoFigure,'Units','normalized','InnerPosition',tileBox,'Tag','demoPanels_tile');
			hold(tileAxes,'on');
			fcn_INTERNAL_showPicture(tileAxes, sceneData.Pictures{ith_picture});
			title(tileAxes, sceneData.Names{ith_picture},'FontSize',8);
		end
end
end % Ends fcn_INTERNAL_drawScene

%% fcn_INTERNAL_showPicture
function fcn_INTERNAL_showPicture(thisAxes, picture)
% Shows a picture in its true shape, without ticks
image(thisAxes, picture);
set(thisAxes,'YDir','reverse','DataAspectRatio',[1 1 1],'XTick',[],'YTick',[],'Box','on');
xlim(thisAxes,[0.5 size(picture,2)+0.5]);
ylim(thisAxes,[0.5 size(picture,1)+0.5]);
end % Ends fcn_INTERNAL_showPicture
