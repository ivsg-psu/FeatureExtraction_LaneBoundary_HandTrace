%% script_demo_HandTrace_traceLines
% Traces one set of lines on a live map, and saves it in a file of its own.
% It is a working tool that waits for clicks, not a demo that plays by
% itself, so it is not in the demo menu.
%
% How to run: first run script_demo_HandTrace from the repo root (it puts
% this repo's folders on the path), set traceNumber below, then type:
%       script_demo_HandTrace_traceLines
%
% It starts from the points traced earlier, if there are any. The result is
% saved in a NEW file with the date and time in its name, next to the
% earlier one, so an earlier trace is never overwritten. To keep the new
% trace, rename its file by hand.
%
% This script was written on 2026_12_27 by S. Brennan (drafted with Claude)
% Questions or comments? sbrennan@psu.edu

% REVISION HISTORY:
%
% 2026_12_27 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - First write of the script, from demo case 2 of script_demo_HandTrace

% TO-DO:
%
% 2026_12_27 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


%% Settings
% Pick what to trace: the row number in the table below.
traceNumber = 1;

% Columns: file in the Data folder, variable name, map center, zoom level. An
% empty center means the plotting library's default, the test track. The
% last two files do not exist yet: they start empty.
centerReber = [40.793695059681355 -77.864213807810174];
traceTable = {
	fullfile('Reber','parkingSpaces_ReberParkingLot.mat'),    'parkingSpaces',   centerReber, 20
	fullfile('Reber','laneBoundaries_ReberParkingLot.mat'),   'boundariesReber', centerReber, 20
	fullfile('Reber','centerline_ReberParkingLot.mat'),       'centerlineReber', centerReber, 20
	fullfile('LTITestTrack','pavementBoundaries_LTITestTrack.mat'),                  'pavementBoundaries',                [], []
	fullfile('LTITestTrack','laneMarkings_doubleYellow_position_LTITestTrack.mat'),  'laneMarkings_doubleYellow_position',[], []
	fullfile('LTITestTrack','laneMarkings_doubleYellow_marking_LTITestTrack.mat'),   'laneMarkings_doubleYellow_marking', [], []
	fullfile('LTITestTrack','laneMarkings_singleYellowDashed_LTITestTrack_OLD.mat'), 'laneMarkings_singleYellowDashed',   [], []
	fullfile('LTITestTrack','laneMarkings_singleWhite_LTITestTrack_OLD.mat'),        'laneMarkings_singleWhite',          [], []
	fullfile('LTITestTrack','parkingSpots_LTITestTrack_OLD.mat'),                    'parkingSpots',                      [], []
	fullfile('LTITestTrack','stopLines_LTITestTrack.mat'),                           'stopLines',                         [], []
	fullfile('LTITestTrack','obstacles_LTITestTrack.mat'),                           'obstacles',                         [], []
	fullfile('LTITestTrack','bridge_LTITestTrack.mat'),                              'bridge',                            [], []
	'laneBoundaries_Interstate99Toftrees.mat',  'laneBoundaries', [40.820145752792733 -77.894216100492017], 19.25
	'laneBoundaries_PSU2Pittsburgh.mat',        'laneBoundaries', [40.8182 -77.9344],                       17
	};

%% Check that this repo is set up
if ~exist('fcn_GetUserInputPath_getUserInputPath','file') || ~exist('fcn_plotRoad_plotLL','file')
	error('Run script_demo_HandTrace first, from the repo root: it puts this repo''s folders on the path.');
end

%% Load the points traced earlier
dataFolder        = fullfile(fileparts(which('fcn_HandTrace_createMenusFromFile')),'..','Data');
traceFile         = fullfile(dataFolder,traceTable{traceNumber,1});
traceVariableName = traceTable{traceNumber,2};
mapCenter         = traceTable{traceNumber,3};
zoomLevel         = traceTable{traceNumber,4};

priorPoints = [];
if exist(traceFile,'file')
	priorData = load(traceFile);
	if isfield(priorData,traceVariableName)
		priorPoints = priorData.(traceVariableName);
	end
end

%% Show the map
figNum = 10002;
figHandle = figure(figNum); clf(figHandle);
fcn_plotRoad_plotLL([],[],figNum);
if ~isempty(mapCenter)
	set(findobj(figHandle,'Type','geoaxes'),'MapCenter',mapCenter,'ZoomLevel',zoomLevel);
end

%% Click the points. MATLAB waits here until Enter is pressed in the figure.
fprintf(1,'Tracing: %s. Click points on the map; press Enter in figure %.0f to finish.\n',traceVariableName,figNum);
tracedPoints = fcn_GetUserInputPath_getUserInputPath((priorPoints),(figNum));

%% Save into a new file, next to the earlier one
newData = struct;
newData.(traceVariableName) = tracedPoints;
[traceFolder, traceName] = fileparts(traceFile);
newTraceFile = fullfile(traceFolder, sprintf('%s_%s.mat',traceName,char(datetime('now','Format','yyyy_MM_dd_HHmmss'))));
save(newTraceFile,'-struct','newData');
fprintf(1,'Saved the new trace in: %s\n',newTraceFile);
