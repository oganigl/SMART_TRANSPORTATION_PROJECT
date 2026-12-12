global Ts m Iz lf lr Caf Car controller

% Model data
nx = 2;
nu = 1;

% MPC values
Q = 1;
R = 1;
N = 7;

u = sdpvar(repmat(nu,1,N), repmat(1,1,N));
x = sdpvar(repmat(nx,1,N+1), repmat(1,1,N+1));

x0_param = sdpvar(2,1);     
dPsiRef_param = sdpvar(1,1); 
oldu_param = sdpvar(1,1);  
Ad_param = sdpvar(2,2,'full');
Bd_param = sdpvar(2,1,'full');
C =  [0 1];

constraints = [];
objective = 0;
for k = 1:N
    constraints = [constraints, x{k+1} == Ad_param*x{k} + Bd_param*u{k}];
    error_x = x{k+1} - [0; dPsiRef_param];
    % objective = objective + (C*error_x)'*Q*(C*error_x) + norm(R*u{k},1);

    objective = objective + (C*error_x)'*Q*(C*error_x) + u{k}'*R*u{k};
    constraints = [constraints, -deg2rad(25) <= u{k} <= +deg2rad(25)];
end


parameters_in = {x{1}, dPsiRef_param, oldu_param, Ad_param, Bd_param};
solutions_out = {[u{:}], [x{:}]};

ops = sdpsettings('verbose', 0);
controller = optimizer(constraints, objective, ops, parameters_in, solutions_out);

