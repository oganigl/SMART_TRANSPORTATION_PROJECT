function save_plot(file_name, plot_title, x_label, y_label, times, signals, legends)
% SAVE_PLOT Plots multiple signals and saves the figure to images/
%
% Usage example:
%   save_plot('plot_1.png', 'Vehicle Velocity', 'Time [s]', 'Velocity [m/s]', ...
%             {out.tout, out.tout}, {vx1, vx2}, {'Linear Model', 'Nonlinear Model'});

% 1. Create images/ folder if it does not exist
if ~exist('images', 'dir')
    mkdir('images');
end

% 2. Plot
figure('Color', 'w'); hold on; grid on;
for i = 1:length(signals)
    plot(times{i}, signals{i}, 'LineWidth', 1.8);
end

title(plot_title);
xlabel(x_label);
ylabel(y_label);
if ~isempty(legends)
    legend(legends, 'Location', 'best');
end

% 3. Save image
exportgraphics(gcf, fullfile('images', file_name), 'Resolution', 300);
disp(['Saved to: images/' file_name]);
end