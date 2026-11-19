clc;
clear;
close all;

% Time axis
t = -5:0.01:5;

% Define the signal
x = t.^2;

% Signal for -t
x_reverse = (-t).^2;

% Even part and odd part
x_even = (x + x_reverse)/2;
x_odd  = (x - x_reverse)/2;

% Plot original signal
subplot(3,1,1);
plot(t, x, 'LineWidth', 1.5);
grid on;
xlabel('t');
ylabel('x(t)');
title('Original Signal');

% Plot x(-t)
subplot(3,1,2);
plot(t, x_reverse, 'LineWidth', 1.5);
grid on;
xlabel('t');
ylabel('x(-t)');
title('Time-Reversed Signal');

% Plot even and odd components
subplot(3,1,3);
plot(t, x_even, 'LineWidth', 1.5);
hold on;
plot(t, x_odd, '--', 'LineWidth', 1.5);
grid on;
xlabel('t');
ylabel('Amplitude');
title('Even and Odd Components');
legend('Even Part','Odd Part');

% Check symmetry
if max(abs(x - x_reverse)) < 1e-10
    disp('The signal is EVEN.');
elseif max(abs(x + x_reverse)) < 1e-10
    disp('The signal is ODD.');
else
    disp('The signal is NEITHER EVEN NOR ODD.');
end