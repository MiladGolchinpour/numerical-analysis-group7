clc;
clear;
close all;

% question interval
a = 2.5;
b = 3.0;

% part 1 -> integral mean value theorem

avg = compute_average(a, b);
c1 = find_c_integral(a, b);

% part 2 -> derivative mean value theorem

slope = (F(b) - F(a)) / (b - a);
c2 = find_c_derivative(a, b);

% results

fprintf('\n=======results=======\n');

fprintf('\nintegral mean value theorem\n');
fprintf('average value : %.10f\n', avg);
fprintf('c1            : %.10f\n', c1);
fprintf('F(c1)         : %.10f\n', F(c1));
fprintf('error         : %.2e\n', abs(F(c1)-avg));

fprintf('\nderivative mean value theorem\n');
fprintf('average slope : %.10f\n', slope);
fprintf('c2            : %.10f\n', c2);

d = compute_derivative(c2, a, b);

fprintf('F''(c2)        : %.10f\n', d);
fprintf('error         : %.2e\n', abs(d-slope));

% plots are generated and saved as png
% uncomment the line below to regenerate them
% plot_results(a, b, c1, c2, avg, slope);