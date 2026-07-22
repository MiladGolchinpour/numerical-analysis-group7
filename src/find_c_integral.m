function c = find_c_integral(a, b)
    % finding the point c that satisfies the integral mean value theorem
    % F(c) = (1 / (b - a)) * integral [a, b] of F(x) dx
    % the equation is solved using the bisection method

    if nargin < 1
        a = 2.5;
    end
    if nargin < 2
        b = 3.0;
    end

    % average value of F on the interval
    avg = compute_average(a, b);

    % defining H(x) = F(x) - average value
    H = @(x) F(x) - avg;

    % finding the root of H(x)
    err = 1e-8;
    Niter = 100;
    [c, ~, ~] = func_func_bisection(H, a, b, err, Niter);
end