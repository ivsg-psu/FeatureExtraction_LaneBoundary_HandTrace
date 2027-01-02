% script_test_fcn_HandTrace_labelArea.m
% tests fcn_HandTrace_labelArea.m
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

%% DEMO case: label a short piece of road from start to end
figNum = 10001;
titleString = sprintf('DEMO case: label a short piece of road from start to end');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% For automatic testing only: a file of its own, in a hidden window
labelFile = [tempname '.mat'];

% The call, exactly as you would type it (to work with the mouse, leave out
% Visible and tool):
%   MapCenter - the middle of the map: latitude, longitude, in degrees
%   ZoomLevel - how close the map is; larger is closer
%   LabelFile - where the labels are saved; omit it for a file in Data/Labels
%   Visible   - 'off' for a hidden window
[windowHandle, tool] = fcn_HandTrace_labelArea(MapCenter=[40.862673 -77.837577], ZoomLevel=18, LabelFile=labelFile, Visible='off');

% What a person does with the mouse
tool.Press('useScreen');                                       % 1  the outline is what the map shows
tool.Press('answerDone');
tool.Press('drawBothways');                                    % 2  an arrow: two clicks
tool.Click([40.86390 -77.83842; 40.86380 -77.83836]);
tool.Press('answerDone');
tool.Press('drawPath');                                        % 3  a path along the road
tool.Click([40.86387 -77.83840; 40.86308 -77.83787; 40.86227 -77.83731]);
tool.Finish();
tool.Press('answerDone');
tool.Press('roadsFromPaths');                                  % 4  one road from each path
tool.Press('answerDone');
tool.Set('laneWidth',10);                                      % 5  two lanes of 10 ft
tool.Set('shoulderRight',2);                                   %    and a right shoulder of 2 ft
tool.Press('answerDone');
tool.Press('usualPaint');                                      %    the usual lines, at once
tool.Press('answerDone');
tool.Press('answerNone');                                      %    no objects there

% For automatic testing only: check the results
labels = tool.Labels();
[boxes, missing] = fcn_HandTrace_labelStatus(labels);
assert(isempty(missing));
assert(isequal({boxes.State},{'done','done','done','done','done','done','none'}));
assert(isequal(numel(labels.Road(1).Paint.Items),3));
settings = labels.Road(1).Lanes.Items.Settings;
assert(abs(settings.LaneWidth-10*0.3048)<1e-12 && abs(settings.ShoulderRight-2*0.3048)<1e-12);  % saved in meters
assert(all([labels.Road(1).Paint.Items.Checked]));
assert(strcmp(labels.Road(1).Paint.Items(1).MadeBy,'helper'));
assert(~isempty(labels.Road(1).Paint.Items(1).Date));

% All of it is in the file already
saved = load(labelFile);
assert(isequal(saved.labels,labels));
delete(windowHandle);
delete(labelFile);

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

%% TEST case: work goes on where it stopped
figNum = 20001;
titleString = sprintf('TEST case: work goes on where it stopped');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

labelFile = [tempname '.mat'];
[windowHandle, tool] = fcn_HandTrace_labelArea(LabelFile=labelFile, Visible='off');
fcn_INTERNAL_twoRoads(tool);
labels = tool.Labels();
delete(windowHandle);

[windowHandle, tool] = fcn_HandTrace_labelArea(LabelFile=labelFile, Visible='off');
assert(isequal(tool.Labels(),labels));
state = windowHandle.UserData;
assert(strcmp(state.Current.Step,'Paint') && isequal(state.Current.Index,1));
delete(windowHandle); delete(labelFile);

%% TEST case: one step for all roads at once
figNum = 20002;
titleString = sprintf('TEST case: one step for all roads at once');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

[windowHandle, tool, labelFile] = fcn_INTERNAL_open();
fcn_INTERNAL_twoRoads(tool);
tool.Open('Road','Paint',0);
tool.Press('usualPaint');
labels = tool.Labels();
assert(isequal(arrayfun(@(road) numel(road.Paint.Items),labels.Road)',[3 3]));

% A line drawn by hand goes to the road it is next to: here the second
tool.Set('paintType','Broken white');
tool.Press('drawPaint');
tool.Click([40.86300 -77.83702; 40.86250 -77.83702]);
tool.Finish();
labels = tool.Labels();
assert(isequal(arrayfun(@(road) numel(road.Paint.Items),labels.Road)',[3 4]));
assert(strcmp(labels.Road(2).Paint.Items(4).Type,'Broken white'));
assert(strcmp(labels.Road(2).Paint.Items(4).MadeBy,'hand'));

% The helper, pressed again, keeps what was drawn by hand
tool.Press('usualPaint');
labels = tool.Labels();
assert(isequal(arrayfun(@(road) numel(road.Paint.Items),labels.Road)',[3 4]));

% Done, for both roads at once
tool.Press('answerDone');
labels = tool.Labels();
assert(strcmp(labels.Road(1).Paint.Answer,'present') && strcmp(labels.Road(2).Paint.Answer,'present'));
delete(windowHandle); delete(labelFile);

%% TEST case: a locked box does not open
figNum = 20003;
titleString = sprintf('TEST case: a locked box does not open');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

[windowHandle, tool, labelFile] = fcn_INTERNAL_open();
tool.Open('Area','Paths',1);
state = windowHandle.UserData;
assert(strcmp(state.Current.Step,'Outline'));
assert(contains(state.Message.Text,'locked'));
delete(windowHandle);

%% TEST case: move a point, remove a label, undo
figNum = 20004;
titleString = sprintf('TEST case: move a point, remove a label, undo');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

[windowHandle, tool, labelFile] = fcn_INTERNAL_open();
fcn_INTERNAL_twoRoads(tool);
tool.Open('Road','Paint',1);
tool.Press('usualPaint');
before = tool.Labels();

% Move the first point of the second line by about 2 m
tool.Press('correct');
from = before.Road(1).Paint.Items(2).LatLon(1,:);
to = from+[0.00002 0];
tool.Drag(from,to);
labels = tool.Labels();
assert(isequal(labels.Road(1).Paint.Items(2).LatLon(1,:),to));
assert(labels.Road(1).Paint.Items(2).Checked);
assert(~labels.Road(1).Paint.Items(1).Checked);

% Far from any point, nothing moves
tool.Drag([40.9 -77.8],to);
assert(isequal(tool.Labels(),labels));

% Remove the first line, by a click on its middle
tool.Press('removeLabel');
line = labels.Road(1).Paint.Items(1).LatLon;
tool.Click(mean(line(1:2,:),1));
after = tool.Labels();
assert(isequal(after.Road(1).Paint.Items,labels.Road(1).Paint.Items(2:3)));

% Back, twice
tool.Undo(); tool.Undo();
assert(isequal(tool.Labels(),before));
saved = load(labelFile);
assert(isequal(saved.labels,before));
delete(windowHandle); delete(labelFile);

%% TEST case: new lanes mark the finished paint "check again"
figNum = 20005;
titleString = sprintf('TEST case: new lanes mark the finished paint "check again"');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

[windowHandle, tool, labelFile] = fcn_INTERNAL_open();
fcn_INTERNAL_twoRoads(tool);
tool.Open('Road','Paint',1);
tool.Press('usualPaint'); tool.Press('answerDone');
tool.Open('Road','Lanes',1);
tool.Set('lanesForward',2);
labels = tool.Labels();
assert(strcmp(labels.Road(1).Paint.Answer,'checkAgain'));
assert(isequal(numel(labels.Road(1).Paint.Items),3));
assert(strcmp(labels.Road(2).Paint.Answer,'notLooked'));

% The usual lines again: the old ones go, although they were accepted; no
% line lies on top of another
tool.Open('Road','Paint',1);
tool.Press('usualPaint');
labels = tool.Labels();
assert(isequal({labels.Road(1).Paint.Items.Type},{'White right edge line','Double solid yellow','Broken white','White right edge line'}));
delete(windowHandle); delete(labelFile);

%% TEST case: "nothing there" and "done" cannot contradict the labels
figNum = 20006;
titleString = sprintf('TEST case: "nothing there" and "done" cannot contradict the labels');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

[windowHandle, tool, labelFile] = fcn_INTERNAL_open();
fcn_INTERNAL_twoRoads(tool);
tool.Open('Road','Paint',1);
tool.Press('answerDone');
labels = tool.Labels();
assert(strcmp(labels.Road(1).Paint.Answer,'notLooked'));   % nothing is labeled yet
tool.Press('usualPaint');
tool.Press('answerNone');
labels = tool.Labels();
assert(strcmp(labels.Road(1).Paint.Answer,'started'));     % there are labels
delete(windowHandle); delete(labelFile);

%% TEST case: a line with too few points is not taken, and a double-click counts once
figNum = 20007;
titleString = sprintf('TEST case: a line with too few points is not taken, and a double-click counts once');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

[windowHandle, tool, labelFile] = fcn_INTERNAL_open();
tool.Press('drawOutline');
tool.Click([40.86 -77.84; 40.86 -77.83; 40.86 -77.83]);
tool.Finish();
labels = tool.Labels();
assert(isempty(labels.Area.Outline.Items));
tool.Click([40.87 -77.83]);
tool.Finish();
labels = tool.Labels();
assert(isequal(labels.Area.Outline.Items.LatLon,[40.86 -77.84; 40.86 -77.83; 40.87 -77.83]));
delete(windowHandle); delete(labelFile);

%% TEST case: every road and junction has its row, also after one is removed
figNum = 20008;
titleString = sprintf('TEST case: every road and junction has its row, also after one is removed');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

[windowHandle, tool, labelFile] = fcn_INTERNAL_open();
fcn_INTERNAL_twoRoads(tool);
tool.Open('Area','Split',1);
tool.Press('drawJunction');
tool.Click([40.8640 -77.8385]);
assert(isscalar(findall(windowHandle,'Tag','box_Road_2_Paint')));
assert(isscalar(findall(windowHandle,'Tag','box_Junction_1_Connections')));
tool.Press('removeLabel');
tool.Click([40.8632 -77.8370]);
labels = tool.Labels();
assert(isscalar(labels.Road) && strcmp(labels.Road.Name,'Road 1'));
assert(isempty(findall(windowHandle,'Tag','box_Road_2_Paint')));
tool.Press('roadsFromPaths');   % the path has no road now: it gets one again
labels = tool.Labels();
assert(isequal(numel(labels.Road),2));
delete(windowHandle); delete(labelFile);

%% TEST case: too far out to trace paint, the tool says so
figNum = 20009;
titleString = sprintf('TEST case: too far out to trace paint, the tool says so');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

[windowHandle, tool, labelFile] = fcn_INTERNAL_open();
fcn_INTERNAL_twoRoads(tool);
tool.Open('Road','Paint',1);
state = windowHandle.UserData;
tool.Press('drawPaint');
assert(contains(state.Message.Text,'Zoom in'));
state.Map.ZoomLevel = 20.5;
tool.Press('drawPaint');
assert(~contains(state.Message.Text,'Zoom in'));
delete(windowHandle); delete(labelFile);

%% TEST case: one path per direction makes one road, and pressing twice is harmless
figNum = 20010;
titleString = sprintf('TEST case: one path per direction makes one road, and pressing twice is harmless');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

[windowHandle, tool, labelFile] = fcn_INTERNAL_open();
tool.Press('useScreen'); tool.Press('answerDone');
tool.Press('drawIn'); tool.Click([40.8630 -77.8378; 40.8629 -77.8377]); tool.Press('answerDone');
tool.Press('drawPath');
tool.Click([40.8630 -77.83700; 40.8620 -77.83700]); tool.Finish();   % south
tool.Click([40.8620 -77.83696; 40.8630 -77.83696]); tool.Finish();   % north, 3.4 m to the east
tool.Press('answerDone');
tool.Press('roadsFromPaths');
labels = tool.Labels();
assert(isscalar(labels.Road));
settings = labels.Road.Lanes.Items.Settings;
assert(settings.LanesForward==1 && settings.LanesBackward==1 && abs(settings.LaneWidth-11*0.3048)<1e-9);  % to the nearest foot
assert(all(abs(labels.Road.Lanes.Items.LatLon(:,2)+77.83698)<1e-7));
state = windowHandle.UserData;
assert(contains(state.Message.Text,'Road 1 from 2 path(s)'));
assert(strcmp(get(findall(windowHandle,'Tag','soFar'),'Text'),'So far: 2 paths, 1 roads, 0 junctions'));
tool.Press('roadsFromPaths');
assert(isequal(tool.Labels(),labels));
assert(contains(state.Message.Text,'already'));

%% TEST case: in the roads step, points of center lines and junctions can be moved
figNum = 20011;
titleString = sprintf('TEST case: in the roads step, points of center lines and junctions can be moved');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% (goes on in the window of the case before)
tool.Press('drawJunction'); tool.Click([40.8632 -77.8370]);
tool.Press('correct');
assert(isequal(get(findall(windowHandle,'Tag','correct'),'BackgroundColor'),[1 0.80 0.50]));  % orange: in use
from = labels.Road.Lanes.Items.LatLon(1,:);
tool.Drag(from,from+[0.00003 0]);
tool.Drag([40.8632 -77.8370],[40.8633 -77.8371]);
labels = tool.Labels();
assert(max(abs(labels.Road.Lanes.Items.LatLon(1,:)-from-[0.00003 0]))<1e-12);
assert(isequal(labels.Junction.LatLon,[40.8633 -77.8371]));
delete(windowHandle); delete(labelFile);

%% TEST case: the press and release of the mouse never undo what a button did
figNum = 20012;
titleString = sprintf('TEST case: the press and release of the mouse never undo what a button did');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

[windowHandle, tool, labelFile] = fcn_INTERNAL_open();
windowHandle.WindowButtonDownFcn([],[]);
tool.Press('useScreen');
windowHandle.WindowButtonMotionFcn([],[]);
windowHandle.WindowButtonUpFcn([],[]);
labels = tool.Labels();
assert(isscalar(labels.Area.Outline.Items));
delete(windowHandle); delete(labelFile);

%% TEST case: the zoom level is shown, and the zoom buttons change it
figNum = 20013;
titleString = sprintf('TEST case: the zoom level is shown, and the zoom buttons change it');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

[windowHandle, tool, labelFile] = fcn_INTERNAL_open();
state = windowHandle.UserData;
assert(contains(state.Zoom.Text,'Zoom level 18.0') && contains(state.Zoom.Text,'zoom in to 20'));
tool.Press('zoomIn');
assert(contains(state.Zoom.Text,'Zoom level 19.0'));
tool.Press('zoom20');
assert(abs(state.Map.ZoomLevel-20)<1e-3 && state.Map.ZoomLevel>=20);
assert(contains(state.Zoom.Text,'Zoom level 20.0') && contains(state.Zoom.Text,'sharp enough'));
tool.Press('zoomOut');
assert(contains(state.Zoom.Text,'Zoom level 19.0'));

% The wheel stops at 19.6: shown as it is, and not called sharp
state.Map.ZoomLevel = 19.6;
pause(0.8);
assert(contains(state.Zoom.Text,'Zoom level 19.6') && contains(state.Zoom.Text,'zoom in to 20'));
% It stops just below 20, where the map still has the old picture: goes to 20
state.Map.ZoomLevel = 19.96;
pause(0.8);
assert(state.Map.ZoomLevel>=20 && state.Map.ZoomLevel<20.01);
assert(contains(state.Zoom.Text,'Zoom level 20.0') && contains(state.Zoom.Text,'sharp enough'));
% From in between, the buttons go to whole levels
state.Map.ZoomLevel = 20.5;
tool.Press('zoomOut');
assert(abs(state.Map.ZoomLevel-20)<1e-3 && state.Map.ZoomLevel>=20);
% The timer goes with the window
delete(windowHandle);
assert(isempty(timerfindall('Name','HandTraceZoom')));

%% TEST case: lane numbers changed in the panel count, also with "Done" alone
figNum = 20014;
titleString = sprintf('TEST case: lane numbers changed in the panel count, also with "Done" alone');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

[windowHandle, tool, labelFile] = fcn_INTERNAL_open();
fcn_INTERNAL_twoRoads(tool);
tool.Open('Road','Lanes',2);
tool.Set('lanesForward',3);
tool.Press('answerDone');
labels = tool.Labels();
assert(labels.Road(2).Lanes.Items.Settings.LanesForward==3);
assert(strcmp(labels.Road(2).Lanes.Answer,'present'));
assert(labels.Road(1).Lanes.Items.Settings.LanesForward==1);
delete(windowHandle); delete(labelFile);

%% TEST case: a change of the lanes shows on the map at once, in thin solid lines
figNum = 20015;
titleString = sprintf('TEST case: a change of the lanes shows on the map at once, in thin solid lines');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

[windowHandle, tool, labelFile] = fcn_INTERNAL_open();
fcn_INTERNAL_twoRoads(tool);
tool.Open('Road','Lanes',2);
state = windowHandle.UserData;
countLines = @() numel(findall(state.Map,'Type','line','Tag','label','LineWidth',1.2));
widest = @() max(arrayfun(@(line) max(line.LongitudeData),findall(state.Map,'Type','line','Tag','label','LineWidth',1.2)));
assert(countLines()==6);                 % three borders for each of two roads
before = widest();
tool.Set('laneWidth',14);
metersWider = (widest()-before)*111320*cosd(40.863);
assert(abs(metersWider-2*0.3048)<0.01);  % road 2 runs north-south: its right border moved 2 ft
tool.Set('shoulderLeft',4); tool.Set('shoulderRight',8);
assert(countLines()==8);                 % and two edges of shoulders
tool.Set('lanesForward',2);
assert(countLines()==9);
assert(all(strcmp(get(findall(state.Map,'Type','line','Tag','label'),'LineStyle'),'-') | strcmp(get(findall(state.Map,'Type','line','Tag','label'),'LineStyle'),'none')));
% No lanes at all is refused, and the number goes back
tool.Set('lanesBackward',0); tool.Set('lanesForward',0);
labels = tool.Labels();
assert(labels.Road(2).Lanes.Items.Settings.LanesForward==2);
assert(get(findall(windowHandle,'Tag','lanesForward'),'Value')==2);

% One number for all roads leaves their other numbers alone
tool.Open('Road','Lanes',0);
tool.Set('laneWidth',11);
labels = tool.Labels();
settings = arrayfun(@(road) road.Lanes.Items.Settings,labels.Road);
assert(all(abs([settings.LaneWidth]-11*0.3048)<1e-12));
assert(isequal([settings.LanesForward],[1 2]));
delete(windowHandle); delete(labelFile);

%% TEST case: each painted line has its name, can be chosen, and can change its kind
figNum = 20016;
titleString = sprintf('TEST case: each painted line has its name, can be chosen, and can change its kind');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

[windowHandle, tool, labelFile] = fcn_INTERNAL_open();
fcn_INTERNAL_twoRoads(tool);
tool.Open('Road','Lanes',1); tool.Set('shoulderRight',6); tool.Press('answerDone');
tool.Press('usualPaint');
state = windowHandle.UserData;
lineList = findall(windowHandle,'Tag','lineList');
assert(isequal(lineList.Items,{'1  White edge line, left  ?','2  Double solid yellow  ?','3  White edge line, right  ?'}));  % none for the shoulder
mapTexts = get(findall(state.Map,'Type','text','Tag','label'),'String');
assert(any(strcmp(mapTexts,'  2  Double solid yellow  ? ')));
% The shoulder shows in this step too, and in Check: a green strip, which
% covers 6 ft beside the road and not the rest of the Earth
strip = findall(state.Map,'Type','polygon','DisplayName','right shoulder');
assert(isscalar(strip));
assert(area(strip.ShapeData)>100 && area(strip.ShapeData)<1000);   % about 200 m long, 1.8 m wide
assert(isempty(findall(state.Map,'Type','polygon','DisplayName','left shoulder')));

tool.Press('changeKind');
assert(contains(state.Message.Text,'choose a line'));
tool.Set('lineList',[1 2]);
tool.Set('paintType','Broken yellow');
tool.Press('changeKind');
labels = tool.Labels();
assert(strcmp(labels.Road(1).Paint.Items(2).Type,'Broken yellow'));
assert(strcmp(labels.Road(1).Paint.Items(2).MadeBy,'helper, corrected'));
assert(strcmp(lineList.Items{2},'2  Broken yellow'));
tool.Open('Area','Check',1);
assert(isscalar(findall(state.Map,'Type','polygon','DisplayName','right shoulder')));
assert(isscalar(findall(state.Map,'Type','text','Tag','label','String','shoulder')));

% An area drawn either way round is filled inside
tool.Open('Area','InOut',1);
corners = [40.862 -77.838; 40.863 -77.838; 40.863 -77.837; 40.862 -77.837];
tool.Press('drawCango'); tool.Click(corners); tool.Finish();
tool.Press('drawCannotgo'); tool.Click(flipud(corners)); tool.Finish();
filled = findall(state.Map,'Type','polygon','DisplayName','label');
assert(numel(filled)==2);
assert(all(arrayfun(@(shape) area(shape.ShapeData),filled)<1e5));
delete(windowHandle); delete(labelFile);

%% TEST case: from Check, a click opens what is missing, and "Save and close" closes
figNum = 20017;
titleString = sprintf('TEST case: from Check, a click opens what is missing, and "Save and close" closes');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

[windowHandle, tool, labelFile] = fcn_INTERNAL_open();
fcn_INTERNAL_twoRoads(tool);
tool.Open('Area','Check',1);
list = findall(windowHandle,'Tag','missing');
which = find(strcmp(list.Items,'Road 2, objects: nobody has looked yet'));
tool.Set('missing',list.ItemsData(which));
state = windowHandle.UserData;
assert(strcmp(state.Current.Step,'Objects') && state.Current.Index==2);
labels = tool.Labels();
tool.Open('Area','Check',1);
tool.Press('finish');
assert(~isvalid(windowHandle));
saved = load(labelFile);
assert(isequal(saved.labels,labels));
delete(labelFile);

%% TEST case: labels saved before there were shoulders still open
figNum = 20018;
titleString = sprintf('TEST case: labels saved before there were shoulders still open');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

for ith_road = 1:2
    labels.Road(ith_road).Lanes.Items.Settings = struct('LanesForward',1,'LanesBackward',1,'LaneWidth',3);
end
save(labelFile,'labels');
[windowHandle, tool] = fcn_HandTrace_labelArea(LabelFile=labelFile, Visible='off');
tool.Open('Road','Lanes',1);
assert(abs(get(findall(windowHandle,'Tag','laneWidth'),'Value')-9.84)<1e-9);
assert(get(findall(windowHandle,'Tag','shoulderLeft'),'Value')==0);
delete(windowHandle); delete(labelFile);

%% TEST case: dragging moves the map, in every mode, and is never a click
figNum = 20019;
titleString = sprintf('TEST case: dragging moves the map, in every mode, and is never a click');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

[windowHandle, tool, labelFile] = fcn_INTERNAL_open();
fcn_INTERNAL_twoRoads(tool);
state = windowHandle.UserData;
place = getpixelposition(state.Map,true);
middle = place(1:2)+place(3:4)/2;
labels = tool.Labels();
tools = {'','objectPoint','correct','removeLabel'};   % no tool, drawing, moving points, removing
for ith_tool = 1:numel(tools)
    if strcmp(tools{ith_tool},'correct'), tool.Open('Road','Lanes',1); else, tool.Open('Road','Objects',1); end
    if ~isempty(tools{ith_tool}), tool.Press(tools{ith_tool}); end
    state.Map.MapCenter = [40.9 -77.9];   % away from all labels
    west = state.Map.LongitudeLimits; south = state.Map.LatitudeLimits;
    % 100 pixels to the right and 50 up: the map shows more of the west and south
    tool.Mouse('down',middle); tool.Mouse('move',middle+[40 20]); tool.Mouse('move',middle+[100 50]);
    assert(strcmp(windowHandle.Pointer,'fleur'));
    tool.Mouse('up',middle+[100 50]);
    assert(~strcmp(windowHandle.Pointer,'fleur'));
    assert(max(abs(state.Map.LongitudeLimits-west+100/place(3)*diff(west)))<1e-3*diff(west),'%s',tools{ith_tool});
    assert(max(abs(state.Map.LatitudeLimits-south+50/place(4)*diff(south)))<1e-3*diff(south),'%s',tools{ith_tool});
    assert(isequal(tool.Labels(),labels) && isempty(windowHandle.UserData.Points));
    % Moving the mouse without a button moves nothing
    center = state.Map.MapCenter;
    tool.Mouse('move',middle);
    assert(isequal(state.Map.MapCenter,center));
    % Without any movement reported, the release alone moves the map
    tool.Mouse('down',middle); tool.Mouse('up',middle+[-100 -50]);
    assert(max(abs(state.Map.MapCenter-[40.9 -77.9]))<1e-7);
end

% A hand that shakes by 2 pixels clicks; it does not drag
tool.Open('Road','Objects',1); tool.Press('objectPoint');
center = state.Map.MapCenter;
tool.Mouse('down',middle); tool.Mouse('move',middle+[2 0]); tool.Mouse('up',middle+[2 0]);
assert(isequal(state.Map.MapCenter,center));
after = tool.Labels();
numObjects = @(labels) sum(arrayfun(@(road) numel(road.Objects.Items),labels.Road));
assert(numObjects(after)==numObjects(labels)+1);
delete(windowHandle); delete(labelFile);

%% TEST case: paint is drawn in its real size
figNum = 20020;
titleString = sprintf('TEST case: paint is drawn in its real size');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

[windowHandle, tool, labelFile] = fcn_INTERNAL_open();
fcn_INTERNAL_twoRoads(tool);
tool.Open('Road','Paint',2);
tool.Set('paintType','Double solid yellow');
tool.Press('drawPaint'); tool.Click([40.8630 -77.8370; 40.8620 -77.8370]); tool.Finish();   % 111 m, to the south
state = windowHandle.UserData;
metersEast = 111320*cosd(40.863);
stripes = findall(state.Map,'Type','polygon','DisplayName','paint');
assert(numel(stripes)==2);                                       % two stripes
areas = arrayfun(@(stripe) area(stripe.ShapeData),stripes);
assert(all(abs(areas-111.3*0.1524)<0.2));                        % each 6 inches wide
middles = findall(state.Map,'Type','line','Tag','label','LineWidth',1);
apart = abs(middles(1).LongitudeData(1)-middles(2).LongitudeData(1))*metersEast;
assert(abs(apart-0.3048)<1e-3);                                  % 12 inches from middle to middle, a gap of 6

% One solid and one broken stripe: 10 ft painted, 30 ft gap
tool.Undo();
tool.Set('paintType','Solid and broken yellow');
tool.Press('drawPaint'); tool.Click([40.8630 -77.8370; 40.8620 -77.8370]); tool.Finish();
areas = sort(arrayfun(@(stripe) area(stripe.ShapeData),findall(state.Map,'Type','polygon','DisplayName','paint')));
assert(numel(areas)==2 && abs(areas(2)-111.3*0.1524)<0.2);
assert(abs(areas(1)-(9*3.048+min(3.048,111.32-9*12.192))*0.1524)<0.2);
delete(windowHandle); delete(labelFile);

%% TEST case: wrong inputs are errors, and leave no window behind
figNum = 20021;
titleString = sprintf('TEST case: wrong inputs are errors, and leave no window behind');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

numWindowsBefore = numel(findall(groot,'Type','figure'));
otherFile = [tempname '.mat'];
notLabels = 3; save(otherFile,'notLabels');
badCases = {
    {'MapCenter', [40 -77 3]}, 'HandTrace:labelArea:badOption';
    {'ZoomLevel', 26},         'HandTrace:labelArea:badOption';
    {'LabelFile', 3},          'HandTrace:labelArea:badOption';
    {'Visible', 'yes'},        'HandTrace:labelArea:badOption';
    {'LabelFile', otherFile},  'HandTrace:labelArea:badFile'};
for ith_case = 1:size(badCases,1)
    errorID = '';
    try
        fcn_HandTrace_labelArea(badCases{ith_case,1}{:});
    catch ME
        errorID = ME.identifier;
    end
    assert(strcmp(errorID,badCases{ith_case,2}),'case %.0f: error ID %s',ith_case,errorID);
end
delete(otherFile);
assert(isequal(numWindowsBefore,numel(findall(groot,'Type','figure'))));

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

%% Basic fast mode: the checks are skipped, and the window still opens
% (No speed comparison: nearly all the time goes to making the window.)
figNum = 80001;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);

windowHandle = fcn_HandTrace_labelArea(LabelFile=[tempname '.mat'], Visible='off', FigNum=-1);
assert(isscalar(findall(windowHandle,'Type','geoaxes')));
delete(windowHandle);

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

    %% Fails because the map cannot be centered outside the Earth
    fcn_HandTrace_labelArea(MapCenter=[-77 240]);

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

%% fcn_INTERNAL_open
function [windowHandle, tool, labelFile] = fcn_INTERNAL_open()
% A hidden window with a file of its own
labelFile = [tempname '.mat'];
[windowHandle, tool] = fcn_HandTrace_labelArea(LabelFile=labelFile, Visible='off', Author='test');
end % Ends fcn_INTERNAL_open

%% fcn_INTERNAL_twoRoads
function fcn_INTERNAL_twoRoads(tool)
% The steps of the area, and the lanes of two roads about 70 m apart
tool.Press('useScreen'); tool.Press('answerDone');
tool.Press('drawIn'); tool.Click([40.86390 -77.83842; 40.86380 -77.83836]); tool.Press('answerDone');
tool.Press('drawPath');
tool.Click([40.86387 -77.83840; 40.86308 -77.83787; 40.86227 -77.83731]); tool.Finish();
tool.Click([40.86380 -77.83700; 40.86227 -77.83700]); tool.Finish();
tool.Press('answerDone');
tool.Press('roadsFromPaths'); tool.Press('answerDone');
tool.Open('Road','Lanes',0); tool.Press('setLanes'); tool.Press('answerDone');
end % Ends fcn_INTERNAL_twoRoads
