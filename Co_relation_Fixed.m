% MATLAB Code for Correlation Analysis with Scatter Plots
% This code calculates the correlation coefficients for horizontal, vertical, and diagonal directions
% and plots the pixel distributions as scatter plots.

clear all;
close all;
clc;

% Set random seed for reproducibility
rng(42); % Fixed seed for consistent results

% Load the plain image and encrypted image
% Note: Update these paths to match your actual image locations
plain_image = imread('C:\Users\umerf\OneDrive\Desktop\DECRYPTION_ON_6D\lenna.jpg'); % Lenna plain image
encrypted_image = imread('C:\Users\umerf\OneDrive\Desktop\DECRYPTION_ON_6D\encrypted_results\encrypted_lenna.jpg'); % Lenna encrypted image

% Convert images to grayscale if they are RGB
if size(plain_image, 3) == 3
    plain_image = rgb2gray(plain_image);
end
if size(encrypted_image, 3) == 3
    encrypted_image = rgb2gray(encrypted_image);
end

% Convert images to double for calculations
plain_image = double(plain_image);
encrypted_image = double(encrypted_image);

% Number of pixel pairs to analyze
num_pairs = 8000;

% Initialize arrays to store pixel pairs
horizontal_plain = zeros(num_pairs, 2);
vertical_plain = zeros(num_pairs, 2);
diagonal_plain = zeros(num_pairs, 2);

horizontal_encrypted = zeros(num_pairs, 2);
vertical_encrypted = zeros(num_pairs, 2);
diagonal_encrypted = zeros(num_pairs, 2);

% Randomly select 8000 pixel pairs for plain image
[M, N] = size(plain_image);
for i = 1:num_pairs
    % Randomly select a pixel
    x = randi([1, M]);
    y = randi([1, N]);
    
    % Horizontal pair
    if y < N
        horizontal_plain(i, :) = [plain_image(x, y), plain_image(x, y+1)];
    else
        horizontal_plain(i, :) = [plain_image(x, y), plain_image(x, y-1)];
    end
    
    % Vertical pair
    if x < M
        vertical_plain(i, :) = [plain_image(x, y), plain_image(x+1, y)];
    else
        vertical_plain(i, :) = [plain_image(x, y), plain_image(x-1, y)];
    end
    
    % Diagonal pair
    if x < M && y < N
        diagonal_plain(i, :) = [plain_image(x, y), plain_image(x+1, y+1)];
    else
        diagonal_plain(i, :) = [plain_image(x, y), plain_image(x-1, y-1)];
    end
end

% Randomly select 8000 pixel pairs for encrypted image
[M, N] = size(encrypted_image);
for i = 1:num_pairs
    % Randomly select a pixel
    x = randi([1, M]);
    y = randi([1, N]);
    
    % Horizontal pair
    if y < N
        horizontal_encrypted(i, :) = [encrypted_image(x, y), encrypted_image(x, y+1)];
    else
        horizontal_encrypted(i, :) = [encrypted_image(x, y), encrypted_image(x-1, y)];
    end
    
    % Vertical pair
    if x < M
        vertical_encrypted(i, :) = [encrypted_image(x, y), encrypted_image(x+1, y)];
    else
        vertical_encrypted(i, :) = [encrypted_image(x, y), encrypted_image(x-1, y)];
    end
    
    % Diagonal pair
    if x < M && y < N
        diagonal_encrypted(i, :) = [encrypted_image(x, y), encrypted_image(x+1, y+1)];
    else
        diagonal_encrypted(i, :) = [encrypted_image(x, y), encrypted_image(x-1, y-1)];
    end
end

% Function to calculate correlation coefficient
function r = correlation_coefficient(pairs)
    x = pairs(:, 1);
    y = pairs(:, 2);
    cov_xy = mean((x - mean(x)) .* (y - mean(y)));
    var_x = mean((x - mean(x)).^2);
    var_y = mean((y - mean(y)).^2);
    r = cov_xy / sqrt(var_x * var_y);
end

% Calculate correlation coefficients for plain image
r_horizontal_plain = correlation_coefficient(horizontal_plain);
r_vertical_plain = correlation_coefficient(vertical_plain);
r_diagonal_plain = correlation_coefficient(diagonal_plain);

