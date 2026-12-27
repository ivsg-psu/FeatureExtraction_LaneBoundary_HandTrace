%% script_demo_HandTrace_traceOnMap
% Opens a live satellite map with the tracing menus, ready to trace. It is a
% working tool, not a demo that plays by itself, so it is not in the demo
% menu; script_demo_HandTrace_traceWithMenus shows how to use it.
%
% How to run: first run script_demo_HandTrace from the repo root (it puts
% this repo's folders on the path), then type:
%       script_demo_HandTrace_traceOnMap
%
% In the figure: choose a menu, "Show Category", then an entry and "Edit",
% and click its points. Press Enter to finish the entry. The menu "Data"
% saves all the traces in a file, and loads them again.
%
% This script was written on 2026_12_27 by S. Brennan (drafted with Claude)
% Questions or comments? sbrennan@psu.edu

% REVISION HISTORY:
%
% 2026_12_27 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - First write of the script, from demo case 1 of script_demo_HandTrace

% TO-DO:
%
% 2026_12_27 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


%% Settings (change these to trace another place)
mapCenter = [40.793695059681355 -77.864213807810174]; % latitude, longitude: the Reber parking lot
zoomLevel = 20;

% The list of road features that become menus. To trace fewer, copy the file,
% delete the lines not needed, and give the name of the copy here.
menuFile = fullfile(fileparts(which('fcn_HandTrace_createMenusFromFile')),'..','Data','MenuCategories.txt');

%% Check that this repo is set up
if ~exist('fcn_HandTrace_createMenusFromFile','file') || ~exist('fcn_plotRoad_plotLL','file')
	error('Run script_demo_HandTrace first, from the repo root: it puts this repo''s folders on the path.');
end

%% Open the map, with its menus
figNum = 10001;
figHandle = figure(figNum); clf(figHandle);
fcn_plotRoad_plotLL([],[],figHandle);
set(findobj(figHandle,'Type','geoaxes'),'MapCenter',mapCenter,'ZoomLevel',zoomLevel);
fprintf(1,'Making the menus (about 5 s)...\n');
fcn_HandTrace_createMenusFromFile(menuFile, figHandle);
fprintf(1,'Ready. In figure %.0f, choose a menu, Show Category, then an entry and Edit.\n',figNum);
