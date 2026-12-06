% =========================================================================
% EXPERIMENT 3: Implementation of Transformations of an Image
% =========================================================================
% Aim: To implement basic grayscale intensity transformations:
% log transformation and power-law (gamma) transformation.
% =========================================================================

clc; clear; close all;

I = im2double(imread('cameraman.tif'));

% 1. Log Transformation: s = c * log(1 + r)
c = 1;
I_log = c * log(1 + I);
I_log = mat2gray(I_log); % normalize to [0, 1]

% 2. Power-Law (Gamma) Transformation: s = c * r^gamma
gamma1 = 0.4; % gamma < 1 brightens dark regions
gamma2 = 2.5; % gamma > 1 compresses highlights, darkens overall
I_gamma1 = I .^ gamma1;
I_gamma2 = I .^ gamma2;

figure('Name', 'Experiment 3: Log & Power-Law (Gamma) Transformations', 'Color', 'w');

subplot(1, 4, 1);
imshow(I);
title('Original', 'FontSize', 11, 'FontWeight', 'bold');

subplot(1, 4, 2);
imshow(I_log);
title('Log Transform', 'FontSize', 11, 'FontWeight', 'bold');

subplot(1, 4, 3);
imshow(I_gamma1);
title('Gamma = 0.4 (Brightened)', 'FontSize', 11, 'FontWeight', 'bold');

subplot(1, 4, 4);
imshow(I_gamma2);
title('Gamma = 2.5 (Darkened)', 'FontSize', 11, 'FontWeight', 'bold');

% Save output image in current folder
saveas(gcf, 'exp03_intensity_transformations_output.png');
fprintf('Experiment 3 completed successfully. Output saved to exp03_intensity_transformations_output.png\n');
