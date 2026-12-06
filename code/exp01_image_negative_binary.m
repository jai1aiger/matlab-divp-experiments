% =========================================================================
% EXPERIMENT 1: Simulation and Display of an Image, and its Negative
% (Binary & Gray Scale)
% =========================================================================
% Aim: To read and display a digital image, and to obtain and display its
% negative for both grayscale and binary (thresholded) representations.
% =========================================================================

clc; clear; close all;

% Read image
I = imread('cameraman.tif'); % Built-in grayscale image in MATLAB
if size(I, 3) == 3
    I = rgb2gray(I);
end

figure('Name', 'Experiment 1: Image Negative and Binary Representation', 'Color', 'w');

% Original grayscale image
subplot(1, 3, 1);
imshow(I);
title('Original (Gray)', 'FontSize', 12, 'FontWeight', 'bold');

% Negative of the image: s = (L - 1) - r = 255 - r
I_neg = imcomplement(I);
subplot(1, 3, 2);
imshow(I_neg);
title('Negative', 'FontSize', 12, 'FontWeight', 'bold');

% Binary image using threshold T = 128
T = 128;
I_bin = I > T; % Equivalently: imbinarize(I, T/255)
subplot(1, 3, 3);
imshow(I_bin);
title('Binary (T = 128)', 'FontSize', 12, 'FontWeight', 'bold');

% Save output image in current folder
saveas(gcf, 'exp01_negative_binary_output.png');
fprintf('Experiment 1 completed successfully. Output saved to exp01_negative_binary_output.png\n');
