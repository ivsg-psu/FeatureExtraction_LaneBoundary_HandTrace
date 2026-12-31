%% script_demo_HandTrace_savedTraces
% Demo: the traces saved in this repo's Data folder, drawn on a satellite
% map, one kind of line at a time: first the test track, then the Reber
% parking lot.
%
% How to run: first run script_demo_HandTrace from the repo root (it puts
% this repo's folders on the path), then either choose this demo from its
% menu, or type:
%       script_demo_HandTrace_savedTraces
% To open it at a chosen panel (as an explanation file may ask), set
% demoStartPanel first:
%       demoStartPanel = 3; script_demo_HandTrace_savedTraces
%
% The map pictures come from the internet. Without it, the traces are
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
% - The maps' axis labels have their unit, "Latitude [deg]" (template v1.11,
%   % rule 14)
% - Says that both places are only started, not complete

% TO-DO:
%
% 2026_12_27 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


%% Settings for this demo
secondsPerStep = 2; % how long each step shows while playing

% The traces: folder and file in Data, variable, name shown, color
traceTable = {
	'LTITestTrack', 'pavementBoundaries_LTITestTrack.mat',                 'pavementBoundaries',                 'Edges of the pavement', [0 1 1];
	'LTITestTrack', 'laneMarkings_doubleYellow_position_LTITestTrack.mat', 'laneMarkings_doubleYellow_position', 'Double yellow line',    [1 1 0];
	'LTITestTrack', 'laneMarkings_singleYellowDashed_LTITestTrack_OLD.mat','laneMarkings_singleYellowDashed',    'Dashed yellow line',    [1 0.6 0];
	'LTITestTrack', 'laneMarkings_singleWhite_LTITestTrack_OLD.mat',       'laneMarkings_singleWhite',           'Single white line',     [1 1 1];
	'LTITestTrack', 'stopLines_LTITestTrack.mat',                          'stopLines',                          'Stop lines',            [1 0 0];
	'LTITestTrack', 'parkingSpots_LTITestTrack_OLD.mat',                   'parkingSpots',                       'Parking spots',         [0 1 0];
	'LTITestTrack', 'obstacles_LTITestTrack.mat',                          'obstacles',                          'Obstacles',             [1 0 1];
	'LTITestTrack', 'bridge_LTITestTrack.mat',                             'bridge',                             'Bridge',                [0.4 0.6 1];
	'Reber',        'laneBoundaries_ReberParkingLot.mat',                  'boundariesReber',                    'Lane boundaries',       [0 1 1];
	'Reber',        'centerline_ReberParkingLot.mat',                      'centerlineReber',                    'Centerline to drive',   [1 0.6 0];
	'Reber',        'parkingSpaces_ReberParkingLot.mat',                   'parkingSpaces',                      'Parking spaces',        [0 1 0]};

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
goalText = sprintf('%s: the traces started so far, on a map', demoLabel);
if exist('demoStartPanel','var')
	startPanel = demoStartPanel;
	clear demoStartPanel
else
	startPanel = 1;
end

%% The work: every trace the panels show, loaded first
dataFolder = fullfile(fileparts(which('fcn_HandTrace_createMenusFromFile')),'..','Data');
numTraces = size(traceTable,1);
traces = struct('Name',cell(numTraces,1),'Color',[],'LL',[],'NumPoints',[]);
for ith_trace = 1:numTraces
	loadedData = load(fullfile(dataFolder,traceTable{ith_trace,1},traceTable{ith_trace,2}));
	thisLL = loadedData.(traceTable{ith_trace,3}); % N x 2: latitude, longitude, in degrees
	traces(ith_trace).Name = traceTable{ith_trace,4};
	traces(ith_trace).Color = traceTable{ith_trace,5};
	traces(ith_trace).LL = thisLL;
	traces(ith_trace).NumPoints = sum(~isnan(thisLL(:,1)));
end
flagIsTrack = strcmp(traceTable(:,1),'LTITestTrack');

% What the drawing function needs, in one structure
sceneData.Track = traces(flagIsTrack);
sceneData.Reber = traces(~flagIsTrack);
numTrack = numel(sceneData.Track);
numReber = numel(sceneData.Reber);
numAllPoints = sum([traces.NumPoints]);

