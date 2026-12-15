function [lambda] = lambda_calculate(w, vx)
%LAMBDA_CALCULATE Summary of this function goes here
%   Detailed explanation goes here

global Radius Clambda
if (Radius*w >= vx)
    lambda = (Radius*w - vx) / max(abs(Radius*w), 1e-2);
else
    lambda = (Radius*w - vx) / max(abs(vx), 1e-2);
end
lambda = min(max(lambda, -1), 1);
end