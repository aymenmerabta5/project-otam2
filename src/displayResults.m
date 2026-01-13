function showResults(decision, similarity, featureSimilarities, threshold)
% SHOWRESULTS Display enhanced signature comparison results to console
%
%   showResults(decision, similarity, featureSimilarities, threshold)
%
%   Inputs:
%     decision            - 'MATCH' or 'NO MATCH' (string)
%     similarity          - Overall similarity score (0-100, double)
%     featureSimilarities - Struct with individual feature similarities
%     threshold           - Match threshold used (0-100, double)
%
%   Displays formatted results with:
%     - Header with system version
%     - Overall similarity and decision
%     - Detailed feature breakdown
%     - Visual indicators for match status
%
%   Example:
%     showResults('MATCH', 85.5, featureSim, 70);

    % Enhanced header with version info
    fprintf('\n');
    fprintf('╔═══════════════════════════════════════════════════════════╗\n');
    fprintf('║   Signature Verification System v2 - Results              ║\n');
    fprintf('╚═══════════════════════════════════════════════════════════╝\n');
    fprintf('\n');
    
    % Overall results section with enhanced formatting
    fprintf('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n');
    fprintf('  OVERALL RESULT\n');
    fprintf('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n');
    
    % Display decision with visual indicator
    if strcmp(decision, 'MATCH')
        decisionSymbol = '✓';
        decisionColor = '[MATCH]';
    else
        decisionSymbol = '✗';
        decisionColor = '[NO MATCH]';
    end
    
    fprintf('  Decision:        %s %s\n', decisionSymbol, decisionColor);
    fprintf('  Confidence:      %.2f%%\n', similarity);
    fprintf('  Threshold:        %d%%\n', threshold);
    
    % Show margin (how close to threshold)
    margin = similarity - threshold;
    if margin >= 0
        fprintf('  Margin:          +%.2f%% (above threshold)\n', margin);
    else
        fprintf('  Margin:          %.2f%% (below threshold)\n', margin);
    end
    fprintf('\n');
    
    % Feature breakdown with enhanced formatting
    fprintf('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n');
    fprintf('  FEATURE SIMILARITY BREAKDOWN\n');
    fprintf('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n');
    
    % Format feature names with consistent spacing
    featureNames = {
        'Hu Moments', ...
        'Area', ...
        'Eccentricity', ...
        'Solidity', ...
        'Orientation', ...
        'Centroid' ...
    };
    
    featureValues = [
        featureSimilarities.huMoments, ...
        featureSimilarities.area, ...
        featureSimilarities.eccentricity, ...
        featureSimilarities.solidity, ...
        featureSimilarities.orientation, ...
        featureSimilarities.centroid ...
    ] * 100;
    
    % Display each feature with visual bar indicator
    for i = 1:length(featureNames)
        value = featureValues(i);
        % Create a simple text-based progress bar
        barLength = 30;
        filledLength = round(value / 100 * barLength);
        bar = [repmat('█', 1, filledLength), repmat('░', 1, barLength - filledLength)];
        
        fprintf('  %-18s %6.2f%%  %s\n', featureNames{i}, value, bar);
    end
    
    fprintf('\n');
    fprintf('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n');
    fprintf('  Analysis complete. See visualization window for details.\n');
    fprintf('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n');
    fprintf('\n');

end
