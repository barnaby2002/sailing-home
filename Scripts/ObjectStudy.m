% filepath: c:\Users\barna\OneDrive - University of Strathclyde\4th Year Project\Scripts\ObjectStudy.m

clear
clc
close all

%% User inputs for simulation parameters
num_a = 11; % (or input('Enter number of semi-major axis values: '))
a_min = 7000; 
a_max = 50000;

num_i = 10; % (or input('Enter number of inclination values: '))
i_min = 0;
i_max = 90;

num_am = 5; % (or input('Enter number of area-to-mass ratios: '))
am_min = 0.01;
am_max = 100;

name = '';

modulated = false;

%% Generate parameter ranges
a_initial = linspace(a_min, a_max, num_a);
i_initial = linspace(i_min, i_max, num_i);
am_initial = logspace(log10(am_min), log10(am_max), num_am);

%% Constants and parameters
mu = 398600;           % Earth's gravitational parameter (km^3/s^2)
R_earth = 6378.1;      % Earth's radius in km
msat = 260;            % Mass of satellite in kg
sim_length = 31556952 * 10; % Simulation time in seconds (~10 years)
initial_julian_day = 2451545; % Example Julian Day
perturbations = [1, 1, 1, 1, 1]; % Perturbation weights
e = 0;  % Initial eccentricity

%% Set up ODE solver options with event detection
opts = odeset('Reltol', 1e-12, 'AbsTol', 1e-12, 'Stats', 'on', 'Event', @altitude_event);

%% Create data directories
main_data_dir = 'C:\Users\barna\OneDrive - University of Strathclyde\4th Year Project\paper\data\twiceperorbit';
by_inclination_dir = fullfile(main_data_dir, 'by_inclination');
by_am_dir = fullfile(main_data_dir, 'by_am_ratio');
summary_dir = fullfile(main_data_dir, 'summary');

dirList = {main_data_dir, by_inclination_dir, by_am_dir, summary_dir};
for j = 1:numel(dirList)
    if ~exist(dirList{j}, 'dir')
        mkdir(dirList{j});
        fprintf('Created directory: %s\n', dirList{j});
    end
end

% Create subdirectories for each inclination and AM ratio
for j = 1:length(i_initial)
    inc_subdir = fullfile(by_inclination_dir, sprintf('inc_%.1f', i_initial(j)));
    if ~exist(inc_subdir, 'dir')
        mkdir(inc_subdir);
    end
end

for j = 1:length(am_initial)
    am_subdir = fullfile(by_am_dir, sprintf('am_%.6f', am_initial(j)));
    if ~exist(am_subdir, 'dir')
        mkdir(am_subdir);
    end
end

%% --- Run simulations ---
num_cases = num_a * num_i * num_am;
case_counter = 1;
for a_idx = 1:num_a
    for i_idx = 1:num_i
        for am_idx = 1:num_am
            fprintf('\nCase %d/%d\n', case_counter, num_cases);
            runSimulation(a_initial(a_idx), i_initial(i_idx), am_initial(am_idx), e, ...
                name, mu, msat, sim_length, initial_julian_day, perturbations, opts, modulated, main_data_dir);
            case_counter = case_counter + 1;
        end
    end
end

%% Create summary files
% Standardize time vector: 500 points over 365 days
standard_times = linspace(0, 365, 500);
summary_filename = fullfile(summary_dir, 'eccentricity_summary.csv');
fprintf('Creating eccentricity summary: %s\n', summary_filename);
processDataForSummary(a_initial, i_initial, name, standard_times, summary_filename, main_data_dir);

final_summary_filename = fullfile(summary_dir, 'orbital_elements_final.csv');
createFinalSummary(a_initial, i_initial, name, final_summary_filename, main_data_dir, R_earth);

createInclinationComparisons(a_initial, i_initial, name, standard_times, by_inclination_dir, main_data_dir);

%% Create delta-V summary file
deltaV_summary_filename = fullfile(summary_dir, 'radiation_deltaV_summary.csv');
fprintf('Creating radiation delta-V summary: %s\n', deltaV_summary_filename);

% Initialize results array
deltaV_results = zeros(length(a_initial), length(i_initial), length(am_initial));

