function dF = compute_derivative(x_eval, a, b, n)
    % approximate the derivative of F(x) using newton divided difference

    if nargin < 2
        a = 2.5;
    end
    if nargin < 3
        b = 3.0;
    end
    if nargin < 4
        n = 20;
    end

    % interpolation nodes
    x = linspace(a, b, n);
    y = F(x);

    % divided difference table
    N = length(x);
    A = zeros(N);
    A(:,1) = y';

    for j = 2:N
        for i = j:N
            A(i,j) = (A(i,j-1) - A(i-1,j-1)) / (x(i) - x(i-j+1));
        end
    end

    % newton polynomial coefficients
    coeff = diag(A);

    % the derivative of the interpolation polynomial
    dF = zeros(size(x_eval));

    for k = 1:length(x_eval)
        dF(k) = newton_derivative(x_eval(k), x, coeff);
    end
end


function dp = newton_derivative(x, nodes, coeff)
    N = length(coeff);

    if N == 1
        dp = 0;
        return
    end

    product = 1;
    derivative = 0;

    dp = 0;

    for i = 1:N
        dp = dp + coeff(i) * derivative;

        if i < N
            derivative = derivative * (x - nodes(i)) + product;
            product = product * (x - nodes(i));
        end
    end
end