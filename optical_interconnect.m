clc;
clear;
close all;

% Generate Random Binary Data
N = 100;
data = randi([0 1],1,N);

% Time Vector
t = 1:N;

% Optical Signal Generation
optical_signal = data;

% Add Noise
received_signal = optical_signal + 0.1*randn(size(optical_signal));

% Threshold Detection
detected_signal = received_signal > 0.5;

% Bit Error Rate
errors = sum(data ~= detected_signal);
BER = errors/N;

fprintf('Bit Error Rate = %f\n',BER);

% Plot Results
figure;

subplot(3,1,1);
stairs(data,'LineWidth',2);
title('Input Binary Data');
ylim([-0.5 1.5]);

subplot(3,1,2);
plot(received_signal,'LineWidth',1.5);
title('Received Optical Signal');

subplot(3,1,3);
stairs(detected_signal,'LineWidth',2);
title('Detected Signal');
ylim([-0.5 1.5]);
Bit Error Rate = 0.000000