clc;
clear all;
close all;

x = [1 2 3 4];
N = length(x);


x_periodic = repmat(x, 1, 3);

n = 0:length(x_periodic)-1;

stem(n, x_periodic);
grid on;

title('Periodic Signal');
xlabel('n');
ylabel('Amplitude');

disp('The signal is periodic with period N = 4');