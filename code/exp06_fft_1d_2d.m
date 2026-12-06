% =========================================================================
% EXPERIMENT 6: Display of FFT (1-D & 2-D) of an Image
% =========================================================================
% Aim: To compute and display the 1-D DFT of a sample signal and the 
% 2-D DFT (Fourier spectrum) of a digital image.
% =========================================================================

clc; clear; close all;

% ---- Part 1: 1-D DFT ----
Fs = 512;                    % Sampling frequency (Hz)
t = (0:Fs-1) / Fs;           % Time vector
x = sin(2*pi*20*t) + 0.5*sin(2*pi*60*t); % Signal with 20 Hz and 60 Hz tones
X = abs(fft(x));             % Magnitude spectrum
f = (0:Fs/2-1) * (Fs/Fs);     % Frequency axis for one-sided spectrum

figure('Name', 'Experiment 6: 1-D & 2-D FFT Spectra', 'Color', 'w');

subplot(1, 3, 1);
plot(t, x, 'b', 'LineWidth', 1.2);
title('1-D Signal (20Hz + 60Hz)', 'FontSize', 11, 'FontWeight', 'bold');
xlabel('t (s)'); ylabel('Amplitude'); grid on;
xlim([0 1]);

subplot(1, 3, 2);
plot(f, X(1:Fs/2), 'b', 'LineWidth', 1.2);
title('1-D DFT Magnitude Spectrum', 'FontSize', 11, 'FontWeight', 'bold');
xlabel('Frequency (Hz)'); ylabel('Magnitude'); grid on;
xlim([0 Fs/2]);

% ---- Part 2: 2-D DFT of an Image ----
I = im2double(imread('cameraman.tif'));
F = fftshift(fft2(I));       % Shift zero-frequency DC component to center
S = log(1 + abs(F));         % Dynamic range compression for visualization

subplot(1, 3, 3);
imshow(S, []);
title('2-D DFT Magnitude Spectrum (log)', 'FontSize', 11, 'FontWeight', 'bold');

% Save output image in current folder
saveas(gcf, 'exp06_fft_1d_2d_spectrum_output.png');
fprintf('Experiment 6 completed successfully. Output saved to exp06_fft_1d_2d_spectrum_output.png\n');
