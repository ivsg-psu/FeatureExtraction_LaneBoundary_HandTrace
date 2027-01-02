% script_test_fcn_HandTrace_pavementEdges.m
% tests fcn_HandTrace_pavementEdges.m
%
% IVSG template: test script v1.3 (2026-12-28)

% REVISION HISTORY:
%
% 2027_01_01 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - first write of the code

% TO-DO:
%
% 2027_01_01 by Sean Brennan, sbrennan@psu.edu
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

%% DEMO case: how far the pavement goes beyond the lanes
figNum = 10001;
titleString = sprintf('DEMO case: how far the pavement goes beyond the lanes');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% For automatic testing only: a made-up picture, so that no internet is needed
[madeUp, centerLine] = fcn_INTERNAL_madeUpRoad([40.8620 40.8627],-77.8370);

% First the pavement, from one click in each lane
clicks = [40.86230 -77.83702; 40.86230 -77.83698];
[region, picture] = fcn_HandTrace_findPavement(clicks, Picture=madeUp);

% The call, exactly as you would type it:
%   region, picture - from fcn_HandTrace_findPavement
%   centerLine      - latitude, longitude, in degrees, one row per point
%   LaneSpan        - where the lanes lie, left and right, in meters
%   FigNum          - the figure to plot in (omit it for no plot)
edges = fcn_HandTrace_pavementEdges(region, picture, centerLine, LaneSpan=[-3.3 3.3], FigNum=figNum);

% For automatic testing only: check the results. The pavement is made from
% 4.5 m left to 3.9 m right; a pixel is 0.11 m
assert(all(abs(edges.Offset-[-4.5 3.9])<0.2));
assert(all(edges.Spread<0.3) && all(edges.Share>0.9));
assert(~isempty(findall(groot,'Type','figure','Number',figNum)));

%% Check assertions for basic path operations and function testing
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                              _   _
%      /\                     | | (_)
%     /  \   ___ ___  ___ _ __| |_ _  ___  _ __  ___
%    / /\ \ / __/ __|/ _ \ '__| __| |/ _ \| '_ \/ __|
%   / ____ \\__ \__ \  __/ |  | |_| | (_) | | | \__ \
%  /_/    \_\___/___/\___|_|   \__|_|\___/|_| |_|___/
%
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Assertions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figures start with 2

close all;
fprintf(1,'Figure: 2XXXXXX: TEST cases\n');

%% TEST case: the lines of the edges are on the correct side, and have few points
figNum = 20001;
titleString = sprintf('TEST case: the lines of the edges are on the correct side, and have few points');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

metersEast = @(line) (line(:,2)+77.8370)*111320*cosd(40.8623);
assert(all(abs(metersEast(edges.Lines{1})+4.5)<0.3) && all(abs(metersEast(edges.Lines{2})-3.9)<0.3));
assert(size(edges.Lines{1},1)==5);                                % 73 m: a point every 20 m or less
assert(max(abs(edges.Lines{1}([1 end],1)-centerLine(:,1)))<1e-6);  % as long as the road
% The other way round, left and right change places
turned = fcn_HandTrace_pavementEdges(region,picture,flipud(centerLine),LaneSpan=[-3.3 3.3]);
assert(all(abs(turned.Offset-[-3.9 4.5])<0.2));

%% TEST case: a lane without a click has no edge
figNum = 20002;
titleString = sprintf('TEST case: a lane without a click has no edge');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

oneLane = fcn_HandTrace_findPavement(clicks(1,:),Picture=picture);
one = fcn_HandTrace_pavementEdges(oneLane,picture,centerLine,LaneSpan=[-3.3 3.3]);
assert(abs(one.Offset(1)+4.5)<0.2 && isnan(one.Offset(2)));
assert(~isempty(one.Lines{1}) && isempty(one.Lines{2}) && one.Share(2)==0);

%% TEST case: a driveway and a selection that took the grass are no edge
figNum = 20003;
titleString = sprintf('TEST case: a driveway and a selection that took the grass are no edge');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

