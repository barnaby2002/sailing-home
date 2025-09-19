function generate_printouts

% Constants
mu = 398600; % Earth's gravitational parameter (km^3/s^2)
R_earth = 6378.1; % Earth's radius (km)
day = 86400; % Seconds in a day
year = 365.25 * day; % Seconds in a year
len = 1 * day; % Simulation length

% Initial osculating elements
y0 = [-6045, -3490, 2500, -3.457, 6.618, 2.533]';
[h0, e0, W0, i0, w0, T0] = coe_from_sv(y0(1:3), y0(4:6), mu);
coe0 = [h0, e0, W0, i0, w0, T0];

msat = 200; % Satellite mass (kg)
JD0 = julian_date(0, 0); % Initial Julian date

% Perturbation scenarios
perturbation_labels = {
    "No Perturbations", ...
    "Solar Radiation Only", "Zonal Harmonic J2 Only", "Atmospheric Drag Only", ...
    "Lunar Gravity Only", "Solar Gravity Only", "All Perturbations"
};
perturbations = [
    0 0 0 0 0; % No Perturbations
    1 0 0 0 0; % Solar Radiation Only
    0 1 0 0 0; % Zonal Harmonic J2 Only
    0 0 1 0 0; % Atmospheric Drag Only
    0 0 0 1 0; % Lunar Gravity Only
    0 0 0 0 1; % Solar Gravity Only
    1 1 1 1 1  % All Perturbations
];

% Preallocate arrays
num_scenarios = size(perturbations, 1);
times = cell(num_scenarios, 1);
states = cell(num_scenarios, 1);

% Run simulations for each perturbation scenario
% for i = 1:num_scenarios
i = 1;
    disp('Running Simulations');
    [times{i}, states{i}] = coe_to_trajectory(coe0, msat, len, mu, JD0, "test", perturbations(i, :)', true);
    disp('Done!');
% end

disp(times)
disp(states)

% Pad arrays to match lengths
[times, states] = pad_and_stack_arrays(times, states);

% Compute COEs for each scenario
coes = compute_coes(states, mu);

% Generate plots for each scenario
% for i = 1:num_scenarios
i = 1;
    % disp(coes(:,:,i))
    % generate_plots(times(i, :), states(:, :, i), coes(:, :, i), mu, msat, R_earth, perturbation_labels{i}, i);
% end

disp("Simulations and plotting complete!");

end

function [padded_times, stacked_states] = pad_and_stack_arrays(times, states)
    % Determine maximum length across all scenarios for times
    max_len_times = max(cellfun(@length, times));

    % Determine maximum length across all scenarios for states
    max_len_states = max(cellfun(@(x) size(x, 2), states));

    % Preallocate arrays with maximum dimensions found
    num_scenarios = numel(times);
    
    % Pad and stack time matrices into a 3D array
    padded_times = zeros(num_scenarios, max_len_times);
    for i = 1:num_scenarios
        current_len = length(times{i});
        padded_times(i, 1:current_len) = times{i};
    end

    % Pad and stack state matrices into a 3D array
    num_rows_states = size(states{1}, 1); % Assuming all states have the same number of rows
    stacked_states = zeros(num_rows_states, max_len_states, num_scenarios);
    for i = 1:num_scenarios
        current_state = states{i};
        current_len = size(current_state, 2);
        stacked_states(:, 1:current_len, i) = current_state;
    end

    % Return the final padded and stacked arrays
end


function coes = compute_coes(states, mu)
    % Preallocate COE array
    num_scenarios = size(states, 3);
    coes = zeros(size(states));

    % Compute COEs for each scenario
    for i = 1:num_scenarios
        position = states(:, 1:3, i);
        velocity = states(:, 4:6, i);
        position = position';
        velocity = velocity';
        [h, e, RA, incl, w, TA] = coe_from_sv(position, velocity, mu);
        coes(:, :, i) = [h; e; RA; incl; w; TA]';
    end
end

function generate_plots(t, s, coes, mu, msat, R_earth, title_text, figure_num)
    
    % Filter valid indices
    valid = t ~= 0;

    coes = coes';
    s = s';

    t = t(valid);
    coes = coes(:, valid);
    

    % Extract orbital parameters
    positions = s(1:3, :);
    velocitys = s(4:6, :);
    r = vecnorm(positions);
    v = vecnorm(velocitys);

    % Orbital elements
    h = coes(1, :); h0 = h(1);
    e = coes(2, :); e0 = e(1);
    RA = coes(3, :); RA0 = RA(1);
    incl = rad2deg(coes(4, :)); incl0 = incl(1);
    w = rad2deg(coes(5, :)); w0 = w(1);

    % Derived parameters
    perigee = h.^2 / mu .* (1 ./ (1 + e)) - R_earth;
    apogee = h.^2 / mu .* (1 ./ (1 - e)) - R_earth;
    a = 0.5 * (perigee + apogee + 2 * R_earth); a0 = a(1);
    period = 2 * pi / sqrt(mu) * a.^1.5; period0 = period(1);

    kinetic = 0.5 * msat * v.^2;
    potential = -mu * msat ./ r;
    mech = kinetic + potential;
    mech0 = mech(1);

    % Ensure mech matches length of t
    if length(mech) ~= length(t)
        mech = mech(1:length(t));
        mech0 = mech(1);
    end

    % Create figure
    figure(figure_num+1);
    set(gcf, 'PaperUnits', 'inches', 'PaperPosition', [0, 0, 8.5, 11]);
    set(gcf, 'PaperPositionMode', 'auto');
    sgtitle(title_text);

    % Subplots
    subplot_titles = {
        'Specific Angular Momentum (h)', 'Eccentricity (e)', 'Inclination (i)', ...
        'Right Ascension of Ascending Node (\Omega)', 'Argument of Periapsis (\omega)', ...
        'Semi-Major Axis (a)', 'Orbital Period (T)', 'Mechanical Energy (E)'
    };
    ylabels = {'\Delta h (km^2/s)', '\Delta e', '\Delta i (deg)', '\Delta \Omega (deg)', ...
               '\Delta \omega (deg)', '\Delta a (km)', '\Delta T (s)', '\Delta Energy (MJ)'};
    data = {h, e, incl, RA, w, a, period, mech};
    data0 = {h0, e0, incl0, RA0, w0, a0, period0, mech0};

    % Plotting loop
    for j = 1:8
        subplot(4, 2, j);
        plot(t/86400, data{j}- data0{j});
        title(subplot_titles{j});
        xlabel('Time (days)');
        ylabel(ylabels{j});
        grid on;
    end

    % Save figure (uncomment to enable)
    % print(gcf, '-dpdf', '-r300', 'figure.pdf');
end
