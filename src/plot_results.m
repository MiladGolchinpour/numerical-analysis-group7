function plot_results(a, b, c1, c2, avg, slope)
    x = linspace(a, b, 100);

    y = zeros(size(x));
    dy = zeros(size(x));

    for i = 1:length(x)
        y(i) = F(x(i));
        dy(i) = compute_derivative(x(i), a, b);
    end

    % plot 1

    figure;

    plot(x, y, 'b', 'LineWidth', 2);
    hold on;

    plot(c1, F(c1), 'ro', 'MarkerSize', 8, 'LineWidth', 2);

    plot([a b], [avg avg], 'k--', 'LineWidth', 1.5);

    grid on;
    xlabel('x');
    ylabel('F(x)');
    title('integral mean value theorem');
    legend('F(x)', 'c_1', 'average value');

    % plot 2

    figure;

    plot(x, dy, 'b', 'LineWidth', 2);
    hold on;

    d = compute_derivative(c2, a, b);

    plot(c2, d, 'ro', 'MarkerSize', 8, 'LineWidth', 2);

    plot([a b], [slope slope], 'k--', 'LineWidth', 1.5);

    grid on;
    xlabel('x');
    ylabel('F''(x)');
    title('mean value theorem for derivatives');
    legend('F''(x)', 'c_2', 'average slope');
end