withDriveway = region;
withDriveway.Mask(200:260,200:end) = true;                         % 7 m wide, to the east
e = fcn_HandTrace_pavementEdges(withDriveway,picture,centerLine,LaneSpan=[-3.3 3.3]);
assert(abs(e.Offset(2)-3.9)<0.2 && e.Share(2)<edges.Share(2)-0.05);
assert(all(abs(metersEast(e.Lines{2})-3.9)<0.3));                  % the line goes straight on
everything = region;
everything.Mask(:) = true;
e = fcn_HandTrace_pavementEdges(everything,picture,centerLine);
assert(all(isnan(e.Offset)) && all(cellfun(@isempty,e.Lines)));

%% TEST case: wrong inputs are errors
figNum = 20004;
titleString = sprintf('TEST case: wrong inputs are errors');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

otherSize = region; otherSize.Mask = true(3);
badCases = {
    {3, picture, centerLine};                               % no region
    {otherSize, picture, centerLine};                       % of another picture
    {region, picture, centerLine(1,:)};                     % one point
    {region, picture, centerLine([1 1],:)};                 % twice the same point
    {region, picture, centerLine, 'LaneSpan', [3 -3]};      % left and right mixed up
    {region, picture, centerLine, 'Reach', 0}};             % looks nowhere
for ith_case = 1:numel(badCases)
    errorID = '';
    try
        fcn_HandTrace_pavementEdges(badCases{ith_case}{:});
    catch ME
        errorID = ME.identifier;
    end
    assert(startsWith(errorID,'HandTrace:pavementEdges:bad'),'case %.0f: error ID %s',ith_case,errorID);
end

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
fprintf(1,'Figure: 8XXXXXX: FAST mode cases\n');

%% Basic fast mode: the same result, without the checks and the plot
figNum = 80001;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
assert(isequaln(fcn_HandTrace_pavementEdges(region,picture,centerLine,FigNum=-1),fcn_HandTrace_pavementEdges(region,picture,centerLine)));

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
% (none yet)

%% Fail conditions
if 1==0

    %% Fails because a line needs two points
    fcn_HandTrace_pavementEdges(region,picture,centerLine(1,:));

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
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% fcn_INTERNAL_madeUpRoad
function [picture, centerLine] = fcn_INTERNAL_madeUpRoad(southNorth, longitude)
% A made-up picture of a road that runs north, so that no internet is needed and
% the true edges are known: pavement from 4.5 m left to 3.9 m right of the
% center line, two yellow stripes, two white lines 3.3 m from it, grass, a dark
% shadow across the road, and a red car in the right lane
pixelSize = 2*pi*6378137/(256*2^20);
metersPerPixel = pixelSize*cosd(southNorth(1));
y = 6378137*asinh(tand(southNorth));
numRows = ceil(diff(y)/pixelSize); numColumns = 360;
across = ((1:numColumns)-0.5-numColumns/2)*metersPerPixel;   % meters to the right
along = (numRows-(1:numRows)'+0.5)*metersPerPixel;           % meters from the south end
colors = repmat(reshape([70 95 45],1,1,3),numRows,numColumns);
colors = fcn_INTERNAL_paint(colors,across>-4.5 & across<3.9,[150 146 140]);
colors = fcn_INTERNAL_paint(colors,abs(abs(across)-0.15)<0.10,[205 165 70]);
colors = fcn_INTERNAL_paint(colors,abs(abs(across)-3.3)<0.10,[225 222 215]);
isShadow = along>20 & along<20.6;
colors(isShadow,:,:) = 0.45*colors(isShadow,:,:);
isCar = along>40 & along<44.5;
colors(isCar,across>0.8 & across<2.6,1) = 150; colors(isCar,across>0.8 & across<2.6,2:3) = 20;
grain = 3*randn(RandStream('mt19937ar','Seed',1),numRows,numColumns);
picture = struct('Image',uint8(colors+grain), 'XLimits',6378137*deg2rad(longitude)+[-1 1]*numColumns/2*pixelSize, ...
    'YLimits',y(1)+[0 numRows]*pixelSize, 'IsKnown',true(numRows,numColumns), 'Credit','made up');
centerLine = [southNorth(1)+2e-5 longitude; southNorth(2)-2e-5 longitude];

    function colors = fcn_INTERNAL_paint(colors, isHere, color)
        for ith_color = 1:3
            colors(:,isHere,ith_color) = color(ith_color);
        end
    end % Ends fcn_INTERNAL_paint
end % Ends fcn_INTERNAL_madeUpRoad
