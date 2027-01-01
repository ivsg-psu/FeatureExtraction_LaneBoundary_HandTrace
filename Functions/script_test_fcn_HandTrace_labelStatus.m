% script_test_fcn_HandTrace_labelStatus.m
% tests fcn_HandTrace_labelStatus.m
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

%% DEMO case: what is open, and what is missing
figNum = 10001;
titleString = sprintf('DEMO case: what is open, and what is missing');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% One road, whose lanes are done and whose paint is not
labels = fcn_HandTrace_emptyLabels;
labels.Road(1,1) = fcn_HandTrace_emptyLabels(Part='road');
labels.Road(1).Name = 'Road 1';
labels.Road(1).Lanes.Answer = 'present';

% The call, exactly as you would type it:
%   labels - a set of labels
[boxes, missing] = fcn_HandTrace_labelStatus(labels);

% For automatic testing only: check the results
assert(isequal({boxes.Step},{'Outline','InOut','Paths','Split','Lanes','Paint','Objects'}));
assert(isequal({boxes.State},{'open','locked','locked','locked','done','open','open'}));
assert(any(strcmp(missing,'Road 1, paint: nobody has looked yet')));
assert(~any(contains(missing,'lanes')));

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

%% TEST case: each answer has its own state, and "nothing there" unlocks too
figNum = 20001;
titleString = sprintf('TEST case: each answer has its own state, and "nothing there" unlocks too');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

answers = {'notLooked','started','present','none','cannotSee','checkAgain'};
states  = {'open','started','done','none','unseen','again'};
nextState = {'locked','locked','open','open','open','open'};
for ith_answer = 1:numel(answers)
    labels = fcn_HandTrace_emptyLabels;
    labels.Area.Outline.Answer = answers{ith_answer};
    boxes = fcn_HandTrace_labelStatus(labels);
    assert(strcmp(boxes(1).State,states{ith_answer}));
    assert(strcmp(boxes(2).State,nextState{ith_answer}));
end

%% TEST case: a junction waits for the lanes of all roads
figNum = 20002;
titleString = sprintf('TEST case: a junction waits for the lanes of all roads');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

labels = fcn_HandTrace_emptyLabels;
labels.Road = repmat(fcn_HandTrace_emptyLabels(Part='road'),2,1);
labels.Junction(1,1) = fcn_HandTrace_emptyLabels(Part='junction');
labels.Road(1).Lanes.Answer = 'present';
boxes = fcn_HandTrace_labelStatus(labels);
assert(strcmp(boxes(end).State,'locked'));
labels.Road(2).Lanes.Answer = 'present';
boxes = fcn_HandTrace_labelStatus(labels);
assert(strcmp(boxes(end).State,'open'));

%% TEST case: what a helper made is listed until it is accepted
figNum = 20003;
titleString = sprintf('TEST case: what a helper made is listed until it is accepted');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

labels = fcn_HandTrace_emptyLabels;
item = fcn_HandTrace_emptyLabels(Part='item');
item.Checked = false;
labels.Area.Outline.Items = [item; item];
labels.Area.Outline.Answer = 'present';
[boxes, missing, missingBox] = fcn_HandTrace_labelStatus(labels);
assert(isequal(missing{1},'Whole area, outline: 2 made by a helper, not accepted yet'));
assert(isequal(numel(missingBox),numel(missing)));
assert(strcmp(boxes(missingBox(1)).Step,'Outline') && strcmp(boxes(missingBox(2)).Step,'InOut'));

%% TEST case: wrong inputs are errors
figNum = 20004;
titleString = sprintf('TEST case: wrong inputs are errors');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

errorID = '';
try
    fcn_HandTrace_labelStatus(struct('Road',3));
catch ME
    errorID = ME.identifier;
end
assert(strcmp(errorID,'HandTrace:labelStatus:badInput'));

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
labels = fcn_HandTrace_emptyLabels;
assert(isequal(fcn_HandTrace_labelStatus(labels,FigNum=-1),fcn_HandTrace_labelStatus(labels)));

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

    %% Fails because this is not a set of labels
    fcn_HandTrace_labelStatus(3);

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
