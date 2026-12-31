% script_test_fcn_HandTrace_standardMarkings.m
% tests fcn_HandTrace_standardMarkings.m
%
% IVSG template: test script v1.3 (2026-12-28)

% REVISION HISTORY:
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - first write of the code

% TO-DO:
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu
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

%% DEMO case: every marking, drawn from above
figNum = 10001;
titleString = sprintf('DEMO case: every marking, drawn from above');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% The call, exactly as you would type it:
%   FigNum - the figure to draw them in (omit it for no figure)
markings = fcn_HandTrace_standardMarkings(FigNum=figNum);

% For automatic testing only: check the results
% Check variable types and sizes
assert(isstruct(markings));
assert(all(isfield(markings,{'Name','Group','Meaning','SizeText','Source','WidthInches','WidthLimitsInches', ...
    'SegmentFeet','GapFeet','GapLimitsFeet','MenuEntries','Color','Polygons','Context','Road','Lanes','ViewLength'})));
assert(numel(unique({markings.Name}))==numel(markings));
assert(all(ismember({markings.Group},{'yellow','white','across'})));

% One drawing per marking
figHandle = findall(groot,'Type','figure','Number',figNum);
assert(numel(findall(figHandle,'Type','axes'))==numel(markings));

%% DEMO case: the sizes of one marking
figNum = 10002;
titleString = sprintf('DEMO case: the sizes of one marking');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% The call, exactly as you would type it:
%   Names - the markings wanted, in curly brackets
marking = fcn_HandTrace_standardMarkings(Names={'Broken yellow'});

% For automatic testing only: check the results
% MUTCD Section 3A.04: 10 ft painted, 30 ft gap; a normal line is 4 to 6 in
assert(isscalar(marking));
assert(marking.SegmentFeet==10);
assert(marking.GapFeet==30);
assert(isequal(marking.WidthLimitsInches,[4 6]));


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

%% TEST case: the shapes have the sizes the fields say
figNum = 20001;
titleString = sprintf('TEST case: the shapes have the sizes the fields say');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

markings = fcn_HandTrace_standardMarkings;
for ith_marking = 1:numel(markings)
    thisMarking = markings(ith_marking);
    if strcmp(thisMarking.Group,'across') || isnan(thisMarking.SegmentFeet)
        continue
    end
    % The first two pieces of the pattern
    first = thisMarking.Polygons{1};
    second = thisMarking.Polygons{2};
    assert(abs(max(first(:,1))-min(first(:,1))-thisMarking.WidthInches/12)<1e-9, '%s: width', thisMarking.Name);
    assert(abs(max(first(:,2))-min(first(:,2))-thisMarking.SegmentFeet)<1e-9, '%s: piece', thisMarking.Name);
    assert(abs(min(second(:,2))-max(first(:,2))-thisMarking.GapFeet)<1e-9, '%s: gap', thisMarking.Name);
end

%% TEST case: every size drawn is within the limits of the standard
figNum = 20002;
titleString = sprintf('TEST case: every size drawn is within the limits of the standard');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

markings = fcn_HandTrace_standardMarkings;
for ith_marking = 1:numel(markings)
    thisMarking = markings(ith_marking);
    assert(thisMarking.WidthInches>=thisMarking.WidthLimitsInches(1) && thisMarking.WidthInches<=thisMarking.WidthLimitsInches(2), '%s', thisMarking.Name);
    if ~any(isnan(thisMarking.GapLimitsFeet))
        assert(thisMarking.GapFeet>=thisMarking.GapLimitsFeet(1) && thisMarking.GapFeet<=thisMarking.GapLimitsFeet(2), '%s', thisMarking.Name);
    end
end

