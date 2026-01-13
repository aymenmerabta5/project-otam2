function img = readSignature(imagePath)
% READSIGNATURE Load and validate a signature image from file
%
%   img = readSignature(imagePath)
%
%   Input:
%     imagePath - Path to image file (string or char)
%
%   Output:
%     img - Loaded image matrix (RGB or grayscale)
%
%   Validates:
%     - File existence
%     - Successful image read
%     - Non-empty image data
%
%   Throws error if validation fails
%
%   Example:
%     img = readSignature('signature.jpg');

    % Validate input path
    if isempty(imagePath)
        error('Image path cannot be empty');
    end
    
    if ~ischar(imagePath) && ~isstring(imagePath)
        error('Image path must be a string or character array');
    end

    % Check if file exists (compatible with older MATLAB versions)
    if exist(imagePath, 'file') ~= 2
        error('Signature image not found: %s', imagePath);
    end

    % Load image with enhanced error handling
    try
        img = imread(imagePath);
    catch ME
        % Provide more specific error messages
        if contains(ME.message, 'Unable')
            error('Unable to read image file. File may be corrupted or in unsupported format: %s', imagePath);
        else
            error('Failed to read image %s: %s', imagePath, ME.message);
        end
    end

    % Validate image data
    if isempty(img)
        error('Image is empty after loading: %s', imagePath);
    end
    
    % Check image dimensions
    if numel(size(img)) < 2
        error('Invalid image dimensions: %s', imagePath);
    end

end
