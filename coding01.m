clc;
clear;

x_values = [0.1 0.5 5];

for k = 1:length(x_values)

    x = x_values(k);

    sum = 1;
    term = 1;
    n = 0;

    while true

        old_sum = sum;

        n = n + 1;
        term = term * x / n;

        sum = sum + term;

        error = abs((sum - old_sum)/sum)*100;

        if error < 0.005
            break;
        end

    end

    fprintf('x = %.1f\n', x);
    fprintf('e^x = %.4g\n', sum);
    fprintf('Number of terms = %d\n', n+1);
    fprintf('Approximate error = %.6f %%\n\n', error);

end