% The two parts of the standard that compare one size with another: bars at
% most 2.5 bar widths apart, and yield triangles 1.5 times as long as wide
bars = fcn_HandTrace_standardMarkings(Names={'Crosswalk, bars','Crosswalk, ladder','Crosswalk, bar pairs'});
assert(all([bars.GapFeet]<=2.5*[bars.SegmentFeet]));
yieldLine = fcn_HandTrace_standardMarkings(Names={'Yield line'});
triangleSize = max(yieldLine.Polygons{1})-min(yieldLine.Polygons{1});
assert(abs(triangleSize(2)-1.5*triangleSize(1))<1e-9);

%% TEST case: the bars across the road have the width and gap the fields say
figNum = 20003;
titleString = sprintf('TEST case: the bars across the road have the width and gap the fields say');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

wide = fcn_HandTrace_standardMarkings(Names={'Yield line','Crosswalk, bars','Crosswalk, ladder'});
for ith_marking = 1:numel(wide)
    first = wide(ith_marking).Polygons{1};
    second = wide(ith_marking).Polygons{2};
    assert(abs(max(first(:,1))-min(first(:,1))-wide(ith_marking).SegmentFeet)<1e-9);
    assert(abs(min(second(:,1))-max(first(:,1))-wide(ith_marking).GapFeet)<1e-9);
end

% A bar pair: two bars one bar width apart, then the gap to the next pair
pairs = fcn_HandTrace_standardMarkings(Names={'Crosswalk, bar pairs'});
leftEdges = cellfun(@(corners) min(corners(:,1)), pairs.Polygons);
assert(all(abs(diff(leftEdges(1:2:end))-(pairs.SegmentFeet+pairs.GapFeet))<1e-9));
assert(all(abs(leftEdges(2:2:end)-leftEdges(1:2:end)-2*pairs.WidthInches/12)<1e-9));

%% TEST case: all paint is on the pavement
figNum = 20004;
titleString = sprintf('TEST case: all paint is on the pavement');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

markings = fcn_HandTrace_standardMarkings;
for ith_marking = 1:numel(markings)
    thisMarking = markings(ith_marking);
    allPaint = [vertcat(thisMarking.Polygons{:}); vertcat(thisMarking.Context.XY)];
    [flagInside, flagOnEdge] = inpolygon(allPaint(:,1),allPaint(:,2),thisMarking.Road(:,1),thisMarking.Road(:,2));
    assert(all(flagInside | flagOnEdge), '%s', thisMarking.Name);
end

%% TEST case: the menu entries named are in the list of features
figNum = 20005;
titleString = sprintf('TEST case: the menu entries named are in the list of features');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

repoFolder = fileparts(fileparts(which('fcn_HandTrace_standardMarkings')));
menuLines = strtrim(readlines(fullfile(repoFolder,'Data','MenuCategories.txt')));
menuNames = strtrim(extractBefore(menuLines(contains(menuLines,',') & ~startsWith(menuLines,'%')),','));
markings = fcn_HandTrace_standardMarkings;
assert(all(ismember([markings.MenuEntries],menuNames)));

%% TEST case: the order asked for is kept, and a wrong name is an error
figNum = 20006;
titleString = sprintf('TEST case: the order asked for is kept, and a wrong name is an error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

markings = fcn_HandTrace_standardMarkings(Names={'Stop line','Broken white'});
assert(isequal({markings.Name},{'Stop line','Broken white'}));

errorID = '';
try
    fcn_HandTrace_standardMarkings(Names={'Dashed double white'});
catch ME
    errorID = ME.identifier;
end
assert(strcmp(errorID,'HandTrace:standardMarkings:unknownName'));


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

%% Basic fast mode: the same list, and no figure
figNum = 80001;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);

markings = fcn_HandTrace_standardMarkings(FigNum=-1);
assert(isequaln(markings,fcn_HandTrace_standardMarkings));
assert(isempty(findall(groot,'Type','figure','Number',figNum)));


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

    %% Fails because there is no marking of that name
    fcn_HandTrace_standardMarkings(Names={'noSuchMarking'});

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
