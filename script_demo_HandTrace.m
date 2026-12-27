
%% 
%% Introduction to and Purpose of the Code
% This is the explanation of the code that can be found by running
%
%       script_demo_HandTrace.m
%
% This is a script to demonstrate the functions within the HandTrace code
% library. This code repo is typically located at:
%
%   https://github.com/ivsg-psu/FeatureExtraction_LaneBoundary_HandTrace
%
% If you have questions or comments, please contact Sean Brennan at
% sbrennan@psu.edu or Jaime Rodriguez at jrodriguezs.5@alumni.unav.es
%
% The purpose of the code is to allow the user to "trace" lane markings on
% a map very quickly.

% REVISION HISTORY:
% 
% 2026_02_17 by Sean Brennan, sbrennan@psu.edu and Jaime Rodriguez, jrodriguezs.5@alumni.unav.es
% - Started the repo
% 
% 2026_04_21 by Sean Brennan, sbrennan@psu.edu
% - Small updates to repo
% 
% 2026_06_12 by Sean Brennan, sbrennan@psu.edu
% - Added automatic menu loading
%
% 2026_12_27 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - The demo now runs to its end, in three cases: menus, one trace, pictures
% - A new trace is saved in a new file, never over an earlier one
% - Removed the unfinished second half (a repeat of the first)
% - Retired fcn_HandTrace_traceEachCategory (moved to the DEPRECATED folder)


% TO-DO:
%
% 2026_02_17 by Sean Brennan, sbrennan@psu.edu
%   % * Main code needs to be updated
%   % * Need way to compare maps
%   % * Turn demo case 2 into a function with name-value inputs: MapCenter,
%   %   % ZoomLevel, SaveFileName, LoadFileName, FlagMergeLoadIntoSave,
%   %   % MarkerColor, Marker
%
% 2026_04_21 by Sean Brennan, sbrennan@psu.edu
% - add pictures of each type of marking!
% - make sure our lane marking list is complete (USA, EU, etc.)

%% Make sure we are running out of root directory
st = dbstack; 
thisFile = which(st(1).file);
[filepath,name,ext] = fileparts(thisFile);
cd(filepath);

%%% START OF STANDARD INSTALLER CODE %%%%%%%%%

%% Clear paths and folders, if needed
if 1==1
    clear flag_HandTrace_Folders_Initialized
end

if 1==0
    fcn_INTERNAL_clearUtilitiesFromPathAndFolders;
end

if 1==0
    % Resets all paths to factory default
    restoredefaultpath;
end

%% Install dependencies
% Define a universal resource locator (URL) pointing to the repos of
% dependencies to install. Note that DebugTools is always installed
% automatically, first, even if not listed:
clear dependencyURLs dependencySubfolders
ith_repo = 0;

ith_repo = ith_repo+1;
dependencyURLs{ith_repo} = 'https://github.com/ivsg-psu/PathPlanning_PathTools_PathClassLibrary';
dependencySubfolders{ith_repo} = {'Functions','Data'};

ith_repo = ith_repo+1;
dependencyURLs{ith_repo} = 'https://github.com/ivsg-psu/PathPlanning_PathTools_GetUserInputPath';
dependencySubfolders{ith_repo} = {''};

ith_repo = ith_repo+1;
dependencyURLs{ith_repo} = 'https://github.com/ivsg-psu/FieldDataCollection_VisualizingFieldData_PlotRoad';
dependencySubfolders{ith_repo} = {'Functions','Data'};

% ith_repo = ith_repo+1;
% dependencyURLs{ith_repo} = 'https://github.com/ivsg-psu/PathPlanning_GeomTools_GeomClassLibrary';
% dependencySubfolders{ith_repo} = {'Functions','Data'};

% ith_repo = ith_repo+1;
% dependencyURLs{ith_repo} = 'https://github.com/ivsg-psu/PathPlanning_MapTools_MapGenClassLibrary';
% dependencySubfolders{ith_repo} = {'Functions','testFixtures','GridMapGen'};



%% Do we need to set up the work space?
if ~exist('flag_HandTrace_Folders_Initialized','var')
    
    % Clear prior global variable flags
    clear global FLAG_*

    % Navigate to the Installer directory
    currentFolder = pwd;
    cd('Installer');
    % Create a function handle
    func_handle = @fcn_DebugTools_autoInstallRepos;

    % Return to the original directory
    cd(currentFolder);

    % Call the function to do the install
    func_handle(dependencyURLs, dependencySubfolders, (0), (-1));

    % Add this function's folders to the path
    this_project_folders = {...
        'Functions','Data'};
    fcn_DebugTools_addSubdirectoriesToPath(pwd,this_project_folders)

    flag_HandTrace_Folders_Initialized = 1;
end

%%% END OF STANDARD INSTALLER CODE %%%%%%%%%

%% Set environment flags for input checking in HandTrace library
% These are values to set if we want to check inputs or do debugging
setenv('MATLABFLAG_HANDTRACE_FLAG_CHECK_INPUTS','1');
setenv('MATLABFLAG_HANDTRACE_FLAG_DO_DEBUG','0');

