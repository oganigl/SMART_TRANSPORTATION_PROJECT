function [u] = solveMPC(dPsiRef,vx,betha,dpsi)

persistent oldu; 
if (isempty(oldu))
    oldu=0;
end

global Ts;
global m;
global Iz;
global lf;
global lr;
global Caf;
global Car;
global controller;
Ts = 0.01;
vx = max(vx, 0.5);   % avoid division by 0 (Vx_ini = 0 at t=0)

%%%%%%%%%%%% Construct matrix A %%%%%%%%%%%%%%
a= -(Caf+Car);
b= Caf*lf-Car*lr;
c= Car*(lr^2)+Caf*(lf^2);
A = [a/(m*vx), -1-(b/(m*vx*vx));
    -b/(Iz), -c/(Iz*vx)] ;
b1 = Caf/(m*vx);
b2 = (Caf*lf)/Iz;

B = [b1;
    b2];
Ad = eye(2)+Ts*A; 
Bd= Ts*B; 

%%%%%%%%%%% 
x0 =[betha;dpsi];

[solutions, errorcode] = controller(x0,dPsiRef,oldu,Ad,Bd);

Umpc = solutions{1};
Xmpc = solutions{2};

if errorcode ~= 0 || any(isnan(Umpc))   % solver failed: keep previous steering
    u = oldu;
    return;
end

%%%%%% assign the output %%%%%%
u = Umpc(1);
oldu = u; 


end

