function markings = fcn_HandTrace_standardMarkings(options)
% fcn_HandTrace_standardMarkings
% The pavement markings of United States roads, with the sizes the federal
% standard gives them, and their shapes drawn to scale. This is the only
% list of these sizes in the repo: the demo of lane markings draws from it,
% and a program that looks for markings can take its first guesses from it.
%
% The standard is the "Manual on Uniform Traffic Control Devices" (MUTCD),
% 11th Edition, December 2023, Part 3:
%       https://mutcd.fhwa.dot.gov/pdfs/11th_Edition/part3.pdf
% It uses the word "Standard" for what must be done and "Guidance" for what
% should be done; each entry says which one its sizes are. Real roads
% differ: older paint, state rules (a state may add its own), and wear.
%
% FORMAT:
%
%       markings = fcn_HandTrace_standardMarkings((Names=names), (FigNum=figNum))
%
%      All inputs are optional. They are given as Name=Value pairs, in any
%      order. Any option not given takes its default.
%
% INPUTS:
%
%     (OPTIONAL INPUTS, given as Name=Value pairs)
%
%      Names: the names of the markings wanted, a cell array of text.
%      Default is {}: all of them.
%
%      FigNum: a figure number in which to draw the markings, seen from
%      above. Default is []: no figure. If set to -1, skips the input checks
%      and the figure.
%
% OUTPUTS:
%
%      markings: a structure array, one element per marking, with the fields
%         Name         - a short name
%         Group        - 'yellow' or 'white' (lines along the road), or
%                        'across' (lines across the road, and symbols)
%         Meaning      - what it tells a driver
%         SizeText     - its sizes in words, with what the standard allows
%         Source       - the section of the standard, and how strong it is
%         WidthInches  - the width drawn, of one line, bar or triangle
%         WidthLimitsInches - the smallest and largest width allowed
%                        (Inf: no largest)
%         SegmentFeet, GapFeet - the painted length and the gap drawn, along
%                        the road for lines, across it for repeated bars
%                        (NaN: not a repeated pattern)
%         GapLimitsFeet - the smallest and largest gap allowed ([NaN NaN]
%                        for none)
%         MenuEntries  - the entries of Data/MenuCategories.txt to trace it
%                        with ({}: the list has none yet)
%         Color        - the paint, as [red green blue]
%         Polygons     - a cell array, one N x 2 array of corners per
%                        painted shape: x to the right, y along the road, in
%                        feet
%         Context      - the other paint of the same road: a structure array
%                        with the fields XY and Color
%         Road         - the pavement, an N x 2 polygon, in feet
%         Lanes        - one row per lane: x of its middle in feet, and 1 if
%                        its traffic drives toward larger y, -1 if the other
%                        way, 0 if both
%         ViewLength   - how much of the road, in feet, shows it best
%
% DEPENDENCIES:
%
%      none (base MATLAB only)
%
% EXAMPLES:
%
%       % The sizes of the broken yellow line
%       marking = fcn_HandTrace_standardMarkings(Names={'Broken yellow'});
%       fprintf('%.0f ft painted, %.0f ft gap\n', marking.SegmentFeet, marking.GapFeet);
%
%       See the script:
%       script_test_fcn_HandTrace_standardMarkings for a full test suite, and
%       the demo script_demo_HandTrace_laneMarkings.
%
% This function was written on 2026_12_30 by S. Brennan (drafted with Claude)
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.2 (2026-12-16)

% REVISION HISTORY:
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - wrote the code. The sizes were read in the federal document itself.

% TO-DO:
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu
% - not in the list yet: arrows and words, diagonal lines in medians,
%   % bicycle lanes, railroad crossings, parking spaces, speed humps, curb
%   % paint, raised markers, state variants, and the markings of Europe


% Declare the inputs. This block only names the inputs and sets the
% option defaults. The real input checks are in the gated section below,
% which can be skipped with FigNum=-1 or with the
% MATLABFLAG_HANDTRACE_FLAG_CHECK_INPUTS environment variable.
arguments
    options.Names = {}   % Names of the markings wanted; {} for all
    options.FigNum = []  % Figure to draw in; [] for none, -1 to skip the checks
end

%% Debugging and Input checks

% Check if flag_max_speed set. This occurs if the FigNum option is given
% a value of -1, which is not a valid figure number.
flag_max_speed = 0; % The default. This runs code with all error checking
if isequal(options.FigNum,-1)
    flag_do_debug = 0; % Flag to plot the results for debugging
    flag_check_inputs = 0; % Flag to perform input checking
    flag_max_speed = 1;
else
    % Check to see if we are externally setting debug mode to be "on"
    flag_do_debug = 0; % Flag to plot the results for debugging
    flag_check_inputs = 1; % Flag to perform input checking
    MATLABFLAG_HANDTRACE_FLAG_CHECK_INPUTS = getenv("MATLABFLAG_HANDTRACE_FLAG_CHECK_INPUTS");
    MATLABFLAG_HANDTRACE_FLAG_DO_DEBUG = getenv("MATLABFLAG_HANDTRACE_FLAG_DO_DEBUG");
    if ~isempty(MATLABFLAG_HANDTRACE_FLAG_CHECK_INPUTS) && ~isempty(MATLABFLAG_HANDTRACE_FLAG_DO_DEBUG)
        flag_do_debug = str2double(MATLABFLAG_HANDTRACE_FLAG_DO_DEBUG);
        flag_check_inputs  = str2double(MATLABFLAG_HANDTRACE_FLAG_CHECK_INPUTS);
    end
end

% flag_do_debug = 1;

if flag_do_debug % If debugging is on, print on entry/exit to the function
    st = dbstack; %#ok<*UNRCH>
    fprintf(1,'STARTING function: %s, in file: %s\n',st(1).name,st(1).file);
end

%% check input arguments?
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   _____                   _
%  |_   _|                 | |
%    | |  _ __  _ __  _   _| |_ ___
%    | | | '_ \| '_ \| | | | __/ __|
%   _| |_| | | | |_) | |_| | |_\__ \
%  |_____|_| |_| .__/ \__,_|\__|___/
%              | |
%              |_|
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Inputs
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
if 0==flag_max_speed
    if flag_check_inputs
        % The option names are checked by the arguments block above
        if ~iscellstr(options.Names) && ~isstring(options.Names)
            error('HandTrace:standardMarkings:badOption', 'The Names option must be a cell array of text.');
        end
    end
end

%% Main code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _
%  |  \/  |     (_)
%  | \  / | __ _ _ _ __
%  | |\/| |/ _` | | '_ \
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

markings = fcn_INTERNAL_listMarkings;

% Only the ones asked for, in the order asked
wantedNames = cellstr(options.Names);
if ~isempty(wantedNames)
    [flagFound, whichOnes] = ismember(wantedNames, {markings.Name});
    if ~all(flagFound)
        error('HandTrace:standardMarkings:unknownName', 'There is no marking named: %s. The names are: %s.', ...
            strjoin(wantedNames(~flagFound),', '), strjoin({markings.Name},', '));
    end
    markings = markings(whichOnes);
end

%% Plot the results (for debugging)?
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   _____       _
%  |  __ \     | |
%  | |  | | ___| |__  _   _  __ _
%  | |  | |/ _ \ '_ \| | | |/ _` |
%  | |__| |  __/ |_) | |_| | (_| |
%  |_____/ \___|_.__/ \__,_|\__, |
%                            __/ |
%                           |___/
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
if 0==flag_max_speed && ~isempty(options.FigNum)
    figHandle = figure(options.FigNum);
    clf(figHandle);
    allTiles = tiledlayout(figHandle,'flow','TileSpacing','compact');
    for ith_marking = 1:numel(markings)
        thisMarking = markings(ith_marking);
        tileAxes = nexttile(allTiles);
        hold(tileAxes,'on');
        patch(tileAxes,thisMarking.Road(:,1),thisMarking.Road(:,2),0.35*[1 1 1],'EdgeColor','none');
        for ith_shape = 1:numel(thisMarking.Context)
            patch(tileAxes,thisMarking.Context(ith_shape).XY(:,1),thisMarking.Context(ith_shape).XY(:,2),thisMarking.Context(ith_shape).Color,'EdgeColor','none');
        end
        for ith_shape = 1:numel(thisMarking.Polygons)
            patch(tileAxes,thisMarking.Polygons{ith_shape}(:,1),thisMarking.Polygons{ith_shape}(:,2),thisMarking.Color,'EdgeColor','none');
        end
        axis(tileAxes,'equal');
        xlim(tileAxes,[min(thisMarking.Road(:,1)) max(thisMarking.Road(:,1))]);
        ylim(tileAxes,[0 thisMarking.ViewLength]);
        title(tileAxes,thisMarking.Name);
        xlabel(tileAxes,'x [ft]');
        ylabel(tileAxes,'y [ft]');
    end
end

if flag_do_debug
    fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end

end % Ends main function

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

%% fcn_INTERNAL_listMarkings
function markings = fcn_INTERNAL_listMarkings
% The list (EDIT HERE). Sizes along and across the road are in feet; line
% widths are in inches, as in the standard.

% The sizes used for drawing, all inside what the standard allows
normalWidth = 6;  % inches; Section 3A.04: a normal line is 4 to 6
wideWidth = 12;   % inches; Section 3A.04: a wide line is at least twice a normal one
yellow = [1 0.80 0];
white = [1 1 1];
L = 240;          % feet of road drawn
half = 0.5;       % feet from the middle of a double line to each of its lines:
                  % leaves a gap of 6 inches, one line width (at most two allowed)

% The roads: pavement, lanes, and their other paint
twoWay.Road = [-14 0; 14 0; 14 L; -14 L];
twoWay.Lanes = [-6 -1; 6 1];
twoWay.Context = [fcn_INTERNAL_paint(fcn_INTERNAL_line(-12,normalWidth,Inf,0,0,L),white); fcn_INTERNAL_paint(fcn_INTERNAL_line(12,normalWidth,Inf,0,0,L),white)];
rightEdge = twoWay.Context(2);
leftEdge = fcn_INTERNAL_paint(fcn_INTERNAL_line(-12,normalWidth,Inf,0,0,L),yellow);
laneLine = fcn_INTERNAL_paint(fcn_INTERNAL_line(0,normalWidth,10,30,5,L),white);
oneWay = twoWay;
oneWay.Lanes = [-6 1; 6 1];
oneWay.Context = [leftEdge; rightEdge];
oneWayNoLeftEdge = oneWay;
oneWayNoLeftEdge.Context = [rightEdge; laneLine];
oneWayNoRightEdge = oneWay;
oneWayNoRightEdge.Context = [leftEdge; laneLine];
carpoolRoad = oneWay;
carpoolRoad.Context = [leftEdge; rightEdge; fcn_INTERNAL_paint(fcn_INTERNAL_line(0,wideWidth,10,30,5,L),white)];
threeLane.Road = [-20 0; 20 0; 20 L; -20 L];
threeLane.Lanes = [-12 -1; 0 0; 12 1];
threeLane.Context = [fcn_INTERNAL_paint(fcn_INTERNAL_line(-18,normalWidth,Inf,0,0,L),white); fcn_INTERNAL_paint(fcn_INTERNAL_line(18,normalWidth,Inf,0,0,L),white)];
% At a crosswalk, stop line or yield line: the center line stops before it
crossing = twoWay;
centerLines = [fcn_INTERNAL_line(-half,normalWidth,Inf,0,0,8) fcn_INTERNAL_line(half,normalWidth,Inf,0,0,8) ...
    fcn_INTERNAL_line(-half,normalWidth,Inf,0,28,L) fcn_INTERNAL_line(half,normalWidth,Inf,0,28,L)];
crossing.Context = [crossing.Context; fcn_INTERNAL_paint(centerLines,yellow)];

normalText = 'Line 4 to 6 inches wide (drawn 6)';
wideText = 'Line at least twice as wide as a normal one (drawn 12 inches)';
doubleText = 'Two lines, each 4 to 6 inches (drawn 6), at most two line widths apart (drawn one)';
brokenText = '10 ft painted, 30 ft gap, or a similar ratio';
dottedText = '3 ft painted, 9 ft gap';
none = [NaN NaN];

markings = [
    %%%% Yellow: traffic on the other side comes the other way, or the left edge
    fcn_INTERNAL_entry('Broken yellow','yellow','center line of a two-way road; passing is allowed from both sides, with care', ...
    [normalText '; ' brokenText],'3B.01 and 3A.04; the lengths are Guidance',normalWidth,[4 6],10,30,none,{'Stripes_Painted_YellowSingleDashed'},yellow, ...
    fcn_INTERNAL_line(0,normalWidth,10,30,5,L),twoWay,60)
    fcn_INTERNAL_entry('Double solid yellow','yellow','center line; no passing in either direction', ...
    doubleText,'3B.01 and 3A.04, Standard; the space is Guidance',normalWidth,[4 6],NaN,NaN,none,{'Stripes_Painted_YellowDoubleSolidLeftSide','Stripes_Painted_YellowDoubleSolidRightSide'},yellow, ...
    [fcn_INTERNAL_line(-half,normalWidth,Inf,0,0,L) fcn_INTERNAL_line(half,normalWidth,Inf,0,0,L)],twoWay,60)
    fcn_INTERNAL_entry('Solid and broken yellow','yellow','center line; passing is allowed only from the broken side', ...
    [doubleText '; broken line ' brokenText],'3B.01 and 3A.04; the lengths are Guidance',normalWidth,[4 6],10,30,none,{'Stripes_Painted_YellowDoubleSolidLeftSide','Stripes_Painted_YellowDoubleDashedRightSide'},yellow, ...
    [fcn_INTERNAL_line(half,normalWidth,10,30,5,L) fcn_INTERNAL_line(-half,normalWidth,Inf,0,0,L)],twoWay,60)
    fcn_INTERNAL_entry('Yellow left edge line','yellow','left edge of a one-way road, a ramp, or one side of a divided highway', ...
    normalText,'3B.09, Standard',normalWidth,[4 6],NaN,NaN,none,{'Stripes_Painted_YellowSingleSolid'},yellow, ...
    fcn_INTERNAL_line(-12,normalWidth,Inf,0,0,L),oneWayNoLeftEdge,60)
    fcn_INTERNAL_entry('Left-turn lane, both ways','yellow','a middle lane for left turns from both directions; the broken lines are on its inside', ...
    [doubleText '; broken line ' brokenText],'3B.05 and 3A.04; the lengths are Guidance',normalWidth,[4 6],10,30,none,{'Stripes_Painted_YellowDoubleSolidLeftSide','Stripes_Painted_YellowDoubleDashedRightSide'},yellow, ...
    [fcn_INTERNAL_line(-6+half,normalWidth,10,30,5,L) fcn_INTERNAL_line(6-half,normalWidth,10,30,5,L) ...
    fcn_INTERNAL_line(-6-half,normalWidth,Inf,0,0,L) fcn_INTERNAL_line(6+half,normalWidth,Inf,0,0,L)],threeLane,60)
    fcn_INTERNAL_entry('Double broken yellow','yellow','edges of a reversible lane, whose direction changes with the time of day', ...
    [doubleText '; ' brokenText],'3B.04 and 3A.04; the lengths are Guidance',normalWidth,[4 6],10,30,none,{'Stripes_Painted_YellowDoubleDashedLeftSide','Stripes_Painted_YellowDoubleDashedRightSide'},yellow, ...
    [fcn_INTERNAL_line(-6-half,normalWidth,10,30,5,L) fcn_INTERNAL_line(-6+half,normalWidth,10,30,5,L) ...
    fcn_INTERNAL_line(6-half,normalWidth,10,30,5,L) fcn_INTERNAL_line(6+half,normalWidth,10,30,5,L)],threeLane,60)

    %%%% White: traffic on the other side goes the same way, or the right edge
    fcn_INTERNAL_entry('Broken white','white','lane line; lane changes are allowed, with care', ...
    [normalText '; ' brokenText],'3B.06 and 3A.04; the lengths are Guidance',normalWidth,[4 6],10,30,none,{'Stripes_Painted_WhiteSingleDashed'},white, ...
    fcn_INTERNAL_line(0,normalWidth,10,30,5,L),oneWay,60)
    fcn_INTERNAL_entry('Solid white','white','lane line; lane changes are discouraged', ...
    normalText,'3B.06, Standard',normalWidth,[4 6],NaN,NaN,none,{'Stripes_Painted_WhiteSingleSolid'},white, ...
    fcn_INTERNAL_line(0,normalWidth,Inf,0,0,L),oneWay,60)
    fcn_INTERNAL_entry('Double solid white','white','lane line; lane changes are prohibited', ...
    doubleText,'3B.06, Standard; the space is Guidance',normalWidth,[4 6],NaN,NaN,none,{'Stripes_Painted_WhiteDoubleSolidLeftSide','Stripes_Painted_WhiteDoubleSolidRightSide'},white, ...
    [fcn_INTERNAL_line(-half,normalWidth,Inf,0,0,L) fcn_INTERNAL_line(half,normalWidth,Inf,0,0,L)],oneWay,60)
    fcn_INTERNAL_entry('White right edge line','white','right edge of the road', ...
    normalText,'3B.09, Standard',normalWidth,[4 6],NaN,NaN,none,{'Stripes_Painted_WhiteSingleSolid'},white, ...
    fcn_INTERNAL_line(12,normalWidth,Inf,0,0,L),oneWayNoRightEdge,60)
    fcn_INTERNAL_entry('Dotted white lane line','white','the lane on one side is an acceleration or deceleration lane: it will not continue', ...
    [normalText '; ' dottedText],'3B.07 and 3A.04; the lengths are Guidance',normalWidth,[4 6],3,9,none,{'Stripes_Painted_WhiteSingleDotted'},white, ...
    fcn_INTERNAL_line(0,normalWidth,3,9,5,L),oneWay,40)
    fcn_INTERNAL_entry('Wide dotted white','white','lane drop: this lane must exit or turn ahead', ...
    [wideText '; ' dottedText],'3B.07 and 3A.04; the lengths are Guidance',wideWidth,[8 Inf],3,9,none,{},white, ...
    fcn_INTERNAL_line(0,wideWidth,3,9,5,L),oneWay,40)
    fcn_INTERNAL_entry('Dotted extension','white','carries a line on through an intersection, a taper or a ramp area, in that line''s color', ...
    'As wide as the line it extends (drawn 6 inches); 2 ft painted, 2 to 6 ft gap (drawn 4)','3B.11 and 3A.04; the lengths are Guidance',normalWidth,[4 Inf],2,4,[2 6],{'Stripes_Painted_WhiteSingleDotted'},white, ...
    fcn_INTERNAL_line(0,normalWidth,2,4,5,L),oneWay,40)
    fcn_INTERNAL_entry('Wide solid white','white','a stronger solid line, such as beside a carpool or bus lane; crossing is discouraged', ...
    wideText,'3B.06 and 3E.02; the width is Standard',wideWidth,[8 Inf],NaN,NaN,none,{'Stripes_Painted_WhiteThickChannelizingLine'},white, ...
    fcn_INTERNAL_line(0,wideWidth,Inf,0,0,L),oneWay,60)
    fcn_INTERNAL_entry('Wide broken white','white','edge of a carpool or bus lane that may be entered here', ...
    [wideText '; ' brokenText],'3E.02 and 3A.04; the lengths are Guidance',wideWidth,[8 Inf],10,30,none,{},white, ...
    fcn_INTERNAL_line(0,wideWidth,10,30,5,L),oneWay,60)
    fcn_INTERNAL_gore('white',white,wideWidth,yellow,normalWidth)

    %%%% Across the road, and symbols
    fcn_INTERNAL_entry('Stop line','across','where to stop at a stop sign or signal', ...
    'Line 12 to 24 inches wide (drawn 24), across the lanes that must stop','3B.19, Guidance',24,[12 24],NaN,NaN,none,{'PaintedSymbolsWhite_HorizontalSolidStopLine'},white, ...
    {fcn_INTERNAL_box(1,11.75,14,16)},crossing,40)
    fcn_INTERNAL_entry('Yield line','across','where to yield; the triangles point at the driver', ...
    'Triangles 12 to 24 inches wide (drawn 24), 1.5 times as long, 3 to 12 inches apart (drawn 12)','3B.19, Guidance',24,[12 24],2,1,[0.25 1],{'PaintedSymbolsWhite_YieldTriangeSolid'},white, ...
    fcn_INTERNAL_triangles(0.6:3:9.6,2,3,14),crossing,40)
    fcn_INTERNAL_entry('Crosswalk, two lines','across','a place to walk across, at a stop sign, yield sign or signal', ...
    'Two lines, 6 to 24 inches wide (drawn 12); the crosswalk is at least 6 ft wide (drawn 10)','3C.03, Standard',12,[6 24],NaN,NaN,none,{'PaintedSymbolsWhite_CrossWalkHash'},white, ...
    {fcn_INTERNAL_box(-12,12,12,13), fcn_INTERNAL_box(-12,12,21,22)},crossing,40)
    fcn_INTERNAL_entry('Crosswalk, bars','across','a crosswalk that is easier to see', ...
    'Bars 12 to 24 inches wide (drawn 24), 12 to 60 inches apart (drawn 24), at most 2.5 bar widths','3C.06, Standard',24,[12 24],2,2,[1 5],{'PaintedSymbolsWhite_CrossWalkHash'},white, ...
    fcn_INTERNAL_bars(-11:4:9,2,12,22),crossing,40)
    fcn_INTERNAL_entry('Crosswalk, ladder','across','a crosswalk that is easier to see, with its limits marked', ...
    'Bars 12 to 24 inches wide (drawn 12), 12 to 60 inches apart (drawn 24), at most 2.5 bar widths; lines 6 to 24 inches (drawn 12)','3C.07, Standard',12,[12 24],1,2,[1 5],{'PaintedSymbolsWhite_CrossWalkHash'},white, ...
    [fcn_INTERNAL_bars(-11:3:10,1,13,21) {fcn_INTERNAL_box(-12,12,12,13), fcn_INTERNAL_box(-12,12,21,22)}],crossing,40)
    fcn_INTERNAL_entry('Crosswalk, bar pairs','across','a crosswalk that is easier to see, with less paint under the wheels', ...
    'Bars 8 to 12 inches wide (drawn 8), one bar width apart; pairs 24 to 60 inches apart (drawn 36), at most 2.5 pair widths','3C.08, Standard',8,[8 12],2,3,[2 5],{'PaintedSymbolsWhite_CrossWalkHash'},white, ...
    fcn_INTERNAL_bars(sort([-11:5:9, (-11:5:9)+16/12]),8/12,12,22),crossing,40)
    fcn_INTERNAL_entry('Carpool diamond','across','the lane is for carpools (high-occupancy vehicles)', ...
    'At least 2.5 ft wide and 12 ft long, drawn with lines at least 6 inches wide','3E.03, Standard',6,[6 Inf],NaN,NaN,none,{'PaintedSymbolsWhite_DiamondHOV'},white, ...
    fcn_INTERNAL_diamond(-6,14,2.5,12,0.5),carpoolRoad,40)
    ];
end % Ends fcn_INTERNAL_listMarkings

%% fcn_INTERNAL_entry
function marking = fcn_INTERNAL_entry(name, group, meaning, sizeText, source, widthInches, widthLimits, segmentFeet, gapFeet, gapLimits, menuEntries, color, polygons, road, viewLength)
% Puts one marking into the form the header describes
marking.Name = name;
marking.Group = group;
marking.Meaning = meaning;
marking.SizeText = sizeText;
marking.Source = ['MUTCD ' source];
marking.WidthInches = widthInches;
marking.WidthLimitsInches = widthLimits;
marking.SegmentFeet = segmentFeet;
marking.GapFeet = gapFeet;
marking.GapLimitsFeet = gapLimits;
marking.MenuEntries = menuEntries;
marking.Color = color;
marking.Polygons = polygons;
marking.Context = road.Context;
marking.Road = road.Road;
marking.Lanes = road.Lanes;
marking.ViewLength = viewLength;
end % Ends fcn_INTERNAL_entry

%% fcn_INTERNAL_box
function corners = fcn_INTERNAL_box(xLeft, xRight, yStart, yEnd)
% The four corners of a rectangle
corners = [xLeft yStart; xRight yStart; xRight yEnd; xLeft yEnd];
end % Ends fcn_INTERNAL_box

%% fcn_INTERNAL_line
function polygons = fcn_INTERNAL_line(xMiddle, widthInches, segmentFeet, gapFeet, yStart, yEnd)
% A line along the road, solid (segmentFeet is Inf) or in pieces
halfWidth = widthInches/12/2;
if isinf(segmentFeet)
    starts = yStart;
    segmentFeet = yEnd - yStart;
else
    starts = yStart:(segmentFeet+gapFeet):(yEnd-segmentFeet);
end
polygons = arrayfun(@(y) fcn_INTERNAL_box(xMiddle-halfWidth, xMiddle+halfWidth, y, y+segmentFeet), starts, 'UniformOutput', false);
end % Ends fcn_INTERNAL_line

%% fcn_INTERNAL_bars
function polygons = fcn_INTERNAL_bars(leftEdges, widthFeet, yStart, yEnd)
% Bars side by side across the road
polygons = arrayfun(@(x) fcn_INTERNAL_box(x, x+widthFeet, yStart, yEnd), leftEdges, 'UniformOutput', false);
end % Ends fcn_INTERNAL_bars

%% fcn_INTERNAL_triangles
function polygons = fcn_INTERNAL_triangles(leftEdges, baseFeet, heightFeet, yTip)
% Triangles side by side, each with its tip toward the driver
polygons = arrayfun(@(x) [x+baseFeet/2 yTip; x+baseFeet yTip+heightFeet; x yTip+heightFeet], leftEdges, 'UniformOutput', false);
end % Ends fcn_INTERNAL_triangles

%% fcn_INTERNAL_diamond
function polygons = fcn_INTERNAL_diamond(xMiddle, yStart, widthFeet, lengthFeet, lineFeet)
% The outline of a diamond, as four painted pieces, lineFeet wide
outer = [0 0; widthFeet/2 lengthFeet/2; 0 lengthFeet; -widthFeet/2 lengthFeet/2] + [xMiddle yStart];
middle = [xMiddle yStart+lengthFeet/2];
sideLength = norm([widthFeet lengthFeet]/2);
insideDistance = (widthFeet/2)*(lengthFeet/2)/sideLength; % from the middle to each side
inner = middle + (outer-middle)*(insideDistance-lineFeet)/insideDistance;
polygons = cell(1,4);
for ith_side = 1:4
    nextCorner = mod(ith_side,4)+1;
    polygons{ith_side} = [outer(ith_side,:); outer(nextCorner,:); inner(nextCorner,:); inner(ith_side,:)];
end
end % Ends fcn_INTERNAL_diamond

%% fcn_INTERNAL_paint
function paint = fcn_INTERNAL_paint(polygons, color)
% Other paint of a road, as a column of XY and Color
paint = reshape(struct('XY',polygons,'Color',color),[],1);
end % Ends fcn_INTERNAL_paint

%% fcn_INTERNAL_gore
function marking = fcn_INTERNAL_gore(group, white, wideWidth, yellow, normalWidth)
% The painted area where an exit ramp leaves: two wide lines that split, and
% chevrons between them that point at the driver
splitY = 12;     % where the two lines start to split
endY = 120;      % end of the road drawn
slope = 0.2;     % how fast the ramp leaves, feet sideways per foot along
w = wideWidth/12;
rampX = @(y) slope*(y-splitY); % the ramp side of the area
polygons = {fcn_INTERNAL_box(-w/2, w/2, 0, endY), ...
    [rampX(splitY)-w/2 splitY; rampX(splitY)+w/2 splitY; rampX(endY)+w/2 endY; rampX(endY)-w/2 endY]};
for tipY = (splitY+20):12:80
    tipX = rampX(tipY)/2;
    % Each arm leaves the tip at 45 degrees and ends at its line
    leftReach = tipX;
    rightReach = (rampX(tipY)-tipX)/(1-slope);
    thickness = w*sqrt(2); % along the road, so that the arm is w wide
    polygons{end+1} = [tipX tipY; tipX+rightReach tipY+rightReach; tipX+rightReach tipY+rightReach+thickness; ...
        tipX tipY+thickness; tipX-leftReach tipY+leftReach+thickness; tipX-leftReach tipY+leftReach]; %#ok<AGROW>
end
road.Road = [-14 0; 14 0; 14 splitY; 14+rampX(endY) endY; -14 endY];
road.Lanes = [-6 1; 6 1];
rampEdge = {[12-normalWidth/24 0; 12+normalWidth/24 0; 12+normalWidth/24 splitY; 12+normalWidth/24+rampX(endY) endY; 12-normalWidth/24+rampX(endY) endY; 12-normalWidth/24 splitY]};
road.Context = [fcn_INTERNAL_paint(fcn_INTERNAL_line(-12,normalWidth,Inf,0,0,endY),yellow); fcn_INTERNAL_paint(rampEdge,white)];
marking = fcn_INTERNAL_entry('Exit gore with chevrons',group,'the road splits: do not drive on the area between the lines', ...
    'Lines at least twice as wide as a normal one (drawn 12 inches); chevrons at least 12 inches wide at 45 mph or more, 8 below, at 30 to 45 degrees','3B.08 and 3B.25; the chevron sizes are Guidance', ...
    wideWidth,[8 Inf],NaN,NaN,[NaN NaN],{'Stripes_Painted_WhiteThickChannelizingLine','Stripes_Painted_WhiteNeutralChevronLine'},white,polygons,road,80);
end % Ends fcn_INTERNAL_gore
