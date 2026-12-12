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

vx = max(vx,0.5);
%%%%%%%%%%%% Construct matrix A %%%%%%%%%%%%%%
% a= -(Caf+Car);
% b= Caf*lf-Car*lr;
% c= Car*(lr^2)+Caf*(lf^2);
% 
% A = [a/(m*vx), -vx-(b/(m*vx));
%     -b/(Iz*vx), -c/(Iz*vx)] ;
% Ad = eye(2)+Ts*A; 
% B = [Caf/(m*vx); (Caf*lf)/Iz];
% Bd =  Ts*B;

a = -(Caf+Car);
b =  Caf*lf - Car*lr;
c =  Car*lr^2 + Caf*lf^2;

A = [ a/(m*vx),   -1 - b/(m*vx^2);
    -b/Iz,       -c/(Iz*vx)      ];
Ad = eye(2) + Ts*A;
B  = [Caf/(m*vx); Caf*lf/Iz];
Bd = Ts*B;
%%%%%%%%%%% 
x0 =[betha;dpsi];

[solutions] = controller(x0,dPsiRef,oldu,Ad,Bd);

Umpc = solutions{1};
Xmpc = solutions{2};


%%%%%% assign the output %%%%%%
u = Umpc(1);
oldu = u; 


end

