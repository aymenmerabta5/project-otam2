function hu = computeHuMoments(binaryImg)
    % Convert to double
    img = double(binaryImg);

    % Get image dimensions
    [x, y] = meshgrid(1:200, 1:200);

    % Calculate zeroth moment (total mass)
    m00 = sum(img(:));

    % Handle empty image
    if m00 == 0
        hu = zeros(1, 7);
        return;
    end

    % Calculate first moments
    m10 = sum(sum(x .* img));
    m01 = sum(sum(y .* img));

    % Calculate centroid
    xbar = m10 / m00;
    ybar = m01 / m00;

    % Calculate central moments (translation invariant)
    xc = x - xbar;
    yc = y - ybar;

    mu20 = sum(sum(xc.^2 .* img));
    mu02 = sum(sum(yc.^2 .* img));
    mu11 = sum(sum(xc .* yc .* img));
    mu30 = sum(sum(xc.^3 .* img));
    mu03 = sum(sum(yc.^3 .* img));
    mu21 = sum(sum(xc.^2 .* yc .* img));
    mu12 = sum(sum(xc .* yc.^2 .* img));

    % Normalize central moments (scale invariant)
    % Using gamma = (p + q) / 2 + 1 for mu_pq
    n20 = mu20 / (m00^2);
    n02 = mu02 / (m00^2);
    n11 = mu11 / (m00^2);
    n30 = mu30 / (m00^2.5);
    n03 = mu03 / (m00^2.5);
    n21 = mu21 / (m00^2.5);
    n12 = mu12 / (m00^2.5);

    % Calculate Hus 7 invariant moments
    hu = zeros(1, 7);

    % First moment: Sum of second-order moments
    hu(1) = n20 + n02;

    % Second moment: Difference of second-order moments
    hu(2) = (n20 - n02)^2 + 4*n11^2;

    % Third moment: Based on third-order moments
    hu(3) = (n30 - 3*n12)^2 + (3*n21 - n03)^2;

    % Fourth moment: Sum of third-order moments
    hu(4) = (n30 + n12)^2 + (n21 + n03)^2;

    % Fifth moment: Product of third-order combinations
    hu(5) = (n30 - 3*n12) * (n30 + n12) * ((n30 + n12)^2 - 3*(n21 + n03)^2) + ...
            (3*n21 - n03) * (n21 + n03) * (3*(n30 + n12)^2 - (n21 + n03)^2);

    % Sixth moment: Mixed second and third-order
    hu(6) = (n20 - n02) * ((n30 + n12)^2 - (n21 + n03)^2) + ...
            4*n11 * (n30 + n12) * (n21 + n03);

    % Seventh moment: Skew invariant (distinguishes mirror images)
    hu(7) = (3*n21 - n03) * (n30 + n12) * ((n30 + n12)^2 - 3*(n21 + n03)^2) - ...
            (n30 - 3*n12) * (n21 + n03) * (3*(n30 + n12)^2 - (n21 + n03)^2);

end
