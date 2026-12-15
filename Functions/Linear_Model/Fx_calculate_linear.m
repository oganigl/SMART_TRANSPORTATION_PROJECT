function Fx = Fx_calculate_linear(vx,w)
global Clambda Radius,

if (Radius*w >= vx)
    lambda = (Radius*w - vx) / max(abs(Radius*w), 1e-2);
else
    lambda = (Radius*w - vx) / max(abs(vx), 1e-2);
end
lambda = min(max(lambda, -1), 1);
Fx = Clambda * lambda;
end

