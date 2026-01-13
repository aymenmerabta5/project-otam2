function [binary, skeleton] = prepareSignature(img, config)
% PREPARESIGNATURE Preprocess signature image for feature extraction
%
%   [binary, skeleton] = prepareSignature(img, config)
%
%   Inputs:
%     img    - Input image (RGB or grayscale)
%     config - Configuration struct with imageSize and noiseThreshold
%
%   Outputs:
%     binary   - Preprocessed binary image (logical)
%     skeleton - Skeletonized version of signature (logical)
%
%   Processing steps:
%     1. Convert to grayscale if needed
%     2. Binarize using Otsu's method
%     3. Invert if necessary (ensure signature is white)
%     4. Resize to standard size
%     5. Remove noise (small objects)
%     6. Fill holes
%     7. Skeletonize to 1-pixel width
%
%   Example:
%     [bin, skel] = prepareSignature(img, config);

    % Validate input image
    if isempty(img)
        error('Input image is empty');
    end
    
    if ~isnumeric(img) && ~islogical(img)
        error('Input image must be numeric or logical array');
    end

    % Convert to grayscale if RGB
    try
        if size(img, 3) == 3
            gray = rgb2gray(img);
        else
            gray = img;
        end
    catch ME
        error('Failed to convert image to grayscale: %s', ME.message);
    end

    % Binarization using Otsu's method
    try
        binary = imbinarize(gray);
    catch ME
        error('Binarization failed: %s', ME.message);
    end

    % Invert if signature is darker than background
    % (ensures signature pixels are white/1)
    if mean(binary(:)) > 0.5
        binary = ~binary;
    end

    % Size normalization
    try
        binary = imresize(binary, config.imageSize);
    catch ME
        error('Image resizing failed: %s', ME.message);
    end

    % Noise removal - remove small objects
    try
        binary = bwareaopen(binary, config.noiseThreshold);
    catch ME
        warning('Noise removal failed: %s. Continuing with original image.', ME.message);
    end

    % Fill small holes
    try
        binary = imfill(binary, 'holes');
    catch ME
        warning('Hole filling failed: %s. Continuing without hole filling.', ME.message);
    end

    % Skeletonization - reduce to 1-pixel wide strokes
    try
        skeleton = bwmorph(binary, 'skel', Inf);
    catch ME
        error('Skeletonization failed: %s', ME.message);
    end

end
