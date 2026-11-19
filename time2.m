clc;
clear all;
close all;

n = -5:5;
x = (n >= 0);

k = 2;                 % Time shift
x_shift = ((n-k) >= 0);

subplot(2,1,1);
stem(n,x);
title('Original Signal');
xlabel('n');
ylabel('x(n)');

subplot(2,1,2);
stem(n,x_shift);
title('Time Shifted Signal x(n-2)');
xlabel('n');
ylabel('x(n-2)');