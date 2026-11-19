clc;
clear;
close all;

t = 0:0.001:2;

f = 2;

f0 = 5;

x = sin(2*pi*f*t);

y = x .* cos(2*pi*f0*t);

figure;
plot(t,x,'b','LineWidth',2);
xlabel('Time');
ylabel('Amplitude');
title('Original Signal x(t) = sin(2*pi*2*t)');
grid on;

figure;
plot(t,y,'r','LineWidth',2);
xlabel('Time');
ylabel('Amplitude');
title('Frequency Shifted Signal');
grid on;