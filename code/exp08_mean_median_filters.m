% =========================================================================
% EXPERIMENT 8: Implementation of Image Smoothening Filters
% (Mean and Median Filtering of an Image)
% =========================================================================
% Aim: To implement mean (average) filtering and median filtering for 
% smoothing/noise removal, and to compare their performance on a noisy image.
% =========================================================================

clc; clear; close all;

I = imread('cameraman.tif');
if size(I, 3) == 3
    I = rgb2gray(I);
end

% Add impulse (salt & pepper) noise with density 0.05
I_noisy = imnoise(I, 'salt & pepper', 0.05);

% Linear Mean Filter (3x3 average kernel)
h_avg = fspecial('average', [3 3]);
I_mean = imfilter(I_noisy, h_avg);

% Non-linear Median Filter (3x3 neighborhood)
I_median = medfilt2(I_noisy, [3 3]);

figure('Name', 'Experiment 8: Mean vs Median Smoothing Filters', 'Color', 'w');

subplot(1, 3, 1);
imshow(I_noisy);
title('Noisy Image (Salt & Pepper)', 'FontSize', 11, 'FontWeight', 'bold');

subplot(1, 3, 2);
imshow(I_mean);
title('Mean Filter (3x3)', 'FontSize', 11, 'FontWeight', 'bold');

subplot(1, 3, 3);
imshow(I_median);
title('Median Filter (3x3)', 'FontSize', 11, 'FontWeight', 'bold');

% Save output image in current folder
saveas(gcf, 'exp08_mean_median_filters_output.png');
fprintf('Experiment 8 completed: Median filter effectively removes impulse noise. Output saved to exp08_mean_median_filters_output.png\n');
