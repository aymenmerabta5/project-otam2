function config = getConfig(matchThreshold)
% GETCONFIG Get configuration parameters for signature verification
%
%   config = getConfig() returns default configuration
%   config = getConfig(threshold) returns config with custom match threshold
%
%   Returns a struct with:
%     - imageSize: Target image dimensions [height, width]
%     - noiseThreshold: Minimum pixel area to keep (noise removal)
%     - matchThreshold: Similarity threshold for match decision (0-100)
%     - weights: Struct with feature weights (must sum to 1.0)
%
%   Example:
%     cfg = getConfig();              % Default config
%     cfg = getConfig(75);            % Custom threshold
%     cfg.imageSize = [300 300];   % Modify image size

    % Default match threshold if not provided
    if nargin < 1 || isempty(matchThreshold)
        matchThreshold = 70;  % Default similarity threshold (%)
    end

    % Validate threshold range
    if matchThreshold < 0 || matchThreshold > 100
        error('Match threshold must be between 0 and 100');
    end

    % Build configuration structure
    config = struct(...
        'imageSize', [200 200], ...      % Normalized image size [height, width]
        'noiseThreshold', 50, ...        % Minimum pixel area to keep (noise removal)
        'matchThreshold', matchThreshold, ... % Similarity threshold for match decision
        'weights', struct(...            % Feature weights (must sum to 1.0)
            'huMoments', 0.50, ...       % Hu moments weight (most important)
            'area', 0.15, ...            % Area weight
            'eccentricity', 0.10, ...    % Eccentricity weight
            'solidity', 0.10, ...        % Solidity weight
            'orientation', 0.10, ...     % Orientation weight
            'centroid', 0.05 ...         % Centroid weight (least important)
        ) ...
    );

    % Validate that weights sum to 1.0
    weightSum = config.weights.huMoments + config.weights.area + ...
                config.weights.eccentricity + config.weights.solidity + ...
                config.weights.orientation + config.weights.centroid;
    
    if abs(weightSum - 1.0) > 1e-6
        warning('Feature weights do not sum to 1.0 (sum = %.6f)', weightSum);
    end

end
