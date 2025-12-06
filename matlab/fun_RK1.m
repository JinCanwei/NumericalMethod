function [ts, ys] = fun_RK1(f, t0, y0, tend, dt)

ts = transpose(t0:dt:tend); 
ys = zeros(size(ts)); 
ys(1) = y0; 
for ii  = 1:length(ts)-1
    dydt = f(ts(ii), ys(ii)); 
    ys(ii+1) = ys(ii) + dydt * dt;

end
