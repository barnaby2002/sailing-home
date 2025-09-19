function simulation_results = run_sail_simulations(n, coe, msat, length, mu, initial_julian_day, ~, perturbations)
    % Results matrix initialization
    % Each row will contain: boom length (sqrt(As)), Simulation Time Array, State Trajectory Array
    results = struct('boomlength', [], 'Times', {}, 'States', {});

    % Define a range of sail areas for the simulations
    min_length = 0;   % Minimum boom length in m
    max_length = 100;   % Maximum boom length in m
    boom_lengths = linspace(min_length, max_length, n); % Generate n sail sizes

    for i = 1:n
        boom_length = boom_lengths(i);

        opts = odeset('Reltol',1e-12,'AbsTol',1e-12,'Stats','on', 'Event', @altitude_event);

        [times, states] = coe_to_trajectory(coe, msat, length, mu, initial_julian_day, perturbations, boom_length, opts);

        % Store results in the struct
        results(i).boomlength = boom_length;
        results(i).Times = times;
        results(i).States = states;
    end
    simulation_results = results;
end

clear
clc
close all

% Constants and parameters
mu = 398600; % Earth's gravitational parameter, km^3/s^2
R_earth = 6378.1; % Earth's radius in km
msat = 260; % Mass of satellite, kg (example)
length = 31556952 * 1; % Length of simulation in seconds
initial_julian_day = 2451545; % Example Julian Day
perturbations = [1, 1, 1, 1, 1]; % Weights for perturbation forces

% TLE file path
tle_file_path = 'example.tle';

% Get COEs from the TLE file
[coe_TLE, epoch_year, epoch_day, name] = TLE_to_elements(tle_file_path);

% Number of sail sizes and periapsis altitudes to simulate
num_sails = 11;
num_periapsis = 11;

% Define range of periapsis altitudes (km)
min_periapsis = 400;
max_periapsis = 10000;
periapsis_altitudes = linspace(min_periapsis, max_periapsis, num_periapsis);

% For storing the results in a matrix suitable for colormesh
% We'll track percent change in SMA from start to end of simulation
sma_percent_change = zeros(num_periapsis, num_sails);

% Iterate through each periapsis altitude
for p = 1:num_periapsis
    periapsis_alt = periapsis_altitudes(p);
    
    % Modify the COEs to maintain the original orbit characteristics
    % but change the periapsis altitude
    modified_coe = coe_TLE;
    
    % Current a and e
    h_orig = coe_TLE(1);
    e_orig = coe_TLE(2);
    a_orig = (h_orig^2 / mu) * (1 / (1 - e_orig^2));
    
    % Calculate new a and e to achieve desired periapsis
    rp_desired = periapsis_alt + R_earth;  % Periapsis radius from center of Earth
    
    % If we keep the same apoapsis and just change periapsis
    ra_orig = a_orig * (1 + e_orig);  % original apoapsis
    
    % New semi-major axis and eccentricity
    a_new = (rp_desired + ra_orig) / 2;
    e_new = 1 - (rp_desired / a_new);
    
    % Calculate new h based on new a and e
    h_new = sqrt(mu * a_new * (1 - e_new^2));
    
    % Update the modified COEs
    modified_coe(1) = h_new;  % New specific angular momentum
    modified_coe(2) = e_new;  % New eccentricity
    
    fprintf('Simulating periapsis altitude: %.2f km\n', periapsis_alt);
    
    % Run simulations for different sail sizes using the modified COEs
    simulation_results = run_sail_simulations(num_sails, modified_coe, msat, length, mu, initial_julian_day, name, perturbations);
    
    % Process results for each sail size
    for s = 1:num_sails
        boom_length = simulation_results(s).boomlength;
        times = simulation_results(s).Times;
        states = simulation_results(s).States;
        
        % Calculate semi-major axis changes with averaging over one orbit
        if ~isempty(states)
            % Initial state
            r_initial = states(1, 1:3);
            v_initial = states(1, 4:6);
            r_norm_initial = norm(r_initial);
            v_norm_initial = norm(v_initial);
            a_initial = 1 / ((2 / r_norm_initial) - (v_norm_initial^2 / mu));
            
            % Calculate initial orbital period (in seconds)
            T_initial = 2 * pi * sqrt(a_initial^3 / mu);
            
            % Calculate semi-major axis for all states
            a_values = zeros(size(states, 1), 1);
            for i = 1:size(states, 1)
                r_vec = states(i, 1:3);
                v_vec = states(i, 4:6);
                r_norm = norm(r_vec);
                v_norm = norm(v_vec);
                a_values(i) = 1 / ((2 / r_norm) - (v_norm^2 / mu));
            end
            
            % Calculate the average semi-major axis over the last orbit
            % (or over all available data if simulation is shorter than one orbit)
            last_orbit_start_idx = 1;
            if times(end) > T_initial
                % Find the index where the last orbit period begins
                last_orbit_start_time = times(end) - T_initial;
                [~, last_orbit_start_idx] = min(abs(times - last_orbit_start_time));
            end
            
            % Average SMA over the last orbit
            a_final_avg = mean(a_values(last_orbit_start_idx:end));
            
            % Calculate percent change using the averaged final SMA
            percent_change = ((a_final_avg - a_initial) / a_initial) * 100;
            
            % Add termination indicator
            % If simulation ended before the full simulation length
            if times(end) < length
                % Store negative value to indicate early termination
                % This assumes negative percent changes would not normally occur
                % or are not meaningful in your context
                sma_percent_change(p, s) = -999; % Special marker value
            else
                sma_percent_change(p, s) = percent_change;
            end
        else
            % Handle case where simulation didn't produce results
            sma_percent_change(p, s) = NaN;
        end
    end
end

% Create CSV file for colormesh visualization
% Define axes for the mesh
boom_lengths = linspace(0, 40, num_sails);
periapsis_values = periapsis_altitudes;

% Create header row with boom lengths
header = 'Periapsis(km)\Boom Length(m)';
for i = 1:num_sails
    header = [header, sprintf('%.2f', boom_lengths(i))];
end

% Create the file
filename = 'C:\Users\barna\OneDrive - University of Strathclyde\4th Year Project\Technical Report\data\sma_percent_change_colormesh.csv';
fid = fopen(filename, 'w');
fprintf(fid, '%s\n', header);

% Write data rows
for p = 1:num_periapsis
    row = [sprintf('%.2f', periapsis_values(p))];
    for s = 1:num_sails
        row = [row, sprintf(',%.6f', sma_percent_change(p, s))];
    end
    fprintf(fid, '%s\n', row);
end
fclose(fid);

fprintf('Colormesh data saved to: %s\n', filename);

% Create a colormesh plot
figure;
[X, Y] = meshgrid(boom_lengths, periapsis_values);
surf(X, Y, sma_percent_change);
colorbar;
xlabel('Sail Boom Length (m)');
ylabel('Initial Periapsis Altitude (km)');
title('SMA Percent Change (%)');
saveas(gcf, 'C:\Users\barna\OneDrive - University of Strathclyde\4th Year Project\Technical Report\data\sma_percent_change_colormesh.png');