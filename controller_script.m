global controller
% Model data
nx = 2; % Number of states
nu = 1; % Number of inputs

% MPC data
Q = 1;
Rmpc = 2;
N = 7;

C = [0 1];


u = sdpvar(repmat(nu,1,N),repmat(1,1,N));
x = sdpvar(repmat(nx,1,N+1),repmat(1,1,N+1));
r= sdpvar(1,1);
oldu_param= sdpvar(1,1);
Ad= sdpvar(2,2,'full');
Bd= sdpvar(2,1,'full');

constraints = [];
objective = 0;
for k = 1:N
    objective = objective + (C*x{k}-r)'*Q*(C*x{k}-r) + u{k}'*Rmpc*u{k};
    constraints = [constraints, x{k+1} == Ad*x{k} + Bd*u{k}];
    constraints = [constraints, -deg2rad(25) <= u{k}<= deg2rad(25)];
end

controller = optimizer(constraints, objective,[],{x{1},r,oldu_param,Ad,Bd},{[u{:}], [x{:}]});