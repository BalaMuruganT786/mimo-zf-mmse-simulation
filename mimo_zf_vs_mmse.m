% 2x2 MIMO System Simulation: Zero Forcing (ZF) vs. MMSE Receiver
% Course: BECE318P - Wireless Communications Lab (VIT, Winter 2025-26)
% Project Lead & Core Simulation Developer: Bala Murugan T (23BML0099)
%
% This script simulates a 2x2 MIMO spatial-multiplexing system with BPSK
% modulation over an i.i.d. Rayleigh flat-fading channel and compares the
% Bit Error Rate (BER) performance of Zero Forcing (ZF) and Minimum Mean
% Square Error (MMSE) linear receivers across an SNR sweep of 0 to 20 dB.

clear; clc; close all;

% --- Simulation Parameters ---
N = 10^5;                     % Number of MIMO symbol vectors per SNR point
SNR_dB = 0:2:20;              % Signal-to-Noise Ratio (SNR) range in dB
SNR_linear = 10.^(SNR_dB/10); % Convert SNR from dB to linear scale

% Pre-allocate arrays to store BER results across the SNR sweep
ber_zf = zeros(1, length(SNR_dB));
ber_mmse = zeros(1, length(SNR_dB));

for i = 1:length(SNR_dB)
    snr = SNR_linear(i);
    errors_zf = 0;
    errors_mmse = 0;

    for k = 1:N
        % 1. Transmit Signal: Generate random BPSK symbols for 2 antennas (-1 or +1)
        tx_signal = 2*randi([0 1], 2, 1) - 1;

        % 2. Channel Matrix (H): 2x2 complex i.i.d. Rayleigh fading channel
        H = (randn(2, 2) + 1i*randn(2, 2)) / sqrt(2);

        % 3. Additive White Gaussian Noise (AWGN) vector
        noise = (randn(2, 1) + 1i*randn(2, 1)) / sqrt(2);

        % 4. Received Signal (y): y = sqrt(SNR) * H * x + n
        y = sqrt(snr) * H * tx_signal + noise;

        % RECEIVER 1: ZERO FORCING (ZF)
        % Cancels inter-stream interference using the Moore-Penrose pseudoinverse of H
        W_zf = pinv(H);
        rx_zf = W_zf * y;

        % Hard-decision BPSK demodulation
        bits_zf = real(rx_zf) > 0;
        tx_bits = tx_signal > 0;

        errors_zf = errors_zf + sum(bits_zf ~= tx_bits);

        % RECEIVER 2: MINIMUM MEAN SQUARE ERROR (MMSE)
        % Balances interference cancellation and noise amplification via (1/snr)*I regularization
        W_mmse = inv(H'*H + (1/snr)*eye(2)) * H';
        rx_mmse = W_mmse * y;

        % Hard-decision BPSK demodulation
        bits_mmse = real(rx_mmse) > 0;

        errors_mmse = errors_mmse + sum(bits_mmse ~= tx_bits);
    end

    % Compute Bit Error Rate over 2*N transmitted bits (2 spatial streams)
    ber_zf(i) = errors_zf / (2*N);
    ber_mmse(i) = errors_mmse / (2*N);
end

% --- Plotting the Results ---
figure;
semilogy(SNR_dB, ber_zf, 'b-o', 'LineWidth', 2, 'MarkerSize', 6);
hold on;
semilogy(SNR_dB, ber_mmse, 'r-s', 'LineWidth', 2, 'MarkerSize', 6);
grid on;

xlabel('Signal-to-Noise Ratio (SNR in dB)');
ylabel('Bit Error Rate (BER)');
title('2x2 MIMO Performance: Zero Forcing vs. MMSE');
legend('Zero Forcing (ZF) Receiver', 'MMSE Receiver');

