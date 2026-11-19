clc;
clear all;
close all;

x = [1 2 3 2 1];

x_rev = fliplr(x);

disp('Original Signal:');
disp(x);

disp('Reversed Signal:');
disp(x_rev);

if isequal(x, x_rev)
    disp('The signal is symmetric');
else
    disp('The signal is not symmetric');
end