function avg = compute_average(a, b)
    % compute the average value of F(x) over the interval [a, b]
    % the integral is evaluated using simpson's 1/3 rule

    N = 1000;

    % (1 / (b - a)) * integral [a, b] of F(x) dx
    [I, ~, ~] = func_func_simpson_1_3(a, b, N, @F);
    avg = I / (b - a);
end