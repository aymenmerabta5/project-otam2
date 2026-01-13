function [similarity, featureSimilarities] = evaluateSimilarity(features1, features2, config)
    weights = config.weights;
    imageSize = config.imageSize;

    % Calculate Hu moments similarity (using log scale)
    huSim = calculateHuSimilarity(features1.huMoments, features2.huMoments);

    % Area similarity (ratio-based)
    maxArea = max(features1.area, features2.area);
    if maxArea > 0
        areaSim = 1 - abs(features1.area - features2.area) / maxArea;
    else
        areaSim = 1;
    end

    % Eccentricity similarity (0-1 range, so direct difference)
    eccSim = 1 - abs(features1.eccentricity - features2.eccentricity);

    % Solidity similarity (0-1 range)
    solSim = 1 - abs(features1.solidity - features2.solidity);

    % Orientation similarity (normalized by max possible difference)
    orientSim = 1 - abs(features1.orientation - features2.orientation) / 180;

    % Centroid similarity (normalized by image diagonal)
    centroidDist = sqrt(sum((features1.centroid - features2.centroid).^2));
    maxDist = sqrt(imageSize(1)^2 + imageSize(2)^2);
    centSim = 1 - centroidDist / maxDist;

    % Store individual similarities
    featureSimilarities = struct(...
        'huMoments', huSim, ...
        'area', areaSim, ...
        'eccentricity', eccSim, ...
        'solidity', solSim, ...
        'orientation', orientSim, ...
        'centroid', centSim ...
    );

    % Calculate weighted combination
    similarity = 100 * (...
        weights.huMoments * huSim + ...
        weights.area * areaSim + ...
        weights.eccentricity * eccSim + ...
        weights.solidity * solSim + ...
        weights.orientation * orientSim + ...
        weights.centroid * centSim ...
    );

    % Clamp to valid range
    similarity = max(0, min(100, similarity));

end

%% Helper function for Hu moment similarity
function similarity = calculateHuSimilarity(hu1, hu2)
    % Apply log transform (with sign preservation) for better scale handling
    logHu1 = sign(hu1) .* log10(abs(hu1) + 1e-10);
    logHu2 = sign(hu2) .* log10(abs(hu2) + 1e-10);

    % Calculate normalized difference
    diff = abs(logHu1 - logHu2);
    maxVal = max(abs(logHu1), abs(logHu2)) + 1e-10;

    % Weight first moments more heavily (more stable)
    momentWeights = [1, 1, 0.8, 0.8, 0.6, 0.6, 0.4];
    normalizedDiff = sum(momentWeights .* (diff ./ maxVal)) / sum(momentWeights);

    % Convert to similarity (0-1)
    similarity = max(0, 1 - normalizedDiff);
end
