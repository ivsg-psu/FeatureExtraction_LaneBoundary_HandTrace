% script_test_fcn_HandTrace_findPavement.m
% tests fcn_HandTrace_findPavement.m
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

%% DEMO case: one click in each lane finds the whole pavement
figNum = 10001;
titleString = sprintf('DEMO case: one click in each lane finds the whole pavement');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% For automatic testing only: a made-up picture, so that no internet is needed
picture = fcn_INTERNAL_madeUpRoad([40.8620 40.8627],-77.8370);

% One place in each lane, about 1.7 m west and east of the yellow line
clicks = [40.86230 -77.83702; 40.86230 -77.83698];

% The call, exactly as you would type it:
%   clicks  - latitude, longitude, in degrees, one row per click
%   Picture - a picture from an earlier call; omit it to fetch the real one
%   FigNum  - the figure to plot in (omit it for no plot)
region = fcn_HandTrace_findPavement(clicks, Picture=picture, FigNum=figNum);

% For automatic testing only: check the results
trueSize = 0.0007*111040*8.4;                            % length times width, square meters
assert(abs(region.SquareMeters/trueSize-1)<0.05);
assert(~any(region.IsLimited));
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

%% TEST case: the yellow line stops a click, a white line and a shadow do not
figNum = 20001;
titleString = sprintf('TEST case: the yellow line stops a click, a white line and a shadow do not');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

picture = fcn_INTERNAL_madeUpRoad([40.8620 40.8627],-77.8370);
region = fcn_HandTrace_findPavement([40.86230 -77.83702],Picture=picture);
middle = size(region.Mask,2)/2;
foundLeft = mean(region.Mask(:,middle-34:middle-10),'all');     % from 1.1 to 3.9 m left: over the white line
foundRight = mean(region.Mask(:,middle+10:middle+30),'all');
assert(foundLeft>0.97);
assert(foundRight==0);
assert(~any(region.Mask(:,1:middle-50),'all'));                 % no grass, from 5.6 m on

%% TEST case: the outline is where the pavement is
figNum = 20002;
titleString = sprintf('TEST case: the outline is where the pavement is');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

region = fcn_HandTrace_findPavement([40.86230 -77.83702; 40.86230 -77.83698],Picture=picture);
outline = region.Outlines{1};
metersEast = (outline(:,2)+77.8370)*111320*cosd(40.8623);
assert(abs(min(metersEast)+4.5)<0.4 && abs(max(metersEast)-3.9)<0.4);
assert(min(outline(:,1))>=40.8620-2e-6 && max(outline(:,1))<=40.8627+2e-6);
assert(isequal(outline(1,:),outline(end,:)));

%% TEST case: a click on mixed colors is marked, and cannot take the grass
figNum = 20003;
titleString = sprintf('TEST case: a click on mixed colors is marked, and cannot take the grass');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% The edge of the red car: half car, half pavement
onCar = [40.8620+42/111040, -77.8370+0.8/(111320*cosd(40.862))];
[region] = fcn_HandTrace_findPavement(onCar,Picture=picture);
assert(region.IsLimited);
assert(region.Radius==0.10);
assert(region.SquareMeters<trueSize);

%% TEST case: a radius from the user is used as it is
figNum = 20004;
titleString = sprintf('TEST case: a radius from the user is used as it is');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

click = [40.86230 -77.83702];
small = fcn_HandTrace_findPavement(click,Picture=picture,Radius=0.05);
large = fcn_HandTrace_findPavement(click,Picture=picture,Radius=1);
assert(small.Radius==0.05 && large.Radius==1 && ~large.IsLimited);
assert(small.SquareMeters<trueSize && large.SquareMeters>2*trueSize);   % the large one takes the grass

%% TEST case: where no picture is known, nothing is found
figNum = 20005;
titleString = sprintf('TEST case: where no picture is known, nothing is found');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

partly = picture;
partly.IsKnown(1:200,:) = false;
region = fcn_HandTrace_findPavement([40.86215 -77.83702],Picture=partly);
assert(~any(region.Mask(1:190,:),'all') && any(region.Mask(:)));
% A hole in the map's picture would otherwise count as gray
errorID = '';
try
    fcn_HandTrace_findPavement([40.86268 -77.83702],Picture=partly);
catch ME
    errorID = ME.identifier;
end
assert(strcmp(errorID,'HandTrace:findPavement:outside'));

%% TEST case: wrong inputs are errors
figNum = 20006;
titleString = sprintf('TEST case: wrong inputs are errors');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

badCases = {
    {[40 -77 3]};                                     % three numbers
    {zeros(0,2)};                                     % no click
    {[40 NaN]};                                       % not a number
    {click, 'Around', 3};                             % no line
    {click, 'Picture', 3};                            % no picture
    {click, 'Picture', picture, 'Radius', 0};         % nothing is similar
    {click, 'Picture', picture, 'MaxRadius', [1 2]}}; % two limits
for ith_case = 1:numel(badCases)
    errorID = '';
    try
        fcn_HandTrace_findPavement(badCases{ith_case}{:});
    catch ME
        errorID = ME.identifier;
    end
    assert(startsWith(errorID,'HandTrace:findPavement:bad'),'case %.0f: error ID %s',ith_case,errorID);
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
assert(isequal(fcn_HandTrace_findPavement(click,Picture=picture,FigNum=-1),fcn_HandTrace_findPavement(click,Picture=picture)));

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

    %% Fails because the click is not on the picture
    fcn_HandTrace_findPavement([41 -77],Picture=picture);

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