% Collect results for all parameter combinations
for a_idx = 1:length(a_initial)
    for i_idx = 1:length(i_initial)
        for am_idx = 1:length(am_initial)
            % Build filename
            if isempty(name)
                sim_file = fullfile(main_data_dir, sprintf('orbit_a_%.0f_i_%.0f_am_%.2e.csv', a_initial(a_idx), i_initial(i_idx), am_initial(am_idx)));
            else
                sim_file = fullfile(main_data_dir, sprintf('%s_a_%.0f_i_%.0f_am_%.2e.csv', name, a_initial(a_idx), i_initial(i_idx), am_initial(am_idx)));
            end
            
            % Read final radiation delta-V from CSV (last row of delta-V column)
            if isfile(sim_file)
                try
                    data = readtable(sim_file);
                    if ~isempty(data)
                        % Get the final delta-V value (last row)
                        deltaV_results(a_idx, i_idx, am_idx) = data.CumulativeRadiationDeltaV_km_s_(end);
                    end
                catch
                    fprintf('Warning: Could not read delta-V from %s\n', sim_file);
                end
            end
        end
    end
end

% Create summary table for delta-V
% First create the headers
headers = {'SMA', 'Inclination', 'AM_Ratio', 'Radiation_DeltaV'};

% Prepare data as a matrix
summary_data = zeros(length(a_initial) * length(i_initial) * length(am_initial), 4);
idx = 1;

for a_idx = 1:length(a_initial)
    for i_idx = 1:length(i_initial)
        for am_idx = 1:length(am_initial)
            summary_data(idx, :) = [a_initial(a_idx), i_initial(i_idx), am_initial(am_idx), deltaV_results(a_idx, i_idx, am_idx)];
            idx = idx + 1;
        end
    end
end

% Save to CSV
T = array2table(summary_data, 'VariableNames', headers);
writetable(T, deltaV_summary_filename);
fprintf('  - Delta-V summary data saved to: %s\n', deltaV_summary_filename);

fprintf('\nAll simulations completed successfully!\n');

%% --- Function Definitions ---

function runSimulation(a_value, i_value, area_to_mass, e_value, name, mu, msat, sim_length, initial_julian_day, perturbations, opts, modulated, main_data_dir)
    % Convert inclination to radians once
    i_rad = deg2rad(i_value);
    
    % Compute new angular momentum based on semi-major axis & eccentricity
    h_new = sqrt(mu * a_value * (1 - e_value^2));
    coe = [h_new, e_value, i_rad, 0, 0, 0];  % COE expects inclination in radians
    
    fprintf('\nSimulating: SMA=%.2f km, Inc=%.2f deg, A/m=%.6f m²/kg\n', a_value, i_value, area_to_mass);
    
    % Calculate boom length (constant for this simulation)
    boom_length = sqrt((area_to_mass * msat) / 2);
    
    % Run simulation (add radiation_accel as output)
    [times, states, radiation_accel] = coe_to_trajectory(coe, msat, sim_length, mu, initial_julian_day, perturbations, boom_length, modulated, opts);
    if isempty(states)
        fprintf('  - Simulation did not produce results.\n');
        return;
    end
    
    % Calculate cumulative radiation delta-V at each time step 
    cumulative_radiation_dv = calculate_cumulative_radiation_deltaV(times, radiation_accel);
    total_radiation_dv = cumulative_radiation_dv(end);
    fprintf('  - Total radiation delta-V: %.6e km/s\n', total_radiation_dv);
    
    num_steps = size(states, 1);
    % Preallocate orbital elements array as NaN
    orbital_elements = NaN(num_steps, 6);  % Columns: [a, e, i, RAAN, omega, nu]
    
    [h, ecc, RAAN, inc, omega, nu] = coe_from_sv(states(:,1:3)', states(:,4:6)', mu);
    orbital_elements(:, 1) = h;  % Specific Angular Momentum
    orbital_elements(:, 2) = ecc;      % Eccentricity (calculated from state vector)
    orbital_elements(:, 3) = RAAN;     % Right Ascension (calculated from state vector)
    orbital_elements(:, 4) = inc;      % Inclination (calculated from state vector)
    orbital_elements(:, 5) = omega;    % Argument of Periapsis (calculated from state vector)
    orbital_elements(:, 6) = nu;       % True Anomaly (calculated from state vector)
    
    % Convert simulation times (sec) to days
    days = times / 86400;
    
    % Determine output filename
    if isempty(name)
        filename = fullfile(main_data_dir, sprintf('orbit_a_%.0f_i_%.0f_am_%.2e.csv', a_value, i_value, area_to_mass));
    else
        filename = fullfile(main_data_dir, sprintf('%s_a_%.0f_i_%.0f_am_%.2e.csv', name, a_value, i_value, area_to_mass));
    end
    
    % --- Data Processing & Downsampling ---
    valid_rows = all(isfinite(orbital_elements), 2);
    if ~any(valid_rows)
        fprintf('  - No valid orbital elements to save.\n');
        return;
    end
    
    % Pre-calculate altitude for each state vector (vectorized)
    R_earth = 6371; % km
    altitudes = sqrt(sum(states(:, 1:3).^2, 2)) - R_earth;
    % Convert angular quantities from radians to degrees (vectorized)
    inc_deg = orbital_elements(:, 4) * (180/pi);
    RAAN_deg = orbital_elements(:, 3) * (180/pi);
    omega_deg = orbital_elements(:, 5) * (180/pi);
    nu_deg = orbital_elements(:, 6) * (180/pi);
    
    % Assemble complete data matrix with cumulative radiation delta-V
    data_all = [days, orbital_elements(:, 1), orbital_elements(:, 2), inc_deg, RAAN_deg, omega_deg, nu_deg, altitudes, cumulative_radiation_dv];
    
    data_matrix = data_all(valid_rows, :);
    
    % Downsample to at most 500 rows using vectorized indexing
    nPoints = size(data_matrix,1);
    if nPoints > 500
        idx = round(linspace(1, nPoints, 500));
        data_matrix = data_matrix(idx, :);
    end
    
    headers = {'Time(days)', 'Angular Momentum (km^3/s)', 'Eccentricity', 'Inclination(deg)', 'RAAN(deg)', 'ArgPeriapsis(deg)', 'TrueAnomaly(deg)', 'Altitude(km)', 'CumulativeRadiationDeltaV(km/s)'};
    
    % Save using writetable (faster than iterative file I/O)
    T = array2table(data_matrix, 'VariableNames', headers);
    writetable(T, filename);
    fprintf('  - Data saved to: %s\n', filename);
