function lambda_ff = Feed_Forward(vx,sin_,lambda)
global rho  Af  Cr  theta Clambda m g Cd
theta_hat = theta + (5*theta/100)*sin_;
uff = 0.5 * rho * Cd * Af * abs(vx)*vx + Cr * m * g * cos(theta_hat) + m * g * sin(theta_hat);
lambda_ff = lambda + uff/Clambda;
end