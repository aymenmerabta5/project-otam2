fprintf('========================================\n');
fprintf('  Signature Verification System v2\n');
fprintf('========================================\n');
fprintf('Starting signature comparison...\n\n');

% Run comparison with default test images
try
    verifySignatures('D:\MyWork\Matlab\project-otam\signature1.jpg', ...
                      'D:\MyWork\Matlab\project-otam\signature2.jpg', 80);
    fprintf('\nComparison completed successfully.\n');
catch ME
    fprintf('\nError during comparison: %s\n', ME.message);
    fprintf('Please check that the signature image files exist.\n');
    rethrow(ME);
end
