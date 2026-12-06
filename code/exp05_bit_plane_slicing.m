% =========================================================================
% EXPERIMENT 5: Display of Bit Planes of an Image
% =========================================================================
% Aim: To decompose an 8-bit grayscale image into its eight bit-planes
% and display them individually.
% =========================================================================

clc; clear; close all;

I = imread('cameraman.tif');
if size(I, 3) == 3
    I = rgb2gray(I);
end

figure('Name', 'Experiment 5: Eight Bit-Planes (Plane 0 = LSB, Plane 7 = MSB)', 'Color', 'w');

for k = 0:7
    % bitget extracts bit-plane (k+1), since MATLAB is 1-indexed
    plane = bitget(I, k + 1);
    subplot(2, 4, k + 1);
    imshow(logical(plane));
    title(['Bit Plane ', num2str(k)], 'FontSize', 11, 'FontWeight', 'bold');
end

% Save output image in current folder
saveas(gcf, 'exp05_bit_plane_slicing_output.png');
fprintf('Experiment 5 completed successfully. Output saved to exp05_bit_plane_slicing_output.png\n');
