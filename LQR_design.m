function [A, B, K, N] = LQR_design(Q, R, vx)
global m Iz lf lr Caf Car


A = [-(Caf+Car)/(m*vx), -1+(Car*lr-Caf*lf)/(m*vx^2);
    (Car*lr-Caf*lf)/Iz, -(Caf*lf^2+Car*lr^2)/(Iz*vx)];

B = [Caf/(m*vx); Caf*lf/Iz];

C = [0 1];



% LQR CONTROLLER
K = lqr(A, B, Q, R);

% FEEDFORWARD GAIN
N = -inv(C*inv(A-B*K)*B);


end