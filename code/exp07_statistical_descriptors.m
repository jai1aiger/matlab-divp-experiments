% =========================================================================
% EXPERIMENT 7: Computation of Mean, Standard Deviation, Correlation
% Coefficient of the given Image
% =========================================================================
% Aim: To compute statistical descriptors - mean, standard deviation, and the
% correlation coefficient between two images - using MATLAB.
% =========================================================================

clc; clear; close all;

% Read image
raw_I = imread('cameraman.tif');
if size(raw_I, 3) == 3
    raw_I = rgb2gray(raw_I);
end

I1 = im2double(raw_I);
I2 = imtranslate(I1, [2, 2]); % Shifted by 2 pixels in x and y

% Statistical descriptors on 8-bit scale [0, 255]
I_8bit = double(raw_I);
m = mean2(I_8bit);  % Mean
s = std2(I_8bit);   % Standard Deviation
r = corr2(I1, I2);  % Correlation Coefficient between original and shifted

fprintf('===================================================\n');
fprintf('EXPERIMENT 7: Statistical Descriptors Output\n');
fprintf('===================================================\n');
fprintf('Mean (mu)                 = %.4f\n', m);
fprintf('Standard Deviation (sigma)= %.4f\n', s);
fprintf('Correlation Coefficient(r)= %.4f\n', r);
fprintf('===================================================\n');

figure('Name', 'Experiment 7: Statistical Descriptors', 'Color', 'w');

subplot(1, 2, 1);
imshow(I1);
title('Image 1 (Original)', 'FontSize', 12, 'FontWeight', 'bold');

subplot(1, 2, 2);
imshow(I2);
title('Image 2 (Shifted [2, 2])', 'FontSize', 12, 'FontWeight', 'bold');

sgtitle(sprintf('Mean = %.2f | Std Dev = %.2f | Correlation Coeff (r) = %.4f', m, s, r), ...
    'FontSize', 12, 'FontWeight', 'bold');

% Save output image in current folder
saveas(gcf, 'exp07_statistical_descriptors_output.png');
fprintf('Experiment 7 completed successfully. Output saved to exp07_statistical_descriptors_output.png\n');
