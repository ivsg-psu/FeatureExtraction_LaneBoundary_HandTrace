% script_test_fcn_HandTrace_objectKinds.m
% tests fcn_HandTrace_objectKinds.m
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

%% DEMO case: the types of fences
figNum = 10001;
titleString = sprintf('DEMO case: the types of fences');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% The call, exactly as you would type it:
%   Group - which group of kinds to list (omit it for all groups)
fences = fcn_HandTrace_objectKinds(Group='Fence');
disp(struct2table(fences));

% For automatic testing only: check the results
assert(any(strcmp({fences.Kind},'Welded wire or hog wire')));
assert(all(strcmp({fences.Group},'Fence')));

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

%% TEST case: every group begins with "Kind not known" and ends with "Other"
figNum = 20001;
titleString = sprintf('TEST case: every group begins with "Kind not known" and ends with "Other"');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

kinds = fcn_HandTrace_objectKinds;
groups = unique({kinds.Group},'stable');
for ith_group = 1:numel(groups)
    names = {kinds(strcmp({kinds.Group},groups{ith_group})).Kind};
    assert(strcmp(names{end},'Other') && numel(unique(names))==numel(names),'%s',groups{ith_group});
    assert(strcmp(names{1},'Kind not known') || strcmp(groups{ith_group},'Other'),'%s',groups{ith_group});
end
assert(all(ismember({kinds.View},{'','open','partly','blocked'})));
assert(all(ismember({kinds.CrashHazard},{'','severe','serious'})));

%% TEST case: a rating always says where it comes from
figNum = 20002;
titleString = sprintf('TEST case: a rating always says where it comes from');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

isRated = ~strcmp({kinds.View},'') | ~strcmp({kinds.CrashHazard},'');
assert(isequal(isRated,~strcmp({kinds.Source},'')));
pole = kinds(strcmp({kinds.Kind},'Telephone or utility pole'));
post = kinds(strcmp({kinds.Kind},'Fence post'));
assert(strcmp(pole.CrashHazard,'severe') && strcmp(post.CrashHazard,'serious'));

%% TEST case: groups of labels saved earlier are still there
figNum = 20003;
titleString = sprintf('TEST case: groups of labels saved earlier are still there');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

assert(all(ismember({'Sign','Pole','Traffic light','Driveway','Barrier','Curb','Tree','Building','Other'},groups)));

%% TEST case: wrong inputs are errors
figNum = 20004;
titleString = sprintf('TEST case: wrong inputs are errors');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

badCases = {{'Group',3},'HandTrace:objectKinds:badOption'; {'Group','Cloud'},'HandTrace:objectKinds:noGroup'};
for ith_case = 1:size(badCases,1)
    errorID = '';
    try
        fcn_HandTrace_objectKinds(badCases{ith_case,1}{:});
    catch ME
        errorID = ME.identifier;
    end
    assert(strcmp(errorID,badCases{ith_case,2}),'case %.0f: error ID %s',ith_case,errorID);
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
assert(isequal(fcn_HandTrace_objectKinds(FigNum=-1),fcn_HandTrace_objectKinds));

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

    %% Fails because there is no such group
    fcn_HandTrace_objectKinds(Group='Cloud');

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
