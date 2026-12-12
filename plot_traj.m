x = out.x_nonlinear_mpc.Data;
y = out.y_nonlinear_mpc.Data;



figure;
plot(x, y, 'b', 'LineWidth', 1.5);
hold on;


grid on;
axis equal;
xlabel('X position (m)');
ylabel('Y position (m)');
title('Nonlinear MPC Trajectory');
legend('Trajectory');