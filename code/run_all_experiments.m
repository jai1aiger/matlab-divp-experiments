% =========================================================================
% MASTER SCRIPT: Run All 10 Digital Image Processing Experiments
% Digital Image and Video Processing Lab (DIVP)
% Avanthi Institute of Engineering & Technology
% =========================================================================

clc; clear; close all;

fprintf('=======================================================\n');
fprintf('STARTING EXECUTION OF ALL 10 DIVP MATLAB EXPERIMENTS\n');
fprintf('=======================================================\n');

experiments = {
    'exp01_image_negative_binary',
    'exp02_pixel_relationships',
    'exp03_intensity_transformations',
    'exp04_contrast_stretching_histogram',
    'exp05_bit_plane_slicing',
    'exp06_fft_1d_2d',
    'exp07_statistical_descriptors',
    'exp08_mean_median_filters',
    'exp09_sharpening_gradient_filters',
    'exp10_compression_dct_dpcm_huffman'
};

for k = 1:length(experiments)
    fprintf('\n>>> Running Experiment %d: %s ...\n', k, experiments{k});
    try
        run(experiments{k});
        fprintf('>>> Experiment %d completed.\n', k);
    catch ME
        fprintf('>>> Error in Experiment %d: %s\n', k, ME.message);
    end
end

fprintf('\n=======================================================\n');
fprintf('ALL 10 EXPERIMENTS EXECUTED.\n');
fprintf('=======================================================\n');
