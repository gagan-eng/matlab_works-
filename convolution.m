clc;
clear;
close all;

x = [1 2 3 4];
h = [1 2 1 0];

N = length(x);
y = zeros(1,N);

for k = 0:N-1
    for n = 0:N-1
        y(k+1) = y(k+1) + x(n+1)*h(mod(k-n,N)+1);
    end
end

disp('x[n] = ');
disp(x);

disp('h[n] = ');
disp(h);

disp('Circular convolution y[n] = ');
disp(y);

n = 0:N-1;

figure;

subplot(3,1,1);
stem(n,x,'filled');
title('Input Signal x[n]');
xlabel('n');
ylabel('x[n]');
grid on;

subplot(3,1,2);
stem(n,h,'filled');
title('Input Signal h[n]');
xlabel('n');
ylabel('h[n]');
grid on;

subplot(3,1,3);
stem(n,y,'filled');
title('Circular Convolution y[n]');
xlabel('n');
ylabel('y[n]');
grid on;