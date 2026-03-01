clc
clearvars

function [N, iter_list, error_list] = newtons_method(n, t_0, tol, f, f_prim)
    iter_list = zeros(1, n);
    error_list = zeros(1,n-1);
    t_k = t_0;

    for i = 1:n
        temp = t_k - f(t_k)/f_prim(t_k);
        iter_list(i) = t_k;
        error = abs(t_k - temp);
        error_list(i) = error;
        if error < tol
            iter_list(i+1) = temp;
            iter_list(i+2:end) = [];
            error_list(i+1:end) = [];
            break
        end
        t_k = temp;
    end
    N = temp;
end

function [N, iter_list, error_list] = secant_method(n, t_0, t_1, tol, f)
    iter_list = zeros(1, n);
    error_list = zeros(1,n-1);
    t_k0 = t_0;
    t_k1 = t_1;
    iter_list(1) = t_k0;

    for i = 1:n
        temp = t_k1 - (t_k1-t_k0)/(f(t_k1)-f(t_k0))*f(t_k1);
        iter_list(i+1) = t_k1;
        error = abs(t_k1 - temp);
        error_list(i) = error;
        if error < tol
            iter_list(i+1) = temp;
            iter_list(i+2:end) = [];
            error_list(i+1:end) = [];
            break
        end
        t_k0 = t_k1;
        t_k1 = temp;
    end
    N = temp;
end

function list = konv(error_list, m) % m = konvergensordning
    n = length(error_list);
    list = zeros(1, n-1);
    for i = 1:(n-1)
        list(i) = error_list(i+1)/(error_list(i)^m);
    end
end

function dummy = uppgift_2()
    % a)
    format longG
    disp("a)")

    y = @(t,H) 9*exp(-1/2*t)*cos(4*t) - H;
    y_prim = @(t) -9/2*exp(-1/2*t)*cos(4*t) - 36*exp(-1/2*t)*sin(4*t);

    H_1 = 0.5;
    y1 = @(t) y(t, H_1);
    
    start_newton_1 = 5;
    [N_1, iter_list_1, error_list_1] = newtons_method(100, start_newton_1, 10^-8, y1, y_prim);
    
    disp("Startvärde: " + start_newton_1)
    disp("Antal iterationer: " + length(iter_list_1))
    t_H = N_1

    konv(error_list_1, 2)


    % Plot the function to see roots and have a reasonable starting guess
    zero_konst = @(t) 0;
    y_0 = @(t) y(t, 0);
    fplot(y_0)
    hold on 
    fplot(zero_konst)
    plot(1.539706933155768, 4.1355432362, "ys")

    % b)
    disp("b)")
    
    t_0 = 5;
    t_1 = 4.99;
    [N_2, iter_list_2, error_list_2] = secant_method(100, t_0, t_1, 10^-8, y1);

    disp("Startvärde 1: " + t_0)
    disp("Startvärde 2: " + t_1)
    disp("Antal iterationer: " + length(iter_list_2))
    t_H = N_2

    konv(error_list_2, 2)
    
    % c)
    disp("c)")

    start_newton_2 = 1;
    H_2 = 4.1355432362;
    y2 = @(t) y(t, H_2);
    [N_3, iter_list_3, error_list_3] = newtons_method(100, start_newton_2, 10^-8, y2, y_prim);
    
    disp("Startvärde 1: " + start_newton_2)
    disp("Antal iterationer: " + length(iter_list_3))
    t_H = N_3

    konv(error_list_3, 1)

    % d) 
end

uppgift_2()