% MATLAB script to plot a sine wave
clear; clc; close all;

% Define time vector and sine wave parameters
t = linspace(0, 2*pi, 1000);
y = sin(t);

% Plot the sine wave
figure;
plot(t, y, 'b-', 'LineWidth', 2);
xlabel('Time');
ylabel('Amplitude');
title('Sine Wave');
grid on;
