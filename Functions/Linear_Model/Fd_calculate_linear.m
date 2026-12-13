% function Fd = Fd_calculate_linear(vx)
% global m Cd Af Cr g rho theta
% 
% Fd = 0.5 * rho * Cd * Af * vx * abs(vx) + sign(vx) * Cr * m * g * cos(theta) + m * g * sin(theta);
% end

function Fd = Fd_calculate_linear(vx,theta)
global m Cd Af Cr g rho
Fd = 0.5 * rho * Cd * Af * vx * abs(vx) + sign(vx) * Cr * m * g * cos(theta) + m * g * sin(theta);

if ~isa(Fd,'double') || ~isscalar(Fd) || ~isreal(Fd) || ~isfinite(Fd)
    t = get_param('simulink_model','SimulationTime');
    error(['Fd_calc failed at t=%g | vx=%s (class %s, size %s) | Fd=%s (class %s) | ' ...
        'm=%s Cd=%s Af=%s Cr=%s g=%s rho=%s theta=%s'], ...
        t, mat2str(vx), class(vx), mat2str(size(vx)), mat2str(Fd), class(Fd), ...
        mat2str(m), mat2str(Cd), mat2str(Af), mat2str(Cr), mat2str(g), mat2str(rho), mat2str(theta));
end
end