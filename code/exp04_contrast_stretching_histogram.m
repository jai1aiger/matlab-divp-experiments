% =========================================================================
% EXPERIMENT 4: Contrast Stretching of a Low Contrast Image, Histogram, 
% and Histogram Equalization
% =========================================================================
% Aim: To perform contrast stretching and histogram equalization on a 
% low-contrast image, and to compare the histograms before and after enhancement.
% =========================================================================

clc; clear; close all;

I = imread('cameraman.tif');

% Simulate a low-contrast image
I_low = imadjust(I, [], [], 1) / 4 + 90;
I_low = uint8(I_low);

% Contrast Stretching using stretchlim
I_stretch = imadjust(I_low, stretchlim(I_low), [0 1]);

% Histogram Equalization
I_eq = histeq(I_low);

figure('Name', 'Experiment 4: Contrast Stretching & Histogram Equalization', 'Color', 'w');

% Images row
subplot(2, 3, 1);
imshow(I_low);
title('Low Contrast Image', 'FontSize', 11, 'FontWeight', 'bold');

subplot(2, 3, 2);
imshow(I_stretch);
title('Contrast Stretched', 'FontSize', 11, 'FontWeight', 'bold');

subplot(2, 3, 3);
imshow(I_eq);
title('Histogram Equalized', 'FontSize', 11, 'FontWeight', 'bold');

% Histograms row
subplot(2, 3, 4);
imhist(I_low);
title('Histogram: Low Contrast', 'FontSize', 10);
xlim([0 255]);

subplot(2, 3, 5);
imhist(I_stretch);
title('Histogram: Stretched', 'FontSize', 10);
xlim([0 255]);

subplot(2, 3, 6);
imhist(I_eq);
title('Histogram: Equalized', 'FontSize', 10);
xlim([0 255]);

% Save output image in current folder
saveas(gcf, 'exp04_contrast_stretching_histogram_output.png');
fprintf('Experiment 4 completed successfully. Output saved to exp04_contrast_stretching_histogram_output.png\n');
