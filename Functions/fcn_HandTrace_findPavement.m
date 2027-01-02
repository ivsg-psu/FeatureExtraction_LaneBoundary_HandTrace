function [region, picture] = fcn_HandTrace_findPavement(clicks, options)
% fcn_HandTrace_findPavement
% From clicks on the pavement, finds the paved region around them in the
% satellite picture.
%
% Each click spreads over the picture to all connected places of similar
% color. "Similar" is a distance in hue and saturation (the H and S of HSV,
% taken as a point in a disk: the hue is the angle, the saturation is the
% radius). Brightness is left out, so that a shadow does not stop the spread.
% How similar is suggested from the colors right around the click.
%
% A yellow line stops the spread, so each lane needs its own click. The result
% is a proposal: a person has to compare it with the picture.
%
% FORMAT:
%
%       [region, picture] = fcn_HandTrace_findPavement(clicks, ...
%           (Around=around), (Picture=picture), (Radius=radius), ...
%           (MaxRadius=maxRadius), (FigNum=figNum))
%
% INPUTS:
%
%      clicks: places on the pavement, an N x 2 list of [latitude longitude]
%      in degrees
%
%     (OPTIONAL INPUTS, given as Name=Value pairs)
%
%      Around: a line the picture has to follow, M x 2, [latitude longitude],
%      such as the center line of the road. Default is [].
%
%      Picture: the picture to search, as this function gave it back in an
%      earlier call, so that it is not fetched again. Default is []: the
%      satellite picture of MATLAB's maps at zoom 20, 15 m around the clicks
%      and Around. This needs the internet.
%
%      Radius: how different a color may be, a distance in the disk of hue
%      and saturation; one number for all clicks. Default is []: suggested
%      for each click from the colors around it.
%
%      MaxRadius: the largest radius that may be suggested. Default is 0.10.
%
%      FigNum: the number of the figure to plot the region in. Default is []:
%      no plot. If set to -1, no plot, and the input checks are skipped.
%
% OUTPUTS:
%
%      region: a structure with the fields
%        Mask       - true where the picture shows pavement, one value per
%                     pixel of the picture
%        Outlines   - cell array: the outer edge of each piece, largest first,
%                     each N x 2, [latitude longitude]; pieces under 2 square
%                     meters are left out
%        Radius     - the radius used for each click, N x 1
%        IsLimited  - true for each click whose suggested radius was larger
%                     than MaxRadius: the colors around it are mixed, and a
%                     click on a plainer place is better
%        SquareMeters - the size of the region
%
%      picture: a structure with the fields Image (rows x columns x 3, uint8),
%      XLimits and YLimits (its edges in meters, in the Web Mercator
%      projection of the map), IsKnown (rows x columns, false where no picture
%      was fetched), and Credit (the names of the picture's owners)
%
% DEPENDENCIES:
%
%      Image Processing Toolbox; Mapping Toolbox, to fetch the picture
%
% EXAMPLES:
%
%       See the script:
%       script_test_fcn_HandTrace_findPavement for a full test suite.
%
% This function was written on 2027_01_01 by S. Brennan (drafted with Claude)
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.2 (2026-12-16)

% REVISION HISTORY:
%
% 2027_01_01 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - wrote the code, for fcn_HandTrace_labelArea; the color distance and the
%   % suggested radius are Sean's idea

% TO-DO:
%
% 2027_01_01 by Sean Brennan, sbrennan@psu.edu
% - try it on gravel, concrete, worn paint and deep shade


% Declare the inputs. This block only names the inputs and sets the
% option defaults. The real input checks are in the gated section below,
% which can be skipped with FigNum=-1 or with the
% MATLABFLAG_HANDTRACE_FLAG_CHECK_INPUTS environment variable.
arguments
    clicks
    options.Around = []       % More places the picture has to cover
    options.Picture = []      % [] to fetch it
    options.Radius = []       % [] to suggest one for each click
    options.MaxRadius = 0.10  % The largest radius that may be suggested
    options.FigNum = []       % Figure to plot in; [] for no plot, -1 to also skip the checks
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
        if ~isnumeric(clicks) || size(clicks,2)~=2 || isempty(clicks) || any(~isfinite(clicks(:))) || any(abs(clicks(:,1))>85)
            error('HandTrace:findPavement:badInput', 'The clicks must be one or more rows of [latitude longitude], in degrees.');
        end
        if ~isempty(options.Around) && (~isnumeric(options.Around) || size(options.Around,2)~=2 || any(~isfinite(options.Around(:))))
            error('HandTrace:findPavement:badOption', 'The Around option must be rows of [latitude longitude], in degrees.');
        end
        if ~isempty(options.Picture) && ~(isstruct(options.Picture) && all(isfield(options.Picture,{'Image','XLimits','YLimits','IsKnown'})))
            error('HandTrace:findPavement:badOption', 'The Picture option must be a picture that this function gave back.');
        end
        radii = {options.Radius, options.MaxRadius};
        for ith_radius = 1:2
            radius = radii{ith_radius};
            isLeftOut = ith_radius==1 && isempty(radius);
            if ~isLeftOut && (~isnumeric(radius) || ~isscalar(radius) || ~(radius>0 && radius<=2))
                error('HandTrace:findPavement:badOption', 'Radius and MaxRadius must each be one number above 0, and at most 2.');
            end
        end
    end
end

% Does user want to show the plots?
flag_do_plots = 0; % Default is to NOT show plots
if (0==flag_max_speed) && ~isempty(options.FigNum)
    flag_do_plots = 1;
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

picture = options.Picture;
if isempty(picture)
    picture = fcn_INTERNAL_fetchPicture(clicks, options.Around);
end
[numRows, numColumns, ~] = size(picture.Image);
metersPerPixel = diff(picture.XLimits)/numColumns*cosd(clicks(1,1));

% The clicks, in pixels
pixels = round(fcn_INTERNAL_toPixels(clicks,picture));
isOutside = pixels(:,1)<1 | pixels(:,1)>numColumns | pixels(:,2)<1 | pixels(:,2)>numRows;
isOutside(~isOutside) = ~picture.IsKnown(sub2ind([numRows numColumns],pixels(~isOutside,2),pixels(~isOutside,1)));
if any(isOutside)
    error('HandTrace:findPavement:outside', 'Click %.0f is outside the picture.', find(isOutside,1));
end

% Hue and saturation as a point in a disk, so that hue 0 and hue 1 (both red)
% are the same, and the hue of a gray place, which means little, counts little.
% A light blur takes out the grain of the picture.
hsv = rgb2hsv(im2single(picture.Image));
colors = cat(3,hsv(:,:,2).*cos(2*pi*hsv(:,:,1)), hsv(:,:,2).*sin(2*pi*hsv(:,:,1)));
sharpColors = imgaussfilt(colors,0.6);
colors = imgaussfilt(colors,1.5);

numClicks = size(clicks,1);
region.Mask = false(numRows,numColumns);
region.Outlines = {};
region.Radius = zeros(numClicks,1);
region.IsLimited = false(numClicks,1);
reach = max(round(1.1/metersPerPixel),2);   % the colors within about 1 m of the click
for ith_click = 1:numClicks
    column = pixels(ith_click,1); row = pixels(ith_click,2);
    around = colors(max(row-reach,1):min(row+reach,numRows), max(column-reach,1):min(column+reach,numColumns), :);
    around = reshape(around,[],2);
    center = median(around,1);
    radius = options.Radius;
    if isempty(radius)
        % Six times the usual distance from the middle color, plus a little; at
        % least 0.045, since pavement that is very even here is less so elsewhere
        radius = max(6*double(median(vecnorm(around-center,2,2)))+0.02,0.045);
        region.IsLimited(ith_click) = radius>options.MaxRadius;
        radius = min(radius,options.MaxRadius);
    end
    region.Radius(ith_click) = radius;

    % What is similar; thin bridges are cut before the connected part is taken
    isSimilar = vecnorm(colors-reshape(center,1,1,2),2,3)<radius & picture.IsKnown;
    isSimilar = imopen(isSimilar,strel('disk',2));
    if ~isSimilar(row,column)
        % The click itself is on a speck: start at the nearest similar place,
        % if there is one within about 1 m
        [~, nearest] = bwdist(isSimilar);
        if ~any(isSimilar(:)), continue, end
        [row, nearColumn] = ind2sub([numRows numColumns],double(nearest(row,column)));
        if norm([row nearColumn]-[pixels(ith_click,2) column])>reach, continue, end
        column = nearColumn;
    end
    found = bwselect(isSimilar,column,row,8);

    % The blur mixes the grass into the last few pixels of the pavement, so the
    % edge found lies about 0.25 m too far inside (measured on a made-up road).
    % Those pixels are taken back where the sharper colors are still similar.
    isSimilarSharp = vecnorm(sharpColors-reshape(center,1,1,2),2,3)<1.5*radius & picture.IsKnown;
    found = found | (imdilate(found,strel('disk',3)) & isSimilarSharp);
    region.Mask = region.Mask | found;
end

% Close the gaps a painted line or a speck leaves, up to about 1.5 m wide
region.Mask = imclose(region.Mask,strel('disk',max(round(0.8/metersPerPixel),1)));
region.SquareMeters = nnz(region.Mask)*metersPerPixel^2;

% The outer edges, largest piece first
outlines = bwboundaries(region.Mask,8,'noholes');
sizes = cellfun(@(outline) polyarea(outline(:,2),outline(:,1)),outlines)*metersPerPixel^2;
[sizes, order] = sort(sizes,'descend');
outlines = outlines(order(sizes>2));
for ith_outline = 1:numel(outlines)
    outline = outlines{ith_outline};
    step = max(1,round(0.3/metersPerPixel));   % a point about every 0.3 m is enough
    outline = outline([1:step:end-1 1],:);
    region.Outlines{ith_outline,1} = fcn_INTERNAL_toLatLon(outline(:,[2 1]),picture);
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

if flag_do_plots
    figHandle = figure(options.FigNum);
    clf(figHandle);
    pictureAxes = axes(figHandle);
    shade = 0.45*double(region.Mask);
    tinted = im2double(picture.Image).*(1-shade)+shade.*reshape([1 0.1 0.6],1,1,3);
    image(pictureAxes,tinted);
    axis(pictureAxes,'image','off');
    hold(pictureAxes,'on');
    plot(pictureAxes,pixels(:,1),pixels(:,2),'o','MarkerSize',7,'MarkerFaceColor',[1 1 0],'MarkerEdgeColor',[0 0 0]);
    title(pictureAxes,sprintf('Pavement found from %.0f click(s): %.0f square meters',numClicks,region.SquareMeters));
    if isfield(picture,'Credit') && ~isempty(picture.Credit)
        subtitle(pictureAxes,['Picture: ' picture.Credit],'Interpreter','none');
    end
end

if flag_do_debug
    fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end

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
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% fcn_INTERNAL_fetchPicture
function picture = fcn_INTERNAL_fetchPicture(clicks, around)
% The satellite picture at zoom 20, within 15 m of the clicks and of the line
% "around". Zoom 20 is the first level with the sharper picture: a pixel is
% about 0.11 m in the middle of the US.
%
% It is joined from small tiles, for a reason: for a large area, MATLAB's
% readBasemapImage gives a coarser zoom without saying so. Beside the test
% track, that other picture lies about 1 m to the side (measured 2027-01-01).
%
% Each tile comes with the names of the picture's owners printed in its lower
% right corner, which could hide the road. So each one is asked for a little
% taller, and the part with the text is left out. The names are kept in Credit.
pixelSize = 2*pi*6378137/(256*2^20);     % meters of the map (not of the ground)
tileSize = 512;                          % pixels
stretch = 1/cosd(clicks(1,1));           % meters of the map per meter on the ground

% The places to cover, at least one every 10 m along the line
places = clicks;
for ith_piece = 1:size(around,1)-1
    numSteps = ceil(norm(diff(around(ith_piece:ith_piece+1,:),1,1).*[1 1/stretch])*111320/10)+1;
    places = [places; around(ith_piece,:)+linspace(0,1,numSteps)'.*diff(around(ith_piece:ith_piece+1,:),1,1)]; %#ok<AGROW>
end
if size(around,1)==1
    places = [places; around];
end
mapPlaces = 6378137*[deg2rad(places(:,2)) asinh(tand(places(:,1)))];
margin = 15*stretch;
lowest = floor((min(mapPlaces,[],1)-margin)/pixelSize/tileSize);
highest = ceil((max(mapPlaces,[],1)+margin)/pixelSize/tileSize);
numTiles = highest-lowest;               % [to the east, to the north]
if any(numTiles*tileSize*pixelSize/stretch>600)
    error('HandTrace:findPavement:tooLarge', 'The places are more than about 500 m apart: too far for one picture. Work on a shorter piece.');
end

picture = struct('Image',zeros([fliplr(numTiles)*tileSize 3],'uint8'), ...
    'XLimits',[lowest(1) highest(1)]*tileSize*pixelSize, 'YLimits',[lowest(2) highest(2)]*tileSize*pixelSize, ...
    'IsKnown',false(fliplr(numTiles)*tileSize), 'Credit','');
textHeight = 64;                         % pixels
for ith_east = 1:numTiles(1)
    for ith_north = 1:numTiles(2)
        xLimits = (lowest(1)+ith_east+[-1 0])*tileSize*pixelSize;
        yLimits = (lowest(2)+ith_north+[-1 0])*tileSize*pixelSize;
        apart = max([xLimits(1)-mapPlaces(:,1), mapPlaces(:,1)-xLimits(2), yLimits(1)-mapPlaces(:,2), mapPlaces(:,2)-yLimits(2)],[],2);
        if all(apart>margin)
            continue   % no place is near this tile
        end
        % Ask for a hair less than the tile, so that no row of the next one comes along
        inside = [1 -1]*pixelSize/4;
        asked = yLimits+inside-[textHeight 0]*pixelSize;
        [tile, reference, credit] = readBasemapImage("satellite",atand(sinh(asked/6378137)),rad2deg((xLimits+inside)/6378137),20);
        gotSize = [diff(reference.XWorldLimits)/size(tile,2), diff(reference.YWorldLimits)/size(tile,1)];
        if any(abs(gotSize/pixelSize-1)>0.02)
            error('HandTrace:findPavement:coarsePicture', 'The map service has no picture at zoom 20 here.');
        end
        columns = round((reference.XWorldLimits(1)-picture.XLimits(1))/pixelSize)+(1:size(tile,2));
        rows = round((picture.YLimits(2)-reference.YWorldLimits(2))/pixelSize)+(1:size(tile,1));
        isText = (1:size(tile,1))>size(tile,1)-textHeight;
        isColumn = columns>=1 & columns<=size(picture.Image,2); isRow = rows>=1 & rows<=size(picture.Image,1) & ~isText;
        picture.Image(rows(isRow),columns(isColumn),:) = tile(isRow,isColumn,:);
        picture.IsKnown(rows(isRow),columns(isColumn)) = true;
        picture.Credit = char(join(string(credit),', '));
    end
end
end % Ends fcn_INTERNAL_fetchPicture

%% fcn_INTERNAL_toPixels
function pixels = fcn_INTERNAL_toPixels(latLon, picture)
% [latitude longitude] to [column row] of the picture (Web Mercator)
x = 6378137*deg2rad(latLon(:,2));
y = 6378137*asinh(tand(latLon(:,1)));
pixels = [(x-picture.XLimits(1))/diff(picture.XLimits)*size(picture.Image,2)+0.5, ...
    (picture.YLimits(2)-y)/diff(picture.YLimits)*size(picture.Image,1)+0.5];
end % Ends fcn_INTERNAL_toPixels

%% fcn_INTERNAL_toLatLon
function latLon = fcn_INTERNAL_toLatLon(pixels, picture)
% The way back: [column row] to [latitude longitude]
x = picture.XLimits(1)+(pixels(:,1)-0.5)/size(picture.Image,2)*diff(picture.XLimits);
y = picture.YLimits(2)-(pixels(:,2)-0.5)/size(picture.Image,1)*diff(picture.YLimits);
latLon = [atand(sinh(y/6378137)), rad2deg(x/6378137)];
end % Ends fcn_INTERNAL_toLatLon
