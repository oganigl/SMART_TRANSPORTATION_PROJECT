% Model data
nx = 2; % Number of states
nu = 1; % Number of inputs

% MPC data
Q = 1;
R = 2;
N = 7;

C = [1 0];


u = sdpvar(repmat(nu,1,N),repmat(1,1,N));
x = sdpvar(repmat(nx,1,N+1),repmat(1,1,N+1));
r= sdpvar(1,1);
Ad= sdpvar(2,2);
Bd= sdpvar(2,1);

constraints = [];
objective = 0;
for k = 1:N
    objective = objective + (C*x{k}-r)'*Q*(C*x{k}-r) + u{k}'*R*u{k};
    constraints = [constraints, x{k+1} == Ad*x{k} + Bd*u{k}];
    constraints = [constraints, -25 <= u{k}<= 25];
end

controller = optimizer(constraints, objective,[],{x{1},r,Ad,Bd},[u{:}]);