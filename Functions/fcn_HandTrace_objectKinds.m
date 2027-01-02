function kinds = fcn_HandTrace_objectKinds(options)
% fcn_HandTrace_objectKinds
% The kinds of objects that can be labeled beside a road, in groups, with what
% matters about them to a vehicle.
%
% This function is the one place that lists them (see EDIT HERE). In a saved
% label of an object, Type is the group, and Settings.Kind is the kind: a name
% from this list, or any text a person typed for "Other".
%
% FORMAT:
%
%       kinds = fcn_HandTrace_objectKinds((Group=group), (FigNum=figNum))
%
% INPUTS:
%
%     (OPTIONAL INPUTS, given as Name=Value pairs)
%
%      Group: gives only the kinds of this group, such as 'Fence'. Default is
%      '': all of them.
%
%      FigNum: nothing is plotted. If set to -1, the input checks are
%      skipped. Default is [].
%
% OUTPUTS:
%
%      kinds: a structure array, one entry per kind, with the fields
%        Group  - 'Sign', 'Pole', 'Fence', ...
%        Kind   - 'Welded wire', 'Chain-link', ...; each group begins with
%                 'Kind not known' and ends with 'Other'
%        View   - can a camera see through it? 'open', 'partly' or 'blocked';
%                 '' where nobody has said yet
%        CrashHazard - how bad it is to hit it: 'severe' (can kill) or
%                 'serious' (usually does not kill); '' where nobody has said
%        Source - where View and CrashHazard come from
%
% DEPENDENCIES:
%
%      (none)
%
% EXAMPLES:
%
%       See the script:
%       script_test_fcn_HandTrace_objectKinds for a full test suite.
%
% This function was written on 2027_01_01 by S. Brennan (drafted with Claude)
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.2 (2026-12-16)

% REVISION HISTORY:
%
% 2027_01_01 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - wrote the code, for fcn_HandTrace_labelArea: fences by type, since they
%   % change what cameras and LIDAR see; poles by type, since some kill

% TO-DO:
%
% 2027_01_01 by Sean Brennan, sbrennan@psu.edu
% - how strongly each kind returns LIDAR
% - crash hazards of the other kinds, from a source that can be cited


% Declare the inputs. This block only names the inputs and sets the
% option defaults. The real input checks are in the gated section below,
% which can be skipped with FigNum=-1 or with the
% MATLABFLAG_HANDTRACE_FLAG_CHECK_INPUTS environment variable.
arguments
    options.Group = ''        % '' for all groups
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
        if ~(ischar(options.Group) || (isstring(options.Group) && isscalar(options.Group)))
            error('HandTrace:objectKinds:badOption', 'The Group option must be a text, such as ''Fence''.');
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

% Every kind but 'Kind not known' and 'Other', which each group gets below.
% (EDIT HERE)
%    Group, kind, view, crash hazard, source
words = 'View: Claude''s estimate (E), from the descriptions in the list Sean gave, 2027-01-01';
sean = 'Crash hazard: Sean Brennan, 2027-01-01';
list = {
    'Sign',          'Stop',                          '',        '',        ''
    'Sign',          'Yield',                         '',        '',        ''
    'Sign',          'Speed limit',                   '',        '',        ''
    'Sign',          'Warning',                       '',        '',        ''
    'Sign',          'Guide or street name',          '',        '',        ''
    'Pole',          'Telephone or utility pole',     '',        'severe',  sean
    'Pole',          'Fence post',                    '',        'serious', sean
    'Pole',          'Light pole',                    '',        '',        ''
    'Pole',          'Sign post',                     '',        '',        ''
    'Pole',          'Bollard',                       '',        '',        ''
    'Pole',          'Mailbox',                       '',        '',        ''
    'Fence',         'Welded wire or hog wire',       'open',    '',        words
    'Fence',         'Chain-link',                    'open',    '',        words
    'Fence',         'Split-rail',                    'open',    '',        words
    'Fence',         'Paddock or four-board',         'open',    '',        words
    'Fence',         'Wrought iron or aluminum',      'open',    '',        words
    'Fence',         'Picket',                        'partly',  '',        words
    'Fence',         'Shadowbox',                     'partly',  '',        words
    'Fence',         'Horizontal slat',               'partly',  '',        words
    'Fence',         'Louvered',                      'blocked', '',        words
    'Fence',         'Semi-private',                  'partly',  '',        words
    'Fence',         'Board-on-board',                'blocked', '',        words
    'Fence',         'Stockade',                      'blocked', '',        words
    'Fence',         'Dog-ear',                       'blocked', '',        words
    'Fence',         'Lattice-top',                   'blocked', '',        words
    'Fence',         'Scalloped or arched',           '',        '',        ''
    'Fence',         'Private (any solid panel)',     'blocked', '',        words
    'Barrier',       'Guardrail',                     '',        '',        ''
    'Barrier',       'Concrete barrier',              '',        '',        ''
    'Barrier',       'Cable barrier',                 '',        '',        ''
    'Barrier',       'Wall',                          '',        '',        ''
    'Traffic light', '',                              '',        '',        ''
    'Driveway',      '',                              '',        '',        ''
    'Curb',          '',                              '',        '',        ''
    'Tree',          'Single tree',                   '',        '',        ''
    'Tree',          'Row of trees or hedge',         '',        '',        ''
    'Tree',          'Bush',                          '',        '',        ''
    'Building',      '',                              '',        '',        ''};
% A group with an empty kind has no kinds of its own yet.

kinds = cell2struct(cell(0,5),{'Group','Kind','View','CrashHazard','Source'},2);
groups = unique(list(:,1),'stable');
for ith_group = 1:numel(groups)
    rows = list(strcmp(list(:,1),groups{ith_group}) & ~strcmp(list(:,2),''),:);
    rows = [{groups{ith_group},'Kind not known','','',''}; rows; {groups{ith_group},'Other','','',''}]; %#ok<AGROW>
    kinds = [kinds; cell2struct(rows,{'Group','Kind','View','CrashHazard','Source'},2)]; %#ok<AGROW>
end
% Things that fit no group: a person types what it is
kinds(end+1,1) = struct('Group','Other','Kind','Other','View','','CrashHazard','','Source','');

if ~isempty(char(options.Group))
    isWanted = strcmp({kinds.Group},options.Group);
    if ~any(isWanted)
        error('HandTrace:objectKinds:noGroup', 'There is no group "%s". The groups are: %s.', char(options.Group), strjoin(unique({kinds.Group},'stable'),', '));
    end
    kinds = kinds(isWanted);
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

% Nothing to plot: a list of names

if flag_do_debug
    fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end

end % Ends main function
