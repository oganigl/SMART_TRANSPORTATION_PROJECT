function [uff] = feed_forward_calculate(sin_calc,slope,vx)
global m Cd Af Cr g rho theta
%FEED_FORWARD_CALCULATE Summary of this function goes here
%   Detailed explanation goes here
estimated_slope = slope + (5*slope/100)*sin_calc;

uff= 0.5 * rho * Cd * Af * vx * vx +Cr * m * g * cos(estimated_slope) + m * g * sin(estimated_slope);
end