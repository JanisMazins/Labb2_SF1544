clc
clearvars
load("roadcoord.mat")
load("roadcoord2.mat")

function c = inter_coeff(points_list)
    x_list = points_list(:, 1)';
    y_vect = points_list(:, 2);
    A = fliplr(vander(x_list));
    c = A\y_vect;
end

function dummy = plot_points(points_list)
    for i = 1:height(points_list)
        x = points_list(i, 1);
        y = points_list(i, 2);
        plot(x, y, "r*")
    end
end

function p = polynomial(C)
    deg = height(C);
    p = @(x) 0;
    for i = 1:deg
        p = @(x) p(x) + C(i)*x^(i-1);
    end
end

% c)
disp("c)")
points_list_1 = [x', y']

C1 = inter_coeff(points_list_1);
p1 = polynomial(C1);

f1 = figure();
figure(f1)

hold on
plot_points(points_list_1)
fplot(p1)
xlim([-1, 1])
ylim([0, 1])

f2 = figure();
figure(f2)

hold on
xx = linspace(-1, 1, 200); 
v = interp1(x, y, xx); 
plot(xx, v, 'r')
fplot(p1)
plot_points(points_list_1)
xlim([-1, 1])
ylim([0, 1])

% d)
disp("d)")
points_list_2 = [x2', y2']

C2 = inter_coeff(points_list_2);
p2 = polynomial(C2);

f3 = figure();
figure(f3)

hold on
plot_points(points_list_2)
fplot(p2)
xlim([-1, 1])
ylim([0, 1])

f4 = figure();
figure(f4)

hold on
plot(xx, v, 'r')
fplot(p1)
plot_points(points_list_2)
fplot(p2)
xlim([-1, 1])
ylim([0, 1])