function testing_aoa()
    % Pre-established COEs (example values)
    coe = [8000, 0.001, 1.2, 98.7, 45, 30]; % Example: h, e, RAAN, i, w, TA
    msat = 100; % Mass of the satellite in kg
    length = 3600; % Duration of simulation in seconds
    mu = 3.986004418e14; % Gravitational parameter for Earth [m^3/s^2]
    initial_julian_day = 2451545; % Example Julian Day
    name = 'SampleSat'; % Satellite name for logging
    perturbations = [0, 0, 1, 0, 0];

    % Run the trajectory simulation with COEs
    [times, states] = coe_to_trajectory(coe, msat, length, mu, initial_julian_day, name, perturbations, false);

    % Extract the cross-sectional area over time from the drag function
    Area = (2*5)^2; % Assuming a constant boom length of 5 meters
    density_values = arrayfun(@(t) density(norm(states(:,1:3,t))), times);

    % Plot the results
    figure;
    plot(times, repmat(Area, size(times)));
    xlabel('Time (s)');
    ylabel('Cross-Sectional Area (m^2)');
    title('Cross-Sectional Area Over Time');
end