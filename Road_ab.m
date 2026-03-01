clc
clearvars
function [v0, iter_lista] = newtons_method(v0, rA, rB, LA, LB, n, tol)
    iter_lista = zeros(2, n);
    F = @(x) [(x(1) - rA(1))^2 + (x(2) - rA(2))^2 - LA^2;
             (x(1) - rB(1))^2 + (x(2) - rB(2))^2 - LB^2];
    J = @(x) [2*(x(1) - rA(1)), 2*(x(2) - rA(2));
              2*(x(1) - rB(1)), 2*(x(2) - rB(2))];

    for i = 1:n
        temp = v0;
        v0 = v0 - J(v0)\F(v0);
        iter_lista(:, i) = temp;
        if abs(v0-temp) < tol
            iter_lista(:, i+1) = v0;
            iter_lista(:, i+2:end) = [];
            break
        end
    end
end

function dummy = draw_circles(rA, rB, LA, LB)
    x1 = @(t) rA(1) + LA*cos(t);
    y1 = @(t) rA(2) + LA*sin(t);

    x2 = @(t) rB(1) + LB*cos(t);
    y2 = @(t) rB(2) + LB*sin(t);

    hold on
    fplot(x1, y1)
    plot(rA(1), rA(2), ".")

    fplot(x2, y2)
    plot(rB(1), rB(2), ".")
end

function c = inter_coeff(points_list)
    x_list = points_list(:, 1)';
    y_vect = points_list(:, 2);
    A = fliplr(vander(x_list));
    c = A\y_vect;
end

%% Loopfunktioner

function dummy = circles_loop(coords_list)
    for i = 1:height(coords_list)
        rA = coords_list(i, 1:2);
        rB = coords_list(i, 3:4);
        LA = coords_list(i, 5);
        LB = coords_list(i, 6);
        draw_circles(rA, rB, LA, LB)
    end
end

function dummy = plot_points(points_list)
    for i = 1:height(points_list)
        x = points_list(i, 1);
        y = points_list(i, 2);
        plot(x, y, "r*")
    end
end

function root_list = newton_loop(coords_list, v0_list, n, tol)
    H = height(coords_list);
    root_list = zeros(H, 2);
    for i = 1:H
        v0 = v0_list(i, :)';
        rA = coords_list(i, 1:2);
        rB = coords_list(i, 3:4);
        LA = coords_list(i, 5);
        LB = coords_list(i, 6);

        [root, ~] = newtons_method(v0, rA, rB, LA, LB, n, tol);

        root_list(i,:) = root';
    end
end

function p = polynomial(C)
    deg = height(C);
    p = @(x) 0;
    for i = 1:deg
        p = @(x) p(x) + C(i)*x^(i-1);
    end
end

%% uppgiftslösningar
function dummy = check_start_value(coords_list)
    f1 = figure();
    figure(f1)
    circles_loop(coords_list)
    axis equal
end

function dummy = uppgift_3()
    % a)
    disp("a)")
    coords_list = [[170, 950], [160, 1008], 60, 45;
                   [420, 2400], [370, 2500], 75, 88;
                   [670, 1730], [640, 1760], 42, 57];

    v0_list = [[200, 1000];
               [450, 2500];
               [700, 1750]];

    check_start_value(coords_list)

    [root_list] = newton_loop(coords_list, v0_list, 10, 10^-8)

    plot_points(root_list)

    % b)
    disp("b)")
    format longG
    points_list = [[0,0];
                   root_list;
                   [1020, 0]];

    C = inter_coeff(points_list);
    p = polynomial(C);

    disp("c1 = " + C(2))

    f2 = figure();
    figure(f2)
    hold on
    fplot(p)
    plot_points(points_list)
    xlim([0, 1020])
    ylim([-100, 2600])
end

uppgift_3()