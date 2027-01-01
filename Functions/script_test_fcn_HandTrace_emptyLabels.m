% script_test_fcn_HandTrace_emptyLabels.m
% tests fcn_HandTrace_emptyLabels.m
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

%% DEMO case: an empty set of labels, and one road in it
figNum = 10001;
titleString = sprintf('DEMO case: an empty set of labels, and one road in it');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% The calls, exactly as you would type them:
%   Part - which part to give; omit it for the whole set
labels = fcn_HandTrace_emptyLabels;
road = fcn_HandTrace_emptyLabels(Part='road');
road.Name = 'Road 1';
labels.Road(1,1) = road;

% For automatic testing only: check the results
assert(isscalar(labels));
assert(isequal(labels.Version,1));
assert(isequal(fieldnames(labels.Area),{'Outline';'InOut';'Paths';'Split'}));
assert(strcmp(labels.Road(1).Name,'Road 1'));
assert(strcmp(labels.Road(1).Paint.Answer,'notLooked'));
assert(isempty(labels.Road(1).Paint.Items));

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

%% TEST case: an item fits into every step
figNum = 20001;
titleString = sprintf('TEST case: an item fits into every step');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

labels = fcn_HandTrace_emptyLabels;
item = fcn_HandTrace_emptyLabels(Part='item');
labels.Road(1,1) = fcn_HandTrace_emptyLabels(Part='road');
labels.Junction(1,1) = fcn_HandTrace_emptyLabels(Part='junction');
labels.Area.Outline.Items(end+1,1) = item;
labels.Road(1).Objects.Items(end+1,1) = item;
labels.Junction(1).Connections.Items(end+1,1) = item;
assert(isscalar(labels.Area.Outline.Items));
assert(isscalar(labels.Road(1).Objects.Items));
assert(isscalar(labels.Junction(1).Connections.Items));

%% TEST case: wrong inputs are errors
figNum = 20002;
titleString = sprintf('TEST case: wrong inputs are errors');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

badParts = {'lane', 3};
for ith_case = 1:numel(badParts)
    errorID = '';
    try
        fcn_HandTrace_emptyLabels(Part=badParts{ith_case});
    catch ME
        errorID = ME.identifier;
    end
    assert(strcmp(errorID,'HandTrace:emptyLabels:badOption'));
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

%% Basic fast mode: the same result, without the checks
figNum = 80001;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
assert(isequal(fcn_HandTrace_emptyLabels(FigNum=-1),fcn_HandTrace_emptyLabels));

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

    %% Fails because there is no such part
    fcn_HandTrace_emptyLabels(Part='lane');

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