end

function processDataForSummary(a_initial, i_initial, name, standard_times, summary_filename, main_data_dir)
    % Preallocate a numeric matrix for summary data
    numCases = length(a_initial) * length(i_initial);
    numTimePts = length(standard_times);
    summaryData = NaN(numCases, 2 + numTimePts);
    case_idx = 1;
    for ai = 1:length(a_initial)
        for ii = 1:length(i_initial)
            summaryData(case_idx, 1) = a_initial(ai);
            summaryData(case_idx, 2) = i_initial(ii);
            % Build filename (default AM used: 0.01)
            sim_file = fullfile(main_data_dir, sprintf('%s_a_%.0f_i_%.0f_am_%.2e.csv', name, a_initial(ai), i_initial(ii), 0.01));
            if isfile(sim_file)
                try
                    data = readmatrix(sim_file, 'NumHeaderLines', 1);
                    if ~isempty(data)
                        days_data = data(:,1);
                        ecc_data = data(:,3);
                        [unique_days, ui] = unique(days_data);
                        unique_ecc = ecc_data(ui);
                        % Batch interpolate all standard times at once
                        interp_ecc = interp1(unique_days, unique_ecc, standard_times, 'linear', NaN);
                        summaryData(case_idx, 3:end) = interp_ecc;
                    end
                catch
                    % Skip case if error reading file
                end
            end
            case_idx = case_idx + 1;
        end
    end
    
    % Prepare header (as a comma-separated string) and then write numeric data using writematrix
    header = [{'a_initial','i_initial'}, arrayfun(@(x) sprintf('%.2f', x), standard_times, 'UniformOutput', false)];
    fid = fopen(summary_filename, 'w');
    fprintf(fid, '%s\n', strjoin(header, ','));
    fclose(fid);
    writematrix(summaryData, summary_filename, 'Delimiter', ',', 'WriteMode', 'append');
    fprintf('Summary data written to: %s\n', summary_filename);
end

function createFinalSummary(a_initial, i_initial, name, final_summary_filename, main_data_dir, R_earth)
    headers = {'a_initial', 'i_initial', 'final_SMA', 'final_ecc', 'final_inc', 'final_RAAN', 'final_arg_per', 'final_altitude'};
    numCases = length(a_initial) * length(i_initial);
    finalData = cell(numCases, length(headers));
    idx = 1;
    for ai = 1:length(a_initial)
        for ii = 1:length(i_initial)
            finalData{idx, 1} = a_initial(ai);
            finalData{idx, 2} = i_initial(ii);
            % Build file pattern (any AM value)
            file_pattern = fullfile(main_data_dir, sprintf('%s_a_%.0f_i_%.0f_*.csv', name, a_initial(ai), i_initial(ii)));
            d = dir(file_pattern);
            if ~isempty(d)
                sim_file = fullfile(d(1).folder, d(1).name);
                try
                    data = readmatrix(sim_file, 'NumHeaderLines', 1);
                    if ~isempty(data)
                        final_row = data(end, :);
                        % Map simulation columns to summary columns
                        finalData(idx, 3:8) = {final_row(2), final_row(3), final_row(4), final_row(5), final_row(6), final_row(8)};
                    end
                catch
                    % Leave empty if error reading file
                end
            end
            idx = idx + 1;
        end
    end
    
    % Write summary as CSV using writecell
    fullData = [headers; finalData];
    writecell(fullData, final_summary_filename);
    fprintf('Final summary written to: %s\n', final_summary_filename);