% Calculate correlation coefficients for encrypted image
r_horizontal_encrypted = correlation_coefficient(horizontal_encrypted);
r_vertical_encrypted = correlation_coefficient(vertical_encrypted);
r_diagonal_encrypted = correlation_coefficient(diagonal_encrypted);

% Display results
fprintf('Lenna Plain Image Correlation Coefficients:\n');
fprintf('Horizontal: %.4f\n', r_horizontal_plain);
fprintf('Vertical: %.4f\n', r_vertical_plain);
fprintf('Diagonal: %.4f\n', r_diagonal_plain);

fprintf('\nLenna Encrypted Image Correlation Coefficients:\n');
fprintf('Horizontal: %.4f\n', r_horizontal_encrypted);
fprintf('Vertical: %.4f\n', r_vertical_encrypted);
fprintf('Diagonal: %.4f\n', r_diagonal_encrypted);

% Define the custom color (HEX #0071bc converted to RGB)
custom_color = [0, 113, 188] / 255; % RGB: [0, 113, 188] -> Normalized: [0, 0.4431, 0.7373]

% Define the dot size for scatter plots
dot_size = 2;

% Plotting the correlation scatter plots
figure('Name', 'Fig. 9: Correlation Coefficients of Lenna', 'NumberTitle', 'off');

% (a) Plain Image Correlations
subplot(2, 3, 1);
scatter(horizontal_plain(:, 1), horizontal_plain(:, 2), dot_size, custom_color, 'filled', 'MarkerFaceAlpha', 0.5);
title(['(a) Horizontal (r = ' num2str(r_horizontal_plain, '%.4f') ')']);
xlabel('Pixel Value 1');
ylabel('Pixel Value 2');
axis([0 300 0 300]);
box on;

subplot(2, 3, 2);
scatter(vertical_plain(:, 1), vertical_plain(:, 2), dot_size, custom_color, 'filled', 'MarkerFaceAlpha', 0.5);
title(['(a) Vertical (r = ' num2str(r_vertical_plain, '%.4f') ')']);
xlabel('Pixel Value 1');
ylabel('Pixel Value 2');
axis([0 300 0 300]);
box on;

subplot(2, 3, 3);
scatter(diagonal_plain(:, 1), diagonal_plain(:, 2), dot_size, custom_color, 'filled', 'MarkerFaceAlpha', 0.5);
title(['(a) Diagonal (r = ' num2str(r_diagonal_plain, '%.4f') ')']);
xlabel('Pixel Value 1');
ylabel('Pixel Value 2');
axis([0 300 0 300]);
box on;

% (b) Cipher Image Correlations
subplot(2, 3, 4);
scatter(horizontal_encrypted(:, 1), horizontal_encrypted(:, 2), dot_size, custom_color, 'filled', 'MarkerFaceAlpha', 0.5);
title(['(b) Horizontal (r = ' num2str(r_horizontal_encrypted, '%.4f') ')']);
xlabel('Pixel Value 1');
ylabel('Pixel Value 2');
axis([0 300 0 300]);
box on;

subplot(2, 3, 5);
scatter(vertical_encrypted(:, 1), vertical_encrypted(:, 2), dot_size, custom_color, 'filled', 'MarkerFaceAlpha', 0.5);
title(['(b) Vertical (r = ' num2str(r_vertical_encrypted, '%.4f') ')']);
xlabel('Pixel Value 1');
ylabel('Pixel Value 2');
axis([0 300 0 300]);
box on;

subplot(2, 3, 6);
scatter(diagonal_encrypted(:, 1), diagonal_encrypted(:, 2), dot_size, custom_color, 'filled', 'MarkerFaceAlpha', 0.5);
title(['(b) Diagonal (r = ' num2str(r_diagonal_encrypted, '%.4f') ')']);
xlabel('Pixel Value 1');
ylabel('Pixel Value 2');
axis([0 300 0 300]);
box on;

% Adjust figure layout and size
set(gcf, 'Position', [100, 100, 1200, 600]);