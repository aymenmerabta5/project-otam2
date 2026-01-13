function plotComparison(binary1, binary2, skeleton1, skeleton2, ...
                              decision, similarity, featureSimilarities, threshold)
% PLOTCOMPARISON Create enhanced visual comparison figure
%
%   plotComparison(binary1, binary2, skeleton1, skeleton2, ...
%                       decision, similarity, featureSimilarities, threshold)
%
%   Inputs:
%     binary1, binary2     - Binary signature images (logical matrices)
%     skeleton1, skeleton2 - Skeletonized signatures (logical matrices)
%     decision             - 'MATCH' or 'NO MATCH' (string)
%     similarity           - Overall similarity score (0-100, double)
%     featureSimilarities  - Struct with individual feature similarities
%     threshold            - Match threshold used (0-100, double)
%
%   Creates a comprehensive visualization with:
%     - Side-by-side binary and skeleton views
%     - Overlay comparison view
%     - Feature similarity bar chart
%     - Color-coded decision panel
%
%   Example:
%     plotComparison(bin1, bin2, skel1, skel2, 'MATCH', 85.5, featSim, 70);

    % Create figure with improved size and positioning
    fig = figure('Name', 'Signature Verification System v2 - Comparison Results', ...
                 'Position', [50, 50, 1400, 700], ...
                 'Color', [0.95, 0.95, 0.95]);
    
    % Set figure background color
    set(fig, 'Color', [0.98, 0.98, 0.98]);

    % Binary signatures - Enhanced with better spacing
    subplot(2, 4, 1);
    imshow(binary1, 'Border', 'tight');
    title('Signature 1 (Binary)', 'FontSize', 12, 'FontWeight', 'bold', ...
          'Color', [0.2, 0.2, 0.6]);
    axis equal;
    axis tight;

    subplot(2, 4, 2);
    imshow(binary2, 'Border', 'tight');
    title('Signature 2 (Binary)', 'FontSize', 12, 'FontWeight', 'bold', ...
          'Color', [0.2, 0.2, 0.6]);
    axis equal;
    axis tight;

    % Skeletons - Enhanced display
    subplot(2, 4, 5);
    imshow(skeleton1, 'Border', 'tight');
    title('Skeleton 1', 'FontSize', 12, 'FontWeight', 'bold', ...
          'Color', [0.4, 0.4, 0.4]);
    axis equal;
    axis tight;

    subplot(2, 4, 6);
    imshow(skeleton2, 'Border', 'tight');
    title('Skeleton 2', 'FontSize', 12, 'FontWeight', 'bold', ...
          'Color', [0.4, 0.4, 0.4]);
    axis equal;
    axis tight;
    
    % Overlay comparison view (side-by-side aligned)
    subplot(2, 4, [3, 4]);
    overlayImg = [binary1, binary2];  % Concatenate horizontally
    imshow(overlayImg, 'Border', 'tight');
    title('Side-by-Side Comparison', 'FontSize', 12, 'FontWeight', 'bold', ...
          'Color', [0.1, 0.5, 0.1]);
    axis equal;
    axis tight;

    % Feature comparison bar chart - Enhanced with gradient colors
    subplot(2, 4, [7, 8]);
    featureNames = {'Hu Moments', 'Area', 'Eccentricity', 'Solidity', 'Orientation', 'Centroid'};
    featureValues = [...
        featureSimilarities.huMoments, ...
        featureSimilarities.area, ...
        featureSimilarities.eccentricity, ...
        featureSimilarities.solidity, ...
        featureSimilarities.orientation, ...
        featureSimilarities.centroid ...
    ] * 100;

    % Create gradient colors based on similarity values
    b = barh(featureValues);
    % Use gradient colors - map values to colormap
    colormap(gca, parula(100));  % Create colormap
    b.FaceColor = 'flat';
    % Assign color indices based on similarity values (0-100 range)
    b.CData = featureValues(:);  % Column vector for horizontal bars
    
    % Enhanced styling
    set(gca, 'YTickLabel', featureNames, 'FontSize', 11, 'FontWeight', 'bold');
    xlabel('Similarity (%)', 'FontSize', 12, 'FontWeight', 'bold');
    ylabel('Features', 'FontSize', 12, 'FontWeight', 'bold');
    title('Feature Similarity Breakdown', 'FontSize', 13, 'FontWeight', 'bold', ...
          'Color', [0.2, 0.2, 0.6]);
    xlim([0, 100]);
    grid on;
    grid minor;
    set(gca, 'GridAlpha', 0.3, 'MinorGridAlpha', 0.1);
    set(gca, 'XColor', [0.3, 0.3, 0.3], 'YColor', [0.3, 0.3, 0.3]);

    % Add value labels on bars with better positioning
    for i = 1:length(featureValues)
        xPos = min(featureValues(i) + 3, 97);  % Prevent label from going off chart
        text(xPos, i, sprintf('%.1f%%', featureValues(i)), ...
             'VerticalAlignment', 'middle', 'FontSize', 10, ...
             'FontWeight', 'bold', 'Color', [0.2, 0.2, 0.2]);
    end

    % Result display panel - Enhanced with better styling
    % Create a separate axes for the decision panel
    axes('Position', [0.72, 0.05, 0.25, 0.4]);
    axis off;
    hold on;

    % Set colors based on decision with gradient effect
    if strcmp(decision, 'MATCH')
        decisionColor = [0.15, 0.75, 0.25];  % Brighter green
        shadowColor = [0.1, 0.6, 0.2];       % Darker green for shadow
    else
        decisionColor = [0.85, 0.2, 0.2];   % Brighter red
        shadowColor = [0.7, 0.15, 0.15];    % Darker red for shadow
    end

    % Draw shadow effect for depth
    rectangle('Position', [0.12, 0.28, 0.8, 0.5], 'Curvature', 0.15, ...
              'FaceColor', shadowColor, 'EdgeColor', 'none');
    
    % Draw main result box
    rectangle('Position', [0.1, 0.3, 0.8, 0.5], 'Curvature', 0.15, ...
              'FaceColor', decisionColor, 'EdgeColor', [1, 1, 1], ...
              'LineWidth', 2);

    % Display decision text with enhanced styling
    text(0.5, 0.65, decision, 'FontSize', 28, 'FontWeight', 'bold', ...
         'Color', 'white', 'HorizontalAlignment', 'center', ...
         'FontName', 'Arial');
    text(0.5, 0.50, sprintf('%.2f%% Confidence', similarity), 'FontSize', 16, ...
         'Color', [1, 1, 1], 'HorizontalAlignment', 'center', ...
         'FontWeight', 'bold', 'FontName', 'Arial');
    text(0.5, 0.38, sprintf('Threshold: %d%%', threshold), 'FontSize', 12, ...
         'Color', [0.95, 0.95, 0.95], 'HorizontalAlignment', 'center', ...
         'FontName', 'Arial');
    
    % Add a subtle border line
    rectangle('Position', [0.1, 0.3, 0.8, 0.5], 'Curvature', 0.15, ...
              'FaceColor', 'none', 'EdgeColor', [1, 1, 1], 'LineWidth', 1.5);

    xlim([0, 1]);
    ylim([0, 1]);
    hold off;

    % Add main title with enhanced styling
    annotation('textbox', [0.3, 0.96, 0.4, 0.03], ...
               'String', 'Signature Verification System v2', ...
               'FontSize', 16, 'FontWeight', 'bold', 'EdgeColor', 'none', ...
               'HorizontalAlignment', 'center', 'Color', [0.2, 0.2, 0.6], ...
               'FontName', 'Arial');
    
    % Add subtitle
    annotation('textbox', [0.3, 0.93, 0.4, 0.02], ...
               'String', 'Automated Signature Comparison & Verification', ...
               'FontSize', 11, 'EdgeColor', 'none', ...
               'HorizontalAlignment', 'center', 'Color', [0.4, 0.4, 0.4], ...
               'FontName', 'Arial');

end
