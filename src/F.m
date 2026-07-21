function s = F(t)
    % evaluate: F(x) = 1 + integral [0, ln(x)] of sin(e^t) dt
    % the integral is approximated by simpson's 1/3 rule

    a = 0;
    N = 100;

    func = @(x) sin(exp(x));

    % support both scalar and vector
    s = zeros(size(t));

    for i = 1:length(t)
        % upper bound of integral
        b = log(t(i));

        [I, ~, ~] = func_func_simpson_1_3(a, b, N, func);
        s(i) = 1 + I;
    end
end