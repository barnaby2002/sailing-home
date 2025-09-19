% Script to find orbital configurations that lead to deorbit
% Deorbit is indicated by final time value < 700 days

% Define the directory where CSV files are stored
data_dir = 'C:\Users\barna\OneDrive - University of Strathclyde\4th Year Project\Paper\data\twiceperorbit_10year';

% Get a list of all CSV files in the directory
file_list = dir(fullfile(data_dir, '*.csv'));

% Initialize array to store deorbited configurations
deorbited_configs = {};
count = 0;

% Process each file
fprintf('Configurations leading to deorbit (final time < 3600 days):\n');
fprintf('--------------------------------------------------------\n');
fprintf('%-10s %-10s %-15s %-15s %-15s\n', 'SMA (km)', 'Inc (deg)', 'A/m (m²/kg)', 'Final time (days)', 'Delta-V (km/s)');
fprintf('--------------------------------------------------------\n');

for i = 1:length(file_list)
    % Get the current filename
    filename = file_list(i).name;
    filepath = fullfile(data_dir, filename);
    
    try
        % Read the CSV file (skip header row)
        data = readtable(filepath, 'HeaderLines', 1);
        
        % If file is empty or contains only header, skip it
        if height(data) == 0
            continue;
        end
        
        % Get the final time value (from the first column)
        final_time = data{end, 1};
        
        % Check if this configuration led to deorbit
        if final_time < 3600
            % Extract configuration parameters from filename
            % Format: orbit_a_[SMA]_i_[INC]_am_[AM].csv
            tokens = regexp(filename, 'orbit_a_(\d+)_i_(\d+)_am_(.+)\.csv', 'tokens');
            if ~isempty(tokens)
                sma = str2double(tokens{1}{1});
                inc = str2double(tokens{1}{2});
                am = tokens{1}{3};

                % Get the delta-v value from the last row, last column
                DV = data{end, end}; 
                
                % Print the configuration with delta-v
                fprintf('%-10d %-10d %-15s %-15.2f %-15.6f\n', sma, inc, am, final_time, DV);
                
                % Store this configuration
                count = count + 1;
                deorbited_configs{count} = struct('sma', sma, 'inc', inc, 'am', am, 'final_time', final_time, 'delta_v', DV);
            end
        end
    catch e
        fprintf('Error processing file %s: %s\n', filename, e.message);
    end
end

fprintf('--------------------------------------------------------\n');
fprintf('Total configurations leading to deorbit: %d\n', count);

% Optional: Save the results to a summary CSV file
if count > 0
    % Convert the structure array to a table
    result_table = struct2table(cell2mat(deorbited_configs));
    
    % Sort the table by SMA, then inclination, then A/m
    result_table = sortrows(result_table, {'sma', 'inc', 'am'});
    
    % Write to CSV
    writetable(result_table, fullfile(data_dir, 'deorbited_configurations_summary.csv'));
    fprintf('Results saved to deorbited_configurations_summary.csv\n');
end