%% The panels: one per step of the story
drawStage = @(stage) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex);
panels = [ ...
	fcn_INTERNAL_makePanel({'Panel 1 (goal): see what has been traced by hand so far. Both places are a start, not complete.'}, ...
	1, secondsPerStep, drawStage(1)); ...
	fcn_INTERNAL_makePanel({'Panel 2 (setup): each file holds one kind of line, as points: latitude, longitude, in degrees'}, ...
	1, secondsPerStep, drawStage(2)); ...
	fcn_INTERNAL_makePanel({'Panel 3: the test track (started, not complete), one kind of line at a time'}, ...
	numTrack, secondsPerStep, drawStage(3)); ...
	fcn_INTERNAL_makePanel({'Panel 4: the Reber parking lot (started, not complete), one kind of line at a time'}, ...
	numReber, secondsPerStep, drawStage(4)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 5 (summary): %.0f traces, %.0f points, all clicked by hand. Much is still to be traced in both places.', numTraces, numAllPoints); ...
	'Notice: a row of NaN values lets one file hold many separate lines.'; ...
	['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
	1, secondsPerStep, drawStage(5))];

%% Play the panels
fcn_HandTrace_demoPanels(panels, Goal=goalText, FigureTag='script_demo_HandTrace_savedTraces', StartPanel=startPanel);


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
% Draws the scene of one stage: 1 the goal, 2 the list of traces, 3 the
% test track up to trace stepIndex, 4 the Reber lot up to trace stepIndex,
% 5 both maps, complete.
stepLines = {};
switch stage
	case 1
		set(demoAxes,'XTick',[],'YTick',[],'Box','on');
		xlim(demoAxes,[0 1]);
		ylim(demoAxes,[0 1]);
		text(demoAxes,0.5,0.5,{'Tracing has started in two places:','the Penn State test track and the Reber parking lot.','Neither is complete.'}, ...
			'HorizontalAlignment','center','FontSize',14);

	case 2
		% How many points each trace has
		allTraces = [sceneData.Track; sceneData.Reber];
		numTraces = numel(allTraces);
		barNames = [strcat({'Track: '},{sceneData.Track.Name}) strcat({'Reber: '},{sceneData.Reber.Name})];
		for ith_trace = 1:numTraces
			barh(demoAxes, ith_trace, allTraces(ith_trace).NumPoints, 'FaceColor', allTraces(ith_trace).Color);
			text(demoAxes, allTraces(ith_trace).NumPoints+15, ith_trace, ...
				sprintf('%.0f   %s', allTraces(ith_trace).NumPoints, barNames{ith_trace}));
		end
		set(demoAxes,'YTick',[],'YDir','reverse');
		ylim(demoAxes,[0.3 numTraces+0.7]);
		xlim(demoAxes,[0 1.5*max([allTraces.NumPoints])]); % room for the names
		xlabel(demoAxes,'Number of points clicked');
		grid(demoAxes,'on');

	case {3, 4}
		theseTraces = sceneData.Track;
		if 4 == stage
			theseTraces = sceneData.Reber;
		end
		set(demoAxes,'Visible','off');
		mainBox = get(demoAxes,'InnerPosition');
		mapAxes = fcn_INTERNAL_getMap(demoAxes, 'demoPanels_panelTile', mainBox, theseTraces);
		fcn_INTERNAL_drawTraces(mapAxes, theseTraces(1:stepIndex));
		% The legend goes under the map, centered; Location 'none' keeps
		% MATLAB from making the map smaller to fit it
		mapLegend = legend(mapAxes,'Location','none','NumColumns',4,'Color',0.6*[1 1 1],'Units','normalized');
		legendSize = mapLegend.Position(3:4);
		mapLegend.Position = [mainBox(1)+(mainBox(3)-legendSize(1))/2, mainBox(2)-legendSize(2)-0.075, legendSize];
		stepLines = {sprintf('Added: %s (%.0f points)', theseTraces(stepIndex).Name, theseTraces(stepIndex).NumPoints)};

	case 5
		set(demoAxes,'Visible','off');
		mainBox = get(demoAxes,'InnerPosition');
		halfBox = [mainBox(1) mainBox(2) 0.47*mainBox(3) 0.92*mainBox(4)];
		mapAxes = fcn_INTERNAL_getMap(demoAxes, 'demoPanels_tile', halfBox, sceneData.Track);
		fcn_INTERNAL_drawTraces(mapAxes, sceneData.Track);
		title(mapAxes,'Test track');
		halfBox(1) = mainBox(1) + 0.53*mainBox(3);
		mapAxes = fcn_INTERNAL_getMap(demoAxes, 'demoPanels_tile', halfBox, sceneData.Reber);
		fcn_INTERNAL_drawTraces(mapAxes, sceneData.Reber);
		title(mapAxes,'Reber parking lot');
end
end % Ends fcn_INTERNAL_drawScene

%% fcn_INTERNAL_getMap
function mapAxes = fcn_INTERNAL_getMap(demoAxes, mapTag, mapBox, traces)
% A satellite map that shows all the given traces. A panel tile is made
% once and used again by every step of its panel, emptied.
demoFigure = ancestor(demoAxes,'figure');
mapAxes = [];
if strcmp(mapTag,'demoPanels_panelTile')
	mapAxes = findall(demoFigure,'Type','geoaxes','Tag',mapTag);
end
if isempty(mapAxes)
	% Room at the left for the latitudes and their label
	mapBox = mapBox + [0.08 0 -0.08 0];
	mapAxes = geoaxes(demoFigure,'Units','normalized','PositionConstraint','innerposition','InnerPosition',mapBox,'Basemap','none','Tag',mapTag);
	hold(mapAxes,'on'); % without hold, geoplot resets the axes and its Tag
	geobasemap(mapAxes,'satellite');
	mapAxes.LatitudeLabel.String = 'Latitude [deg]';
	mapAxes.LongitudeLabel.String = 'Longitude [deg]';
	mapAxes.TickLabelFormat = '-dd'; % decimal degrees, as in the files
	allLL = vertcat(traces.LL);
	geolimits(mapAxes, [min(allLL(:,1)) max(allLL(:,1))], [min(allLL(:,2)) max(allLL(:,2))]);
else
	delete(findobj(mapAxes,'Type','line'));
end
end % Ends fcn_INTERNAL_getMap

%% fcn_INTERNAL_drawTraces
function fcn_INTERNAL_drawTraces(mapAxes, traces)
% Draws each trace in its color, with its name for the legend
for ith_trace = 1:numel(traces)
	geoplot(mapAxes, traces(ith_trace).LL(:,1), traces(ith_trace).LL(:,2), '-', 'LineWidth', 2, ...
		'Color', traces(ith_trace).Color, 'DisplayName', traces(ith_trace).Name);
end
end % Ends fcn_INTERNAL_drawTraces
