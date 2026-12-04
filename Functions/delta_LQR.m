function delta = delta_LQR(beta, psi_dot, psi_ref)

global K 
global N

x = [beta; psi_dot];

delta = -K*x + N*psi_ref;

end