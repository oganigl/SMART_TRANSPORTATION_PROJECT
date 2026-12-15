%% Q5 - nonlinear model, FD active, 3 roads x 3 slopes, 5 deg step at 20 m/s
clear; close all;
run('Vehicle_Params.m');
mdl = 'simulink_model';
load_system(mdl);

roads  = {udry, uwet, uice};
nus    = [1 0.5 0.1];              % Pacejka road factor (handout)
names  = {'dry','wet','ice'};
slopes = [-5 0 5];                 % degrees
colors = [0.85 0.33 0.10; 0 0.45 0.74; 0.47 0.67 0.19];
lines  = {'-','--',':'};

vx0 = 20;
Vx_ini = vx0; Fd_activate = 1; delta_input = deg2rad(5);
step_sim = 1; w_step_sim = 0;

figure('Color','w'); hold on; grid on; axis equal; leg = {};
for i = 1:3
    for j = 1:3
        road  = roads{i};  v = nus(i);
        theta = deg2rad(slopes(j));
        % wheel speed that holds 20 m/s: Fx(lambda) = FD
        [w_input, ok] = omegaForSpeed(vx0, theta, road, m, g, rho, Cd, Af, Cr, Radius);
        out = sim(mdl, 'StopTime', '10');
        x = squeeze(out.x_nl.Data);  y = squeeze(out.y_nl.Data);
        vxe = out.Vx_nl.Data(end);
        plot(x, y, lines{j}, 'Color', colors(i,:), 'LineWidth', 1.8);
        leg{end+1} = sprintf('%s, \\theta = %+d°', names{i}, slopes(j));
        fprintf('%s %+d deg: w = %.2f rad/s, feasible = %d, vx end = %.2f m/s\n', ...
            names{i}, slopes(j), w_input, ok, vxe);
    end
end
xlabel('x [m]'); ylabel('y [m]'); legend(leg, 'Location', 'eastoutside');
title('Q5: nonlinear model, F_D active, \delta = 5° step at 20 m/s');

%% wheel speed giving Fx = FD at speed vx (Burckhardt, front axle FN = mg/2)
function [w, ok] = omegaForSpeed(vx, th, c, m, g, rho, Cd, Af, Cr, R)
mu  = @(l) sign(l).*(c(1)*(1 - exp(-abs(l)*c(2))) - abs(l)*c(3));
FN  = m*g/2;
FD  = 0.5*rho*Cd*Af*vx^2 + Cr*m*g*cos(th) + m*g*sin(th);
lpk = log(c(1)*c(2)/c(3))/c(2);           % slip at max friction
ok  = abs(FD) <= mu(lpk)*FN;              % enough grip to hold the speed?
if ~ok
    lam = sign(FD)*lpk;                   % not enough grip: use max traction
elseif FD >= 0
    lam = fzero(@(l) mu(l)*FN - FD, [0 lpk]);
else
    lam = fzero(@(l) mu(l)*FN - FD, [-lpk 0]);   % downhill: braking slip
end
if lam >= 0, w = vx/(R*(1 - lam)); else, w = vx*(1 + lam)/R; end
end