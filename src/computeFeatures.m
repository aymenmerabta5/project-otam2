function features = computeFeatures(binaryImg)
    % Get region properties (use the largest connected component)
    stats = regionprops(binaryImg, 'Area', 'Centroid', 'Eccentricity', ...
                        'Solidity', 'Orientation', 'Perimeter', 'Extent');

    % Handle empty image
    if isempty(stats)
        features.area = 0;
        features.centroid = [100, 100];
        features.eccentricity = 0;
        features.solidity = 0;
        features.orientation = 0;
        features.perimeter = 0;
        features.extent = 0;
        features.huMoments = zeros(1, 7);
        warning('Empty signature image - using default feature values');
        return;
    end

    % Use the largest region if multiple exist
    [~, maxIdx] = max([stats.Area]);
    stats = stats(maxIdx);

    % Extract basic features
    features.area = stats.Area;
    features.centroid = stats.Centroid;
    features.eccentricity = stats.Eccentricity;
    features.solidity = stats.Solidity;
    features.orientation = stats.Orientation;
    features.perimeter = stats.Perimeter;
    features.extent = stats.Extent;

    % Calculate Hu moments (7 rotation/scale invariant moments)
    features.huMoments = computeHuMoments(binaryImg);

end
