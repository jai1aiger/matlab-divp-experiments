% =========================================================================
% EXPERIMENT 9: Implementation of Image Sharpening Filters and Edge Detection
% using Gradient Filters
% =========================================================================
% Aim: To implement image sharpening using the Laplacian operator and 
% edge detection using Sobel and Prewitt gradient filters.
% =========================================================================

clc; clear; close all;

I = im2double(imread('cameraman.tif'));
if size(I, 3) == 3
    I = rgb2gray(I);
end

% 1. Laplacian Sharpening: g(x,y) = f(x,y) - laplacian(f(x,y))
h_lap = fspecial('laplacian', 0.2);
I_lap = imfilter(I, h_lap, 'replicate');
I_sharp = I - I_lap;

% 2. Gradient Edge Detection (Sobel and Prewitt)
I_sobel = edge(I, 'sobel');
I_prewitt = edge(I, 'prewitt');

figure('Name', 'Experiment 9: Edge Detection and Laplacian Sharpening', 'Color', 'w');

subplot(1, 4, 1);
imshow(I);
title('Original', 'FontSize', 11, 'FontWeight', 'bold');

subplot(1, 4, 2);
imshow(I_sobel);
title('Sobel Gradient', 'FontSize', 11, 'FontWeight', 'bold');

subplot(1, 4, 3);
imshow(I_prewitt);
title('Prewitt Gradient', 'FontSize', 11, 'FontWeight', 'bold');

subplot(1, 4, 4);
imshow(I_sharp);
title('Laplacian Sharpened', 'FontSize', 11, 'FontWeight', 'bold');

% Save output image in current folder
saveas(gcf, 'exp09_sharpening_gradient_filters_output.png');
fprintf('Experiment 9 completed successfully. Output saved to exp09_sharpening_gradient_filters_output.png\n');
