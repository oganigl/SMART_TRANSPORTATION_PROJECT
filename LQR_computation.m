global m Iz lf lr Calpha_f Calpha_r



% LQR parameters
vx = 10;

Q = diag([10 100]);
R = 1;



% Compute controller
[A, B, K, N] = LQR_design(Q, R, vx);

% Display results
disp('A ='); disp(A);
disp('B ='); disp(B);
disp('K ='); disp(K);
disp('N ='); disp(N);