clear; clc; close all

f = @(t, y) -2*y + t;

% Exact solution:
% y(t) = t/2 - 1/4 + (y0 + 1/4)*exp(-2t)
y_ana = @(t, y0) t/2 - 1/4 + (y0 + 1/4).*exp(-2*t);

% now we first think about RK1 
t0 = 0; 
y0 = 1; 
tend = 1; 
dt = 0.01; 
[tRK1, yRK1] = fun_RK1(f, t0, y0, tend, dt); 


fig1 = figure; 
ax1 = axes(fig1); 
hold(ax1, "on")
plot(ax1, tRK1, yRK1, 'rs')
plot(ax1, tRK1, y_ana(tRK1, y0), 'b-', LineWidth=1)

