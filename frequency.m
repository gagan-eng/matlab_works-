clc;
clear;
close all;

t = -10:0.01:10;

x = sin(t);

T = 2;

x_shift = sin(t - T);

figure;
plot(t,x,'b','LineWidth',2);
xlabel('Time');
ylabel('Amplitude');
title('Original Signal x(t) = sin(t)');
grid on;

figure;
plot(t,x_shift,'r','LineWidth',2);
xlabel('Time');
ylabel('Amplitude');
title('Time Shifted Signal x(t-2) = sin(t-2)');
grid on;