%% Set environment flags that define the ENU origin
% This sets the "center" of the ENU coordinate system for all plotting
% functions
% Location for Test Track base station
setenv('MATLABFLAG_PLOTROAD_REFERENCE_LATITUDE','40.86368573');
setenv('MATLABFLAG_PLOTROAD_REFERENCE_LONGITUDE','-77.83592832');
setenv('MATLABFLAG_PLOTROAD_REFERENCE_ALTITUDE','344.189');


%% Set environment flags for plotting
% These are values to set if we are forcing image alignment via Lat and Lon
% shifting, when doing geoplot. This is added because the geoplot images
% are very, very slightly off at the test track, which is confusing when
% plotting data
setenv('MATLABFLAG_PLOTROAD_ALIGNMATLABLLAPLOTTINGIMAGES_LAT','-0.0000008');
setenv('MATLABFLAG_PLOTROAD_ALIGNMATLABLLAPLOTTINGIMAGES_LON','0.0000054');

%% Check if repo is ready for release
if 1==0
	figNum = 999999;
	repoShortName = '_HandTrace_';
	fcn_DebugTools_testRepoForRelease(repoShortName, (figNum));
end

%% Start of Demo Code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%   _____ _             _            __   _____                          _____          _
%  / ____| |           | |          / _| |  __ \                        / ____|        | |
% | (___ | |_ __ _ _ __| |_    ___ | |_  | |  | | ___ _ __ ___   ___   | |     ___   __| | ___
%  \___ \| __/ _` | '__| __|  / _ \|  _| | |  | |/ _ \ '_ ` _ \ / _ \  | |    / _ \ / _` |/ _ \
%  ____) | || (_| | |  | |_  | (_) | |   | |__| |  __/ | | | | | (_) | | |___| (_) | (_| |  __/
% |_____/ \__\__,_|_|   \__|  \___/|_|   |_____/ \___|_| |_| |_|\___/   \_____\___/ \__,_|\___|
%
%
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Start%20of%20Demo%20Code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

disp('Welcome to the demo code for the HandTrace library!')

%% Demo case 1: trace by category, with menus made from a list
% Each line of the list makes one menu entry:
%   Menu_Submenu_Subsubmenu, color, size, required or notRequired, drawing type
% In the figure: choose a menu, "Show Category", then an entry and "Edit" to
% click points on the map. "Data", "Save Data" keeps the traces in a file,
% and "Data", "Load Data" brings them back.
figNum = 10001;
titleString = sprintf('Demo case 1: trace by category, with menus made from a list');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

menuLines = [
	"Regions, 0.5*[1 1 1], 5, notRequired, patch"
	"Regions_ParkingLot, 0.5*[1 1 1], 5, notRequired, patch"
	"Stripes, 0.5*[1 1 1], 5, notRequired, path"
	"Stripes_Painted, 0.5*[1 1 1], 5, notRequired, path"
	"Stripes_Painted_WhiteSingleSolid, 0.7*[1 1 1], 5, notRequired, path"
	"Stripes_Painted_YellowSingleSolid, [1 1 0], 5, notRequired, path"
	];
menuFile = fullfile(tempdir,'HandTrace_demoMenu.txt');
writelines(menuLines, menuFile);

figHandle = figure(figNum); clf(figHandle);
fcn_plotRoad_plotLL([],[],figHandle);
set(findobj(figHandle,'Type','geoaxes'),'MapCenter',[40.793695059681355 -77.864213807810174],'ZoomLevel',20);
fcn_HandTrace_createMenusFromFile(menuFile, figHandle);
delete(menuFile);

%% Demo case 2: trace one set of lines
% Starts from the points traced earlier, if there are any. The result is
% saved in a NEW file with the date and time in its name, so an earlier trace
% is never overwritten. To keep the new trace, rename its file by hand.
%
% Pick what to trace: the row number in the table below.
traceNumber = 1;

% Columns: file in the Data folder, variable name, map center, zoom level. An
% empty center means the plotting library's default, the test track.
centerReber = [40.793695059681355 -77.864213807810174];
traceTable = {
	fullfile('Reber','parkingSpaces_ReberParkingLot.mat'),    'parkingSpaces',   centerReber, 20
	fullfile('Reber','laneBoundaries_ReberParkingLot.mat'),   'boundariesReber', centerReber, 20
	fullfile('Reber','centerline_ReberParkingLot.mat'),       'centerlineReber', centerReber, 20
	fullfile('LTITestTrack','pavementBoundaries_LTITestTrack.mat'),                  'pavementBoundaries',                [], []
	fullfile('LTITestTrack','laneMarkings_doubleYellow_position_LTITestTrack.mat'),  'laneMarkings_doubleYellow_position',[], []
	fullfile('LTITestTrack','laneMarkings_doubleYellow_marking_LTITestTrack.mat'),   'laneMarkings_doubleYellow_marking', [], []
	fullfile('LTITestTrack','laneMarkings_singleYellowDashed_LTITestTrack.mat'),     'laneMarkings_singleYellowDashed',   [], []
	fullfile('LTITestTrack','laneMarkings_singleWhite_LTITestTrack.mat'),            'laneMarkings_singleWhite',          [], []
	fullfile('LTITestTrack','parkingSpots_LTITestTrack.mat'),                        'parkingSpots',                      [], []
	fullfile('LTITestTrack','stopLines_LTITestTrack.mat'),                           'stopLines',                         [], []
	fullfile('LTITestTrack','obstacles_LTITestTrack.mat'),                           'obstacles',                         [], []
	fullfile('LTITestTrack','bridge_LTITestTrack.mat'),                              'bridge',                            [], []
	'laneBoundaries_Interstate99Toftrees.mat',  'laneBoundaries', [40.820145752792733 -77.894216100492017], 19.25
	'laneBoundaries_PSU2Pittsburgh.mat',        'laneBoundaries', [40.8182 -77.9344],                       17
	};

figNum = 10002;
titleString = sprintf('Demo case 2: trace one set of lines');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

traceFile         = fullfile(pwd,'Data',traceTable{traceNumber,1});
traceVariableName = traceTable{traceNumber,2};
mapCenter         = traceTable{traceNumber,3};
zoomLevel         = traceTable{traceNumber,4};

% Load the points traced earlier
priorPoints = [];
if exist(traceFile,'file')
	priorData = load(traceFile);
	if isfield(priorData,traceVariableName)
		priorPoints = priorData.(traceVariableName);
	end
end

% Show the map
figHandle = figure(figNum); clf(figHandle);
fcn_plotRoad_plotLL([],[],figNum);
if ~isempty(mapCenter)
	set(findobj(figHandle,'Type','geoaxes'),'MapCenter',mapCenter,'ZoomLevel',zoomLevel);
end

% Click the points. MATLAB waits here until Enter is pressed in the figure.
fprintf(1,'Tracing: %s. Click points on the map; press Enter in the figure to finish.\n',traceVariableName);
tracedPoints = fcn_GetUserInputPath_getUserInputPath((priorPoints),(figNum));

% Save into a new file, next to the earlier one
newData = struct;
newData.(traceVariableName) = tracedPoints;
[traceFolder, traceName] = fileparts(traceFile);
newTraceFile = fullfile(traceFolder, sprintf('%s_%s.mat',traceName,char(datetime('now','Format','yyyy_MM_dd_HHmmss'))));
save(newTraceFile,'-struct','newData');
fprintf(1,'Saved the new trace in: %s\n',newTraceFile);

%% Demo case 3: pictures of each kind of lane marking
titleString = sprintf('Demo case 3: pictures of each kind of lane marking');
fprintf(1,'Figures 10006 to 10019: %s\n', titleString);

markingNames = {
	'solidSingleYellowLaneMarkings'
	'solidDoubleYellowLaneMarkings'
	'dashedSingleYellowLaneMarkings'
	'dashedDoubleYellowLaneMarkings'
	'solidDashedDoubleYellowLaneMarkings'
	'solidSingleWhiteLaneMarkings'
	'solidDoubleWhiteLaneMarkings'
	'dashedSingleWhiteLaneMarkings'
	'shortDashedWhiteLaneMarkings'
	'dottedDashedWhiteLaneMarkings'
	'dashedDoubleWhiteLaneMarkings'
	'solidDashedDoubleWhiteLaneMarkings'
	'stopLineWhiteLaneMarkings'
	'crosswalkWhiteLaneMarkings'
	};

for ith_marking = 1:length(markingNames)
	figHandle = figure(10005+ith_marking); clf(figHandle);
	axesHandle = axes(figHandle);
	markingPicture = imread(fullfile(pwd,'Images',[markingNames{ith_marking} '.png']));
	imshow(markingPicture,'Parent',axesHandle);
	title(axesHandle,markingNames{ith_marking},'Interpreter','none');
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

%% function fcn_INTERNAL_clearUtilitiesFromPathAndFolders
function fcn_INTERNAL_clearUtilitiesFromPathAndFolders
% Clear out the variables
clear global flag* FLAG*
clear flag*
clear path

% Clear out any path directories under Utilities
path_dirs = regexp(path,'[;]','split');
utilities_dir = fullfile(pwd,filesep,'Utilities');
for ith_dir = 1:length(path_dirs)
    utility_flag = strfind(path_dirs{ith_dir},utilities_dir);
    if ~isempty(utility_flag)
        rmpath(path_dirs{ith_dir});
    end
end

% Delete the Utilities folder, to be extra clean!
if  exist(utilities_dir,'dir')
    [status,message,message_ID] = rmdir(utilities_dir,'s');
    if 0==status
        error('Unable remove directory: %s \nReason message: %s \nand message_ID: %s\n',utilities_dir, message,message_ID);
    end
end

end % Ends fcn_INTERNAL_clearUtilitiesFromPathAndFolders

