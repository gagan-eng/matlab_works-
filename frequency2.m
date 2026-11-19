clc;
clear all;
close all;

fs = 1000;
t = 0:1/fs:1;

f = 50;
x = cos(2*pi*f*t);

fc = 100;              
y = x .* exp(1j*2*pi*fc*t);

subplot(2,1,1);
plot(t,x);
title('Original Signal');
xlabel('Time');
ylabel('Amplitude');

subplot(2,1,2);
plot(t,real(y));
title('Frequency Shifted Signal');
xlabel('Time');
ylabel('Amplitude');