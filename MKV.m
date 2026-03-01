clc
clearvars

function [E, error_list] = avg_error(b, t ,f)
     N = length(t);
     E = 0;
     error_list = zeros(N, 1);
     for i = 1:N
        delta = b(i) - f(t(i));
        E = E + delta^2;
        error_list(i) = abs(delta);
     end
     E = E/N;
end

function [x1, gauss_newton_list] = gauss_newton(r, j, x_init, n, tol)
    x0 = x_init;
    gauss_newton_list = zeros(height(x0), n);

    for i = 1:n
        gauss_newton_list(:,i) = x0;
        A = j(x0(1), x0(2), x0(3), x0(4), x0(5));
        r_ev = r(x0(1), x0(2), x0(3), x0(4), x0(5));
        x1 = x0 - (A'*A)\(A')*r_ev;

        if abs(x0-x1) < tol
            gauss_newton_list(i+1) = x1;
            break
        end
        x0 = x1;
    end
end

%% Uppgift 1


function dummy = uppgift_1()
    load("dollarkurs.mat")
% a)
    b = USDSEK;
    disp("a)")
    format longG

    u = ones(730, 1);
    t = (1:730)';

    A = [u, t];
    x = (A'*A)\(A'*b);

    y1 = @(t) x(1) + x(2)*t;

    [E1, error_list_1] = avg_error(b, t, y1);
    disp("Medelkvadratfelet blir: " + E1)
    disp("c0 = " + x(1))
    disp("c1 = " + x(2))

    f1 = figure(name = "Dollarkurs vs. anpassning");
    f2 = figure(name = "Plottade felen");

    figure(f1)
    plot(t, b)
    hold on
    fplot(y1)

    figure(f2)
    plot(t, error_list_1)
    
% b)
    disp("b)")
    x_mat = A\b;
    x_delta = x - x_mat;
    A_cond = cond(A);

    disp("Skillnaden i c_0 är: " + x_delta(1))
    disp("Skillnaden i c_1 är: " + x_delta(2))
    disp("cond(A) = " + A_cond)

% c)
    disp("c)")
    L = 400;
    
    sin_col = sin(2*pi/L*t);
    cos_col = cos(2*pi/L*t);

    A_trig = [u, t, sin_col, cos_col];
    x_trig = (A_trig'*A_trig)\(A_trig'*b);

    y2 = @(t) x_trig(1) + x_trig(2)*t + x_trig(3)*sin(2*pi/L*t) + x_trig(4)*cos(2*pi/L*t);

    figure(f1)
    fplot(y2)

    [E2, error_list_2] = avg_error(b, t, y2);
    disp("Medelkvadratfelet blir: " + E2)
    disp("d0 = " + x_trig(1))
    disp("d1 = " + x_trig(2))
    disp("d2 = " + x_trig(3))
    disp("d3 = " + x_trig(4))

    figure(f2)
    hold on
    plot(t, error_list_2)
    legend("Fel i linjär modell", "Fel i trigonometrisk modell")

% d) 
    disp("d)")
    y_temp = @(d0, d1, d2, d3, L1, tn) d0 + d1*tn + d2*sin(2*pi*tn/L1) + d3*cos(2*pi*tn/L1);
    r = @(d0, d1, d2, d3, L1) b - y_temp(d0, d1, d2, d3, L1, t);

    dydd0 = ones(730, 1);
    dydd1 = @(d0, d1, d2, d3, L1, tn) tn;
    dydd2 = @(d0, d1, d2, d3, L1, tn) sin(2*pi*tn/L1);
    dydd3 = @(d0, d1, d2, d3, L1, tn) cos(2*pi*tn/L1);
    dydL1 = @(d0, d1, d2, d3, L1, tn) ((2*pi*tn)/(L1^2)).*(d3*sin(2*pi*tn/L1) - d2*cos(2*pi*tn/L1));

    j = @(d0, d1, d2, d3, L1) -[dydd0, dydd1(d0, d1, d2, d3, L1, t), dydd2(d0, d1, d2, d3, L1, t), dydd3(d0, d1, d2, d3, L1, t), dydL1(d0, d1, d2, d3, L1, t)];
    
    x_init = [x_trig; L];
    
    [xnl, gauss_newton_list] = gauss_newton(r, j, x_init, 10, 10^-8);
    
    y3 = @(tn) y_temp(xnl(1), xnl(2), xnl(3), xnl(4), xnl(5), tn);
    [E3, error_list_3] = avg_error(b, t, y3);
    disp("Medelkvadratfelet blir: " + E3)
    disp("d0 = " + xnl(1))
    disp("d1 = " + xnl(2))
    disp("d2 = " + xnl(3))
    disp("d3 = " + xnl(4))
    disp("L = " + xnl(5))

    y3_eval = @(tn) xnl(1) + xnl(2)*tn + xnl(3)*sin(2*pi*tn/xnl(5)) + xnl(4)*cos(2*pi*tn/xnl(5));
    figure(f1)
    fplot(y3_eval)
    legend("Valutakursen", "Linjära anpassningen", "Trigonometriska anpassningen (L=" + L + ")", "Olinjär anpassning L=" + xnl(5))
end

uppgift_1()