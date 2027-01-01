function [boxes, missing, missingBox] = fcn_HandTrace_labelStatus(labels, options)
% fcn_HandTrace_labelStatus
% Says for each step of a set of labels whether it is done, open or locked.
%
% A step is locked until the steps it needs have an answer: a road's paint
% needs its lanes, for example. Any answer counts, also "nothing there" and
% "cannot see". "Check" is not a step here: it is the list "missing", and it
% can be looked at any time.
%
% FORMAT:
%
%       [boxes, missing, missingBox] = fcn_HandTrace_labelStatus(labels, ...
%           (FigNum=figNum))
%
% INPUTS:
%
%      labels: a set of labels, as fcn_HandTrace_emptyLabels describes it
%
%     (OPTIONAL INPUTS, given as Name=Value pairs)
%
%      FigNum: nothing is plotted. If set to -1, the input checks are
%      skipped. Default is [].
%
% OUTPUTS:
%
%      boxes: a structure array, one entry per step, with the fields
%        Kind   - 'Area', 'Road' or 'Junction'
%        Index  - which road or junction; 1 for the area
%        Name   - of the road or junction; 'Whole area' for the area
%        Step   - the field name of the step, such as 'Paint'
%        State  - 'done', 'none', 'unseen', 'again' (check again),
%                 'started', 'open' or 'locked'
%
%      missing: a cell array of texts, one for each thing that still needs
%      a look: steps without an answer, steps to check again, and what a
%      helper made that nobody has accepted
%
%      missingBox: for each text in missing, which entry of boxes it is about
%
% DEPENDENCIES:
%
%      (none)
%
% EXAMPLES:
%
%       See the script:
%       script_test_fcn_HandTrace_labelStatus for a full test suite.
%
% This function was written on 2027_01_01 by S. Brennan (drafted with Claude)
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.2 (2026-12-16)

% REVISION HISTORY:
%
% 2027_01_01 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - wrote the code, for fcn_HandTrace_labelArea
% - added missingBox, so that a click on what is missing can open its step

% TO-DO:
%
% 2027_01_01 by Sean Brennan, sbrennan@psu.edu
% - list paint that some vehicles cannot follow


% Declare the inputs. This block only names the inputs and sets the
% option defaults. The real input checks are in the gated section below,
% which can be skipped with FigNum=-1 or with the
% MATLABFLAG_HANDTRACE_FLAG_CHECK_INPUTS environment variable.
arguments
    labels
    options.FigNum = []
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
        if ~isstruct(labels) || ~isscalar(labels) || ~all(isfield(labels,{'Version','Area','Road','Junction'}))
            error('HandTrace:labelStatus:badInput', 'labels must be a set of labels made by fcn_HandTrace_emptyLabels or fcn_HandTrace_labelArea.');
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

boxes = repmat(struct('Kind','','Index',0,'Name','','Step','','State',''),0,1);
missing = {};
missingBox = zeros(0,1);

% The steps of the area: each needs the one before it
isReady = true;
areaSteps = {'Outline','InOut','Paths','Split'};
for ith_step = 1:numel(areaSteps)
    fcn_INTERNAL_addStep('Area',1,'Whole area',areaSteps{ith_step},labels.Area.(areaSteps{ith_step}),isReady);
    isReady = fcn_INTERNAL_hasAnswer(labels.Area.(areaSteps{ith_step}));
end

% The steps of each road: paint and objects need the lanes
allLanesKnown = numel(labels.Road)>=2;
for ith_road = 1:numel(labels.Road)
    road = labels.Road(ith_road);
    lanesKnown = fcn_INTERNAL_hasAnswer(road.Lanes);
    allLanesKnown = allLanesKnown && lanesKnown;
    fcn_INTERNAL_addStep('Road',ith_road,road.Name,'Lanes',road.Lanes,true);
    fcn_INTERNAL_addStep('Road',ith_road,road.Name,'Paint',road.Paint,lanesKnown);
    fcn_INTERNAL_addStep('Road',ith_road,road.Name,'Objects',road.Objects,lanesKnown);
end

% Each junction needs the lanes of the roads
for ith_junction = 1:numel(labels.Junction)
    junction = labels.Junction(ith_junction);
    fcn_INTERNAL_addStep('Junction',ith_junction,junction.Name,'Connections',junction.Connections,allLanesKnown);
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

% Nothing to plot: fcn_HandTrace_labelArea shows the boxes

if flag_do_debug
    fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end

    % Adds one box, and what it is missing (nested: it extends both outputs)
    function fcn_INTERNAL_addStep(kind, index, name, stepName, step, isOpen)
        [state, note] = fcn_INTERNAL_stepState(step, isOpen);
        boxes(end+1,1) = struct('Kind',kind,'Index',index,'Name',name,'Step',stepName,'State',state);
        if ~isempty(note)
            missing{end+1,1} = sprintf('%s, %s: %s', name, lower(fcn_INTERNAL_stepWords(stepName)), note);
            missingBox(end+1,1) = numel(boxes);
        end
        numUnchecked = sum(~[step.Items.Checked]);
        if numUnchecked>0
            missing{end+1,1} = sprintf('%s, %s: %.0f made by a helper, not accepted yet', name, lower(fcn_INTERNAL_stepWords(stepName)), numUnchecked);
            missingBox(end+1,1) = numel(boxes);
        end
    end % Ends fcn_INTERNAL_addStep

end % Ends main function

%% Functions follow
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   ______                _   _
%  |  ____|              | | (_)
%  | |__ _   _ _ __   ___| |_ _  ___  _ __  ___
%  |  __| | | | '_ \ / __| __| |/ _ \| '_ \/ __|
%  | |  | |_| | | | | (__| |_| | (_) | | | \__ \
%  |_|   \__,_|_| |_|\___|\__|_|\___/|_| |_|___/
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Functions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% fcn_INTERNAL_hasAnswer
function hasAnswer = fcn_INTERNAL_hasAnswer(step)
% A step that has to be checked again still has its answer: nothing locks
hasAnswer = any(strcmp(step.Answer,{'present','none','cannotSee','checkAgain'}));
end % Ends fcn_INTERNAL_hasAnswer

%% fcn_INTERNAL_stepState
function [state, note] = fcn_INTERNAL_stepState(step, isOpen)
note = '';
switch step.Answer
    case 'present'
        state = 'done';
    case 'none'
        state = 'none';
    case 'cannotSee'
        state = 'unseen';
    case 'checkAgain'
        state = 'again'; note = 'check again, something before it was changed';
    case 'started'
        state = 'started'; note = 'started, not finished';
    otherwise
        state = 'open'; note = 'nobody has looked yet';
        if ~isOpen
            state = 'locked';
        end
end
end % Ends fcn_INTERNAL_stepState

%% fcn_INTERNAL_stepWords
function words = fcn_INTERNAL_stepWords(stepName)
% The step names as a person reads them
switch stepName
    case 'InOut'
        words = 'In and out';
    case 'Split'
        words = 'Roads';
    otherwise
        words = stepName;
end
end % Ends fcn_INTERNAL_stepWords
