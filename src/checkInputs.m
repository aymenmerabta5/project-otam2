function checkInputs(imagePath1, imagePath2, threshold)
% CHECKINPUTS Validate inputs for signature comparison
%
%   checkInputs(path1, path2, threshold) validates all inputs
%
%   Inputs:
%     imagePath1 - Path to first signature image (string/char)
%     imagePath2 - Path to second signature image (string/char)
%     threshold  - Match threshold (numeric, 0-100)
%
%   Throws error if validation fails
%
%   Example:
%     checkInputs('sig1.jpg', 'sig2.jpg', 75);

    % Validate image paths
    if nargin >= 1 && ~isempty(imagePath1)
        if ~ischar(imagePath1) && ~isstring(imagePath1)
            error('Image path 1 must be a string or character array');
        end
        
        % Check if file exists
        if exist(imagePath1, 'file') ~= 2
            error('Signature image 1 not found: %s', imagePath1);
        end
    end

    if nargin >= 2 && ~isempty(imagePath2)
        if ~ischar(imagePath2) && ~isstring(imagePath2)
            error('Image path 2 must be a string or character array');
        end
        
        % Check if file exists
        if exist(imagePath2, 'file') ~= 2
            error('Signature image 2 not found: %s', imagePath2);
        end
    end

    % Validate threshold
    if nargin >= 3 && ~isempty(threshold)
        if ~isnumeric(threshold) || ~isscalar(threshold)
            error('Threshold must be a numeric scalar');
        end
        
        if threshold < 0 || threshold > 100
            error('Threshold must be between 0 and 100, got %.2f', threshold);
        end
    end

end
