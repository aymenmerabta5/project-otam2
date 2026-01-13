function [decision, similarity, features1, features2] = verifySignatures(path1, path2, threshold)
% VERIFYSIGNATURES Compare two signature images and determine if they match
%
%   [decision, similarity, features1, features2] = verifySignatures(path1, path2, threshold)
%
%   Inputs:
%     path1     - Path to first signature image (string, optional)
%     path2     - Path to second signature image (string, optional)
%     threshold - Similarity threshold for match (0-100, default: 70)
%
%   Outputs:
%     decision   - 'MATCH' or 'NO MATCH' (string)
%     similarity - Overall similarity score (0-100, double)
%     features1  - Extracted features from first signature (struct)
%     features2  - Extracted features from second signature (struct)
%
%   Example:
%     [result, score] = verifySignatures('sig1.jpg', 'sig2.jpg', 75);
%     [result, score] = verifySignatures();  % Uses default test images

    %% Default arguments
    if nargin < 1 || isempty(path1)
        path1 = 'signature1.jpg';
    end
    if nargin < 2 || isempty(path2)
        path2 = 'signature2.jpg';
    end
    if nargin < 3 || isempty(threshold)
        threshold = 70;  % Default match threshold (%)
    end

    %% Input validation
    try
        checkInputs(path1, path2, threshold);
    catch ME
        error('Input validation failed: %s', ME.message);
    end

    %% Configuration
    % Get configuration from centralized config function
    config = getConfig(threshold);

    %% Step 1: Load Images
    fprintf('Loading signatures...\n');
    try
        img1 = readSignature(path1);
        img2 = readSignature(path2);
    catch ME
        error('Failed to load signature images: %s', ME.message);
    end

    %% Step 2: Preprocessing
    fprintf('Preprocessing images...\n');
    try
        [binary1, skeleton1] = prepareSignature(img1, config);
        [binary2, skeleton2] = prepareSignature(img2, config);
    catch ME
        error('Preprocessing failed: %s', ME.message);
    end

    %% Step 3: Feature Extraction
    fprintf('Extracting features...\n');
    try
        features1 = computeFeatures(binary1);
        features2 = computeFeatures(binary2);
    catch ME
        error('Feature extraction failed: %s', ME.message);
    end

    %% Step 4: Calculate Similarity
    fprintf('Calculating similarity...\n');
    try
        [similarity, featureSimilarities] = evaluateSimilarity(features1, features2, config);
    catch ME
        error('Similarity calculation failed: %s', ME.message);
    end

    %% Step 5: Make Decision
    if similarity >= config.matchThreshold
        decision = 'MATCH';
    else
        decision = 'NO MATCH';
    end

    %% Step 6: Display Results
    showResults(decision, similarity, featureSimilarities, config.matchThreshold);

    %% Step 7: Visualization
    try
        plotComparison(binary1, binary2, skeleton1, skeleton2, ...
                            decision, similarity, featureSimilarities, config.matchThreshold);
    catch ME
        warning('Visualization failed: %s', ME.message);
    end

end
