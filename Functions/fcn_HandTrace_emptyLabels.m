function emptyPart = fcn_HandTrace_emptyLabels(options)
% fcn_HandTrace_emptyLabels
% Gives an empty set of labels, or one empty part of it, ready to be filled.
%
% This function is the one place that says what a saved set of labels looks
% like. fcn_HandTrace_labelArea fills it and saves it.
%
% FORMAT:
%
%       emptyPart = fcn_HandTrace_emptyLabels((Part=part), (FigNum=figNum))
%
% INPUTS:
%
%     (OPTIONAL INPUTS, given as Name=Value pairs)
%
%      Part: which part to give. Default is 'labels': the whole set. The
%      others are 'road', 'junction', 'step' and 'item'.
%
%      FigNum: nothing is plotted. If set to -1, the input checks are
%      skipped. Default is [].
%
% OUTPUTS:
%
%      emptyPart: a structure. The whole set has the layers of ASAM OpenDRIVE
%      (roads hold lanes, paint and objects) below the steps for the area:
%
%        labels.Version             - of this form; now 1
%        labels.Area.Outline        - step: the area, as polygons
%        labels.Area.InOut          - step: arrows where vehicles come in or go
%                                     out; polygons where they can or cannot go
%        labels.Area.Paths          - step: the paths vehicles take
%        labels.Area.Split          - step: the paths are split into roads
%        labels.Road(k).Name
%        labels.Road(k).Lanes       - step: the center line first, with how many
%                                     lanes; then the edges of the pavement,
%                                     if they were found
%        labels.Road(k).Paint       - step: painted lines
%        labels.Road(k).Objects     - step: signs, poles, fences, ...; Type is
%                                     the group, Settings.Kind the kind
%                                     (fcn_HandTrace_objectKinds)
%        labels.Junction(k).Name
%        labels.Junction(k).LatLon  - where it is, [latitude longitude]
%        labels.Junction(k).Connections - step: which lanes meet which
%
%      Each step has two fields:
%
%        Answer - 'notLooked'  nobody has looked yet
%                 'started'    some items are there, more may follow
%                 'present'    done: everything there is labeled
%                 'none'       looked, and there is nothing
%                 'cannotSee'  looked, and it cannot be seen in the picture
%                 'checkAgain' done, but something it depends on was changed
%        Items  - a structure array, one entry per label:
%                 Type     - what it is, such as 'Double solid yellow'
%                 LatLon   - its points, N x 2, [latitude longitude], degrees
%                 Settings - a structure with more values, such as LaneWidth
%                 MadeBy   - 'hand', 'helper' or 'helper, corrected' (by a
%                            person)
%                 Checked  - false until a person accepts what a helper made
%                 Author, Date, Picture - who made it, when (local time), and
%                            from which map picture
%
% DEPENDENCIES:
%
%      (none)
%
% EXAMPLES:
%
%       See the script:
%       script_test_fcn_HandTrace_emptyLabels for a full test suite.
%
% This function was written on 2027_01_01 by S. Brennan (drafted with Claude)
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.2 (2026-12-16)

% REVISION HISTORY:
%
% 2027_01_01 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - wrote the code, for fcn_HandTrace_labelArea

% TO-DO:
%
% 2027_01_01 by Sean Brennan, sbrennan@psu.edu
% - dated layers, such as a work zone
% - vehicle classes that cannot follow a marking or a path


% Declare the inputs. This block only names the inputs and sets the
% option defaults. The real input checks are in the gated section below,
% which can be skipped with FigNum=-1 or with the
% MATLABFLAG_HANDTRACE_FLAG_CHECK_INPUTS environment variable.
arguments
    options.Part = 'labels'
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
        % The option names are checked by the arguments block above
        if ~(ischar(options.Part) || isstring(options.Part)) || ~any(strcmp(options.Part,{'labels','road','junction','step','item'}))
            error('HandTrace:emptyLabels:badOption', 'Part must be ''labels'', ''road'', ''junction'', ''step'' or ''item''.');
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

% One label
item = struct('Type','', 'LatLon',zeros(0,2), 'Settings',struct(), ...
    'MadeBy','hand', 'Checked',true, 'Author','', 'Date','', 'Picture','');

% One step: no labels yet, and nobody has looked
step = struct('Answer','notLooked', 'Items',repmat(item,0,1));

road = struct('Name','', 'Lanes',step, 'Paint',step, 'Objects',step);
junction = struct('Name','', 'LatLon',[NaN NaN], 'Connections',step);

switch char(options.Part)
    case 'item'
        emptyPart = item;
    case 'step'
        emptyPart = step;
    case 'road'
        emptyPart = road;
    case 'junction'
        emptyPart = junction;
    otherwise
        emptyPart = struct('Version',1, ...
            'Area',struct('Outline',step, 'InOut',step, 'Paths',step, 'Split',step), ...
            'Road',repmat(road,0,1), 'Junction',repmat(junction,0,1));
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

% Nothing to plot: the labels are empty

if flag_do_debug
    fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end

end % Ends main function
