% =========================================================================
% EXPERIMENT 2: Implementation of Relationships between Pixels
% =========================================================================
% Aim: To identify and implement the neighbourhood relationships
% (4-neighbours, diagonal neighbours and 8-neighbours) of a pixel in a digital image.
% =========================================================================

clc; clear; close all;

I = imread('cameraman.tif');
[rows, cols] = size(I);

% Chosen central pixel location
x = 128; 
y = 128; 
p = I(x, y);

% 4-Neighbours N4(p): (x+1,y), (x-1,y), (x,y+1), (x,y-1)
N4 = [I(x+1, y), I(x-1, y), I(x, y+1), I(x, y-1)];

% Diagonal Neighbours ND(p): (x+1,y+1), (x+1,y-1), (x-1,y+1), (x-1,y-1)
ND = [I(x+1, y+1), I(x+1, y-1), I(x-1, y+1), I(x-1, y-1)];

% 8-Neighbours N8(p) = N4 U ND
N8 = [N4, ND];

fprintf('---------------------------------------------------\n');
fprintf('EXPERIMENT 2: Pixel Neighbourhood Relationships\n');
fprintf('---------------------------------------------------\n');
fprintf('Selected Pixel Location: (x = %d, y = %d)\n', x, y);
fprintf('Pixel value p: %d\n', p);
fprintf('4-Neighbours N4(p): [%s]\n', num2str(N4));
fprintf('Diagonal Neighbours ND(p): [%s]\n', num2str(ND));
fprintf('8-Neighbours N8(p): [%s]\n', num2str(N8));
fprintf('---------------------------------------------------\n');

% Neighborhood mask visualization
figure('Name', 'Experiment 2: Neighbourhood Patterns', 'Color', 'w');

% N4 Pattern
subplot(1, 3, 1);
mask4 = [0 1 0; 1 2 1; 0 1 0];
imagesc(mask4); colormap(gray); axis equal tight off;
title('N4(p) - 4 Neighbours', 'FontSize', 12, 'FontWeight', 'bold');

% ND Pattern
subplot(1, 3, 2);
maskD = [1 0 1; 0 2 0; 1 0 1];
imagesc(maskD); colormap(gray); axis equal tight off;
title('ND(p) - Diagonal Neighbours', 'FontSize', 12, 'FontWeight', 'bold');

% N8 Pattern
subplot(1, 3, 3);
mask8 = [1 1 1; 1 2 1; 1 1 1];
imagesc(mask8); colormap(gray); axis equal tight off;
title('N8(p) - 8 Neighbours', 'FontSize', 12, 'FontWeight', 'bold');

% Save output image in current folder
saveas(gcf, 'exp02_pixel_relationships_output.png');
fprintf('Experiment 2 completed successfully. Output saved to exp02_pixel_relationships_output.png\n');