end

function createInclinationComparisons(a_initial, i_initial, name, std_times, by_inclination_dir, main_data_dir)
    % For each inclination value...
    for i_idx = 1:length(i_initial)
        inc_value = i_initial(i_idx);
        inc_subdir = fullfile(by_inclination_dir, sprintf('inc_%.1f', inc_value));
        comp_filename = fullfile(inc_subdir, sprintf('data_inc_%.1f.csv', inc_value));
        fprintf('Creating inclination comparison file: %s\n', comp_filename);
        % For each semi-major axis, load simulation data once and do batch interpolation
        % Preallocate data matrix (cell array for mixed types)
        numCols = 1 + length(a_initial) * 7;
        compData = cell(length(std_times), numCols);
        % Fill time column
        for t = 1:length(std_times)
            compData{t, 1} = std_times(t);
        end
        
        % For each semi-major axis, load simulation data once and do batch interpolation
        for a_idx = 1:length(a_initial)
            sim_file = fullfile(main_data_dir, sprintf('%s_a_%.0f_i_%.0f_am_%.2e.csv', name, a_initial(a_idx), inc_value, 0.01));
            if isfile(sim_file)
                try
                    simData = readmatrix(sim_file, 'NumHeaderLines', 1);
                    if ~isempty(simData)
                        sim_times = simData(:,1);
                        % Batch interpolate columns 2 to 8 for all standard time points
                        interp_vals = interp1(sim_times, simData(:, 2:8), std_times, 'linear', NaN);
                        col_start = 2 + (a_idx-1)*7;
                        for t = 1:length(std_times)
                            compData{t, col_start:col_start+6} = num2cell(interp_vals(t, :));
                        end
                    end
                catch
                    % Continue if reading fails
                end
            end
        end
        
        % Build header row
        headers = [{'Time(days)'}];
        for a_idx = 1:length(a_initial)
            headers = [headers, {sprintf('SMA_%.0fkm', a_initial(a_idx)), sprintf('Ecc_%.0fkm', a_initial(a_idx)), ...
                                   sprintf('Inc_%.0fkm', a_initial(a_idx)), sprintf('RAAN_%.0fkm', a_initial(a_idx)), ...
                                   sprintf('ArgPer_%.0fkm', a_initial(a_idx)), sprintf('TrueAnom_%.0fkm', a_initial(a_idx)), ...
                                   sprintf('Alt_%.0fkm', a_initial(a_idx))}];
        end
        
        % Write combined header and data to CSV
        compOut = [headers; compData];
        writecell(compOut, comp_filename);
    end
end

function cumulative_dv = calculate_cumulative_radiation_deltaV(times, p_radiation)
    % Calculate cumulative delta-V from radiation acceleration over time
    %
    % Inputs:
    %   times - time vector in seconds
    %   p_radiation - Nx3 array of radiation acceleration vectors (km/s²)
    %
    % Output:
    %   cumulative_dv - vector of cumulative delta-V at each time point (km/s)
    
    % Ensure both inputs are valid
    if isempty(times) || isempty(p_radiation) || length(times) ~= size(p_radiation, 1)
        cumulative_dv = zeros(size(times));
        return;
    end
    
    % Calculate time differences between steps
    dt = diff(times);
    % Calculate acceleration magnitude at each step
    accel_mag = sqrt(sum(p_radiation.^2, 2));
    
    % Calculate delta-V for each time step using trapezoidal integration
    step_dv = zeros(size(times));
    for i = 2:length(times)
        % Average acceleration over this step
        avg_accel = (accel_mag(i-1) + accel_mag(i)) / 2;
        % Delta-V for this step
        step_dv(i) = avg_accel * dt(i-1);
    end
    
    % Compute cumulative sum
    cumulative_dv = cumsum(step_dv);
    
    % Scale by 1e-3 to convert from m/s to km/s if needed
    % (only uncomment if your acceleration units need conversion)
    % cumulative_dv = cumulative_dv * 1e-3;
end