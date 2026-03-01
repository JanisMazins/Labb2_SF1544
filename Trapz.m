clc
clearvars
function I = trapezoid(g, a, b, N, x)
    h = (b(x)-a)/N;
    sum_g = 0;
    x_val = a;

    for i = 1:N+1
        sum_g = sum_g + h*g(x_val);
        x_val = x_val + h;
    end

    I = sum_g - (h/2)*(g(a) + g(b(x)));
end

function [N_vals, f_vals] = disc_plot(f, N1, N2)
    N_vals = N1:N2;
    f_vals = zeros(1, N2-N1+1);
    for i = 1:(N2-N1+1)
        f_vals(i) = f(N_vals(i));
    end
end

% a)
g = @(t) (2/sqrt(pi))*exp(-t^2);
a = 0;
b = @(x) x;
    
error = @(x, N) abs(trapezoid(g, a, b, N, x) - erf(x));
error_lim = @(x, N) x^3/(N^2*3*sqrt(pi)); % C = -4/sqrt(pi)

error_a1 = @(N) error(0.11, N);
error_a2 = @(N) error(0.32, N);
error_a3 = @(N) error(1.14, N);

[N_vals1, f_vals1] = disc_plot(error_a1, 10, 1000);
[N_vals2, f_vals2] = disc_plot(error_a2, 10, 1000);
[N_vals3, f_vals3] = disc_plot(error_a3, 10, 1000);

f1 = figure(name="a)");
figure(f1);

plot(N_vals1, f_vals1, "s")
hold on
plot(N_vals2, f_vals2, "o")
plot(N_vals3, f_vals3, "*")
fplot(@(N) error_lim(0.11, N))
fplot(@(N) error_lim(0.32, N))
fplot(@(N) error_lim(1.14, N))

set(gca(), 'XScale', 'log', 'YScale', 'log')
xlim([10, 10^3])
ylim([10^-10, 10^-3])

legend("|E|: x=0.11", "|E|: x=0.32", "|E|: x=1.14", ...
       "|E|_max: x=0.11", "|E|_max: x=0.32", "|E|_max: x=1.14")

% b)
error_b1 = @(x) error(x, 50);
error_b2 = @(x) error(x, 120);
error_b3 = @(x) error(x, 400);

f2 = figure(name="b)");
figure(f2);

fplot(error_b1)
hold on
fplot(error_b2)
fplot(error_b3)

set(gca(), 'YScale', 'log')
xlim([0, 6])
ylim([10^-16, 10^-4])

%disp("test")
%I_test = trapezoid(g, a, b, 100, 0.2)
%delta_test = abs(I_test - erf(0.2))