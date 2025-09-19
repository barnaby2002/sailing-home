function [coe, epoch_year, epoch_day, name] = TLE_to_elements(tle_file)

% data
G = 6.67259e-20;
M = 5.972e24;

mu = G * M;

% read TLE data

[name, TLE] = read_tle(tle_file);

incl = deg2rad(cell2mat(TLE(10)));
RA = deg2rad(cell2mat(TLE(11)));
e = cell2mat(TLE(12));
w = deg2rad(cell2mat(TLE(13)));
M = deg2rad(cell2mat(TLE(14)));
n = cell2mat(TLE(15));

epoch_year = cell2mat(TLE(4)); % Gets last two digits of the current year
epoch_day  = cell2mat(TLE(5));

% convert mean motion to semi-major axis
a = a_from_mean_motion(n, mu);

% convert mean anomaly to true anomaly
% step 1 - convert mean anomaly to eccentric anomaly
E = M_to_E(M, e);
% step 2 - convert eccentric anomaly to true anomaly
TA = 2* atan(sqrt((1+e)/(1-e))*tan(E/2));

% calculate h
h = sqrt(mu*a*(1-e^2));

coe = [h e RA incl w TA];

end