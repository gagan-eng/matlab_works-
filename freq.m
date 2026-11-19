clc;
clear;
close all;

fs = 1000;
t = 0:1/fs:1-1/fs;

x = cos(2*pi*20*t);
y = x .* exp(1j*2*pi*100*t);

f = (-500:499);

figure;
subplot(2,1,1);
plot(f,fftshift(abs(fft(x)))/length(x));
title('Original Frequency Spectrum');
xlabel('Frequency (Hz)');
ylabel('Magnitude');
grid on;

subplot(2,1,2);
plot(f,fftshift(abs(fft(y)))/length(y));
title('Frequency Shifted Spectrum');
xlabel('Frequency (Hz)');
ylabel('Magnitude');
grid on;