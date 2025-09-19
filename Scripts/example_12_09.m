%% Example 12.09

% Define initial osculating elements:
h0 = 63383.4;
e0 = 0.025422;
W0 = deg2rad(45.3812);
i0 = deg2rad(88.3924);
w0 = deg2rad(227.493);
T0 = deg2rad(343.427);

mu = 398600;

coe0 = [h0, e0, W0, i0, w0, T0];

disp("Initial Osculating Conditions Defined")

msat = 1;

% Array of perturbations to use

%  Solar radiation, J2, drag, lunar gravity, solar gravity
perturbations = [
    1; % Solar Radiation
    1; % J2
    1; % Drag
    1; % Lunar Gravity
    1  % Solar Gravity
];

JD0 = julian_date(64, 0);

day = 86400;
year = 365.25*day;

len = 1*day;

disp("Running solver")

[times, states] = coe_to_trajectory(coe0, msat, len, mu, JD0, "test", perturbations, true);

[h, e, RA, incl, w, TA] = coe_from_sv(states(1:3, :), states(4:6, :), mu);

out = [times; h]';
writematrix(out, "out.csv", "Delimiter", ",")