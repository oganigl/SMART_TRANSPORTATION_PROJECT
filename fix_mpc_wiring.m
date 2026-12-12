% Connect the MPC steering output (Fx_calc4) to the vehicle in place of Step3.
% Run this with simulink_model_non_linear_v2 open, then save the model.
mdl = 'simulink_model_non_linear_v2';
load_system(mdl);

% Remove Step3 -> delta inputs of the slip-angle muxes
delete_line(mdl, 'Step3/1', 'Mux18/2');
delete_line(mdl, 'Step3/1', 'Mux20/2');

% MPC steering -> delta inputs (Scope19 stays connected)
add_line(mdl, 'Fx_calc4/1', 'Mux18/2', 'autorouting', 'on');
add_line(mdl, 'Fx_calc4/1', 'Mux20/2', 'autorouting', 'on');

disp('MPC output now drives the steering (Mux18/2, Mux20/2).');
