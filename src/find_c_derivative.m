function c = find_c_derivative(a, b)
    % finding the point c that satisfies the derivative mean value theorem
    % F'(c) = (F(b) - F(a)) / (b - a)
    % derivative is approximated numerically using newton interpolation,
    % and the equation is solved using the secant method.

    if nargin < 1
        a = 2.5;
    end
    if nargin < 2
        b = 3.0;
    end

    % average slope of F on [a,b]
    slope = (F(b) - F(a)) / (b - a);

    % H(x) = F'(x) - average slope
    H = @(x) compute_derivative(x, a, b) - slope;
    x0 = a + 0.1 * (b - a);
    x1 = a + 0.9 * (b - a);

    err = 1e-8;
    Niter = 100;

    % solve H(x)=0
    [c, ~, ~] = func_func_secant(H, x0, x1, err, Niter);
end