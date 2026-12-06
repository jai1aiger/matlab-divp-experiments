% =========================================================================
% EXPERIMENT 10: Image Compression by DCT, DPCM, Huffman Coding
% =========================================================================
% Aim: To implement block-based DCT compression, DPCM (differential pulse code
% modulation) and Huffman entropy coding for image compression.
% =========================================================================

clc; clear; close all;

I = im2double(imread('cameraman.tif'));
if size(I, 3) == 3
    I = rgb2gray(I);
end

% -------------------------------------------------------------------------
% PART 1: 8x8 DCT Compression and Quantization
% -------------------------------------------------------------------------
block = I(1:8, 1:8) - 0.5; % Zero-center an 8x8 block

% 2D Discrete Cosine Transform
D = dct2(block);

% Quantization: Higher frequencies quantized / zeroed out
Dq = round(D ./ 0.1) .* 0.1;

% Inverse DCT for reconstruction
block_rec = idct2(Dq);

fig1 = figure('Name', 'Experiment 10(a): 8x8 Block DCT Compression', 'Color', 'w');

subplot(1, 3, 1);
imshow(block + 0.5, []);
title('8x8 Original Block', 'FontSize', 11, 'FontWeight', 'bold');

subplot(1, 3, 2);
imshow(log(1 + abs(D)), []);
title('DCT Coefficients (log)', 'FontSize', 11, 'FontWeight', 'bold');

subplot(1, 3, 3);
imshow(Dq ~= 0, []);
title('Quantized DCT Coeff.', 'FontSize', 11, 'FontWeight', 'bold');

saveas(fig1, 'exp10a_dct_compression_output.png');

% -------------------------------------------------------------------------
% PART 2: DPCM (Differential Pulse Code Modulation)
% -------------------------------------------------------------------------
row = double(I(1, :)) * 255;
diff_signal = diff(row); % e[n] = x[n] - x[n-1]

fig2 = figure('Name', 'Experiment 10(b): DPCM Signal and Difference', 'Color', 'w');

subplot(1, 2, 1);
plot(row, 'LineWidth', 1.2);
title('Original Row (Row 0 / 1)', 'FontSize', 11, 'FontWeight', 'bold');
xlabel('Pixel Index'); ylabel('Intensity (0-255)'); grid on;

subplot(1, 2, 2);
plot(diff_signal, 'LineWidth', 1.2);
title('DPCM Difference Signal', 'FontSize', 11, 'FontWeight', 'bold');
xlabel('Pixel Index'); ylabel('Difference e[n]'); grid on;

saveas(fig2, 'exp10b_dpcm_difference_output.png');

% -------------------------------------------------------------------------
% PART 3: Huffman Coding of DPCM Differences
% -------------------------------------------------------------------------
diff_round = round(diff_signal);
symbols = unique(diff_round);
counts = histc(diff_round, symbols);
p = counts / sum(counts);

dict = huffmandict(symbols, p);
comp = huffmanenco(diff_round, dict);
avg_len = length(comp) / length(diff_signal);

fprintf('===================================================\n');
fprintf('EXPERIMENT 10 RESULTS\n');
fprintf('===================================================\n');
fprintf('Original representation: 8.0000 bits/symbol\n');
fprintf('Average Huffman code length = %.4f bits/symbol\n', avg_len);
fprintf('Compression ratio achieved: %.2fx\n', 8.0 / avg_len);
fprintf('Figures saved to exp10a_dct_compression_output.png and exp10b_dpcm_difference_output.png\n');
fprintf('===================================================\n');
