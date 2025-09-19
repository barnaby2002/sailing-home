#import "@preview/codly:1.3.0": *
#import "@preview/codly-languages:0.1.1": *
#show: codly-init.with()
#show figure: set block(breakable: true)
#show figure.where(kind: raw): set figure(supplement: [Function])
#show box: set block(breakable: true)

#codly(languages: codly-languages, stroke: 1pt + black)

= Source Code <sourcecode>

== Main Simulation

The `coe_to_trajectory` function is the main function within the model - it takes the classical orbital elements and converts them into a trajectory using Cowell's method. It returns a vector of all the timesteps, and a two-dimensional array of state vectors at each timestep. It also returns the acceleration due to radiation pressure at each timestep, which is used to calculate the $Delta v$ caused by the sail. The area-to-mass ratio input is split into the mass of the satellite `msat`, and the half-diagonal of a square sail `boom_length` - in order to input an area-to-mass ratio, `boom_length` should be calculated for a sample mass, for example `msat = 1`. The function is shown in @coe2trajectory.

#figure(```matlab
function [times, states, p_radiation] = coe_to_trajectory(coe, msat, length, mu, initial_julian_day, perturbations, boom_length, modulated, opts)

    % Expects coe as a row vector

    R_earth = 6378.1;

    h = coe(1); % specific angular momentum
    e = coe(2); % scalar eccentricity
    RAAN = coe(3);% right ascension of the ascending node
    incl = coe(4);% inclination
    w = coe(5); % argument of perigee
    TA = coe(6);% true anomaly

    % find state vector

    [r, v] = sv_from_coe([h, e, RAAN, incl, w, TA], mu);
    y = [r, v];

    Area = ((2*boom_length)^2)/2;
    C_D = 1;

    [times, states] = ode113(@cowell, [0 length], y, opts);

    num_steps = size(times, 1);
    p_radiation = zeros(num_steps, 3);

    for i = 1:num_steps
        y_current = states(i, :)';
        JD = initial_julian_day + times(i)/86400;
        sunPos = position_of_sun(JD);
        F_radiation = radiation(coe, y_current(1:3), y_current(4:6), sunPos, 2, Area, true);
        p_radiation(i, :) = (F_radiation / msat)';
    end

    return;

    function dydt = cowell(t, y)

        r = norm(y(1:3));

        grav = mu*(-y(1:3))/r^3;

        p_J2 = J2(y(1:3), mu, R_earth);

        JD = initial_julian_day + t/86400;
        sunPos = position_of_sun(JD);

        F_radiation = radiation(coe, y(1:3), y(4:6), sunPos, 2, Area, true);

        p_radiation = F_radiation / msat;

        % Calculate the unit vector in the direction of the Sun
        unit_sun_direction = sunPos / norm(sunPos);

        % Modify the drag force calculation to include the direction of the Sun
        F_drag = drag(density(r), y(1:3), y(4:6), C_D, Area, unit_sun_direction, true);
        p_drag = F_drag / msat;

        p_moon = moon_grav(JD, y(1:3));

        p_sun_grav = sun_grav(JD, y(1:3));

        p = perturbations(1)*p_radiation + ...
            perturbations(2)*p_J2 + ...
            perturbations(3)*p_drag + ...
            perturbations(4)*p_moon + ...
            perturbations(5)*p_sun_grav;

        total_acc = grav + p;
        dydt = [y(4:6); total_acc];
    end
end

```, caption: [Source code for the `coe_to_trajectory` function] ) <coe2trajectory>

== Perturbation Functions

=== Solar Position

This function is used by both the radiation and gravitational functions, so is defined in @position_of_sun for clarity.

#figure(
    ```matlab
function r = position_of_sun(julian_day)
% Calculates the position of the Sun in a geocentric reference frame. Returns r in km.

    n = julian_day - 2451545; % Days since J2000.0
    T = n / 36525; % Centuries since J2000.0

    % Mean Anomaly of the Earth
    Msun = mod(357.529 + 35999.05030 .*T - 0.0001559.*T.^2 - 0.00000048.*T.^3, 360);
    % Mean Longitude of the Earth
    Lsun = mod(280.459 + 36000.76983 .*T + 0.0003032.*T.^2, 360);

    % Eccentricity of the Earth
    e = 0.016708617 - 0.000042037*T - 0.0000001236*T.^2;

    % Equation of Centre of the Sun
    C = + (1.914600 - 0.004817*T - 0.000014*T.^2).*sind(Msun) ...
        + (0.019993 - 0.000101*T) .* sind(2*Msun) ...
        + 0.000290 .* sind(3*Msun);

    true_longitude = Lsun + C;
    true_anomaly   = Msun + C;

    % Distance between Earth and Sun
    R = 1.000001018 * (1-e.^2) ./ (1 + e.*cosd(true_anomaly)) * 1.496e8;

    % Obliquity of the Ecliptic
    obliquity = (23 + (26 + 21.488/60)/60) - (46.8150*T - 0.00059*T.^2 + 0.001813*T.^3)/3600;

    % Convert to geocentric coordinates
    X = R .* (cosd(true_longitude));
    Y = R .* (sind(true_longitude) .* cosd(obliquity));
    Z = R .* (sind(true_longitude) .* sind(obliquity));

    r = [X.', Y.', Z.'];
end
```, caption: [Source code for the `position_of_sun` function] ) <position_of_sun> 

#show figure: set block(breakable: true)

=== Radiation Pressure

The solar radiation function shown in @F_solar calculates the force on the spacecraft due to solar radiation pressure.

#figure(```matlab
function F_solar = radiation(~, pos, vel, sunPos, ~, As, active)
% This function should work in metres and return acceleration in km/s^2
% pos and sunPos are in km

if size(pos)~=size(sunPos)
    pos = pos';
end

if v == inShadow(sunPos, pos)
    F_solar = [0;0;0];
    return
end

% sunDir is the vector pointing from the sun to the spacecraft
sunDir = ((pos-sunPos) / norm(pos-sunPos))';

% check if the spacecraft is moving towards or away from the sun
% dot product of the velocity and sunDir should be positive if
% moving towards the sun
if active && dot(vel, sunDir) < 0
    As = 0; % Set area to zero if moving away from sun
end

P_sr = 4.56e-6; % Solar Radiation Pressure

% Calculate the magnitude of the radiation force
%F_solar = sunDir * P_sr * Cr * As / 1000; % dividing by 1000 to convert to kN

theta = 0;
% data from NASA conference paper
zeta = 0.94; rho = 0.88; %zeta = specular reflectivity factor, rho = reflectivity
ef = 0.05; eb = 0.55; % e = emmissivity, f = front, b = back
Bf = 0.79; Bb = 0.55; % B = non-Lambertian coefficients, f=front, b=back
a1 = 0.5*(1+zeta*rho); % a3 = 0.5*(1-zeta*rho);
a2 = 0.5*(Bf*(1-zeta)*rho + (1-rho)*(ef*Bf - eb*Bb)/(ef+eb));

F_normal   = 2 * P_sr * As * cos(theta) * (a1 * cos(theta) + a2);
% F_parallel = -2* P_sr * As * cos(theta) * a3 * sin(theta); %should be 0 or 90 at all times in cannonball

F_solar = (F_normal * sunDir)/1000; % + F_parallel;
```, caption: [Source code for the `F_solar` function]) <F_solar>

The function `inShadow` is shown in @inShadow. 

#figure(
    ```matlab
function inShadow = inShadow(sunPos, satPos)
    % Returns true if the satellite is in Earth's shadow (umbra), false otherwise
    
    R_earth = 6378.1; % Earth radius in km
    
    % Normalize vectors
    sunDir = sunPos / norm(sunPos);
    satDir = satPos / norm(satPos);
    
    % Angular separation between Sun and satellite (as seen from Earth)
    theta = acos(dot(sunDir, satDir));
    
    % Angular radius of Earth as seen from the satellite and Sun
    theta1 = asin(R_earth / norm(satPos)); % from satellite
    theta2 = asin(R_earth / norm(sunPos)); % from Sun
    
    % If satellite is within the Earth's shadow cone
    if theta > theta1 + theta2
        inShadow = true;
    else
        inShadow = false;
    end
    
end
    ```,
caption: [Source code for the `inShadow` function]
) <inShadow>

=== $J_2$ Perturbation
@J2code shows the program to calculate the $J_2$ perturbation.

#figure(
```matlab 
function p_J2 = J2(pos, mu, R_earth)

J2 = 0.00108263;
x = pos(1); y = pos(2); z = pos(3);
r = norm(pos);

n = 1.5*(J2*mu*(R_earth^2))/(r^5);

p_J2_x = x * (5 * (z/r)^2 - 1);
p_J2_y = y * (5 * (z/r)^2 - 1);
p_J2_z = z * (5 * (z/r)^2 - 3);

p_J2 =  n * [p_J2_x; p_J2_y; p_J2_z];

end
```, caption: [Source code for the `p_J2` function]
) <J2code>


=== Atmospheric Drag
The atmospheric drag function is shown in @drag. 

#figure(```matlab
function [D, A_cs] = drag(rho, r, v, C_D, A, sunDir, active)

earth_angular_velocity = 72.911e-6 * [0;0;1];

V_rel = v - cross(earth_angular_velocity, r);

V_unit = V_rel / norm(V_rel);

v_rel = norm(V_rel);

angle_diff = acos(dot(sunDir, V_unit));
angle_of_attack = pi/2 - angle_diff;

if active
    % is the sail travelling towards or away from the sun?
    flag = false;
    if dot(v, sunDir) > 0
        flag = true;
    end
    % if the sail is travelling towards the sun, we need to flip the angle of attack by pi/2
    if flag
        angle_of_attack = pi/2 - angle_of_attack;
    end
A_cs = abs(A * sin(angle_of_attack));

D = -0.5*rho*v_rel^2*C_D*A_cs * V_unit;

end
```, caption: [Source code for the `drag` function]) <drag>

For this, the local density is obtained through @densityfunc @Curtis2013OrbitalStudents.

#figure(
```matlab
function rho = density(z)

% Geometric altitudes (km):
h = [ 0 25 30 40 50 60 70 80 90 100 110 120 130 140 150 180 200 250 300 350 400 450 500 600 700 800 900 1000];

% Corresponding densities (kg/m^3) from USSA76:
r = [1.225 4.008e-2 1.841e-2 3.996e-3 1.027e-3 3.097e-4 8.283e-5 1.846e-5 3.416e-6 5.606e-7 9.708e-8 2.222e-8 8.152e-9 3.831e-9 2.076e-9 5.194e-10 2.541e-10 6.073e-11 1.916e-11 7.014e-12 2.803e-12 1.184e-12 5.215e-13 1.137e-13 3.070e-14 1.136e-14 5.759e-15 3.561e-15];

% Scale heights (km):
H = [ 7.310 6.427 6.546 7.360 8.342 7.583 6.661 5.927 5.533 5.703 6.782 9.973 13.243 16.322 21.652 27.974 34.934 43.342 49.755 54.513 58.019 60.980 65.654 76.377 100.587 147.203 208.020];

% Handle altitudes outside of the range:
if z > 1000
    z = 1000;
elseif z < 0
    z = 0;
end

% Determine the interpolation interval:
i = find(z >= h & z < [h(2:end), Inf], 1);

if z == 1000
    i = 27;
end

% Exponential interpolation:
rho = r(i)*exp(-(z - h(i))/H(i));
end
```, caption: [Source code for the `density` function]
) <densityfunc>

=== Lunar Gravity

#figure(```matlab 
function [p_moon, Rm] = moon_grav(JD, pos)

R_earth = 6378.1;

% Gravitational Parameter for the Moon
mu_moon = 4903;

% Centuries since J2000.0
T0 = (JD-2451545)/36525;

% Obliquity of the ecliptic
epsilon = 23.439 - 0.00130042*T0;

% Position Coefficients listed in Section 2.2.3.
a = [6.29 -1.27 0.66 0.21 -0.19 -0.11];
b0 = 218.32;
b = [135 259.3 235.7 269.9 357.5 106.5];
c0 = 481267.881;
c = [477198.87 -413335.36 89053422 954397.74 35999.05 966404.3];
d = [5.13 0.28 -0.28 -0.17];
e = [93.3 220.2 318.3 217.6];
f = [483202.03 960400.89 6003.15 -407332.21];
g0 = 0.9508;
g = [0.0518 0.0095 0.0078 0.0028];
h = [135 259.3 253.7 269.9];
k = [477198.87 -413335.28 890534.22 954397.7];

% Lunar Ecliptic Longitude
lambda = b0 + c0*T0;
for i=1:6
    lambda = lambda + a(i)*sind(b(i)+c(i)*T0);
end
lambda = mod(lambda, 360);

% Lunar Ecliptic Latitude
delta = 0;
for i=1:4
    delta = delta + d(i)*sind(e(i)+f(i)*T0);
end
delta = mod(delta, 360);

% Horizontal Parallax
HP = g0;
for i=1:4
    HP = HP + g(i)*cosd(h(i)+k(i)*T0);
end
HP = mod(HP, 360);

% Distance between the Earth and Moon
rm = R_earth / sind(HP);
% Vector Position of the Moon
Rm = rm * [cosd(delta)*cosd(lambda); cosd(epsilon)*cosd(delta)*sind(lambda)-sind(epsilon)*sind(delta);  sind(epsilon)*cosd(delta)*sind(lambda)+cosd(epsilon)*sind(delta)];

Rms = Rm - pos;
rms = norm(Rms);

% Perturbing Acceleration
p_moon = mu_moon*(Rms/rms^3 - Rm/rm^3);

end
```, caption: [Source code for the `moon_grav` function]
) <moon_grav>

=== Solar Gravity

The solar gravity function is shown in @sun_grav.
#figure(```matlab
function p_sun = sun_grav(JD, pos)

% Sun's Gravitational Parameter
mu_sun = 132.712e9;

% Find the position of the sun
R_sun = position_of_sun(JD);
r_sun = norm(R_sun);

% Relative posisions
R_rel = R_sun' - pos;
r_rel = norm(R_rel);

% Difference between Nearly Equal Numbers
q = dot(pos, (2*(R_sun') - (pos)))/r_sun^2;
Fq = (q^2-3*q+3)/(1+(1-q)^1.5)*q;

% Perturbation Acceleration
p_sun = mu_sun/r_rel^3 * (Fq*(R_sun')-(pos));

end```, caption: [Source code for the `sun_grav` function]
) <sun_grav>

== TLE Reading
The TLE reading function is shown in @tle_read. It takes a TLE file and returns the classical orbital elements. @tle_read2 reads the TLE file, and feeds the date to @tle_read.

#figure(```matlab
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
```, caption: [Source code for the `TLE_to_elements` function]) <tle_read>

#figure(
```matlab 
function [name, tle] = read_tle(filename)

fileID = fopen(filename, 'r');

name = strip(fgetl(fileID));
% name = "";
line1 = strip(fgetl(fileID));
line2 = strip(fgetl(fileID));

fclose(fileID);

satelliteNumber = str2double(line1(3:7));
classification = line1(8);
internationalDesignator = line1(10:17);
epochYear = str2double(line1(19:20));
epochDay = str2double(line1(21:32));
firstDerivativeMeanMotion = str2double(line1(34:43));
secondDerivativeMeanMotion = str2double(line1(45:52)) * 10^str2double(line1(53:54));
bstarDrag = str2double(line1(55:59)) * 10^str2double(line1(60:61));
elementSetNumber = str2double(line1(65:68));
inclination = str2double(line2(9:16));
rightAscension = str2double(line2(18:25));
eccentricity = str2double(line2(27:33)) * 1e-7; % remove leading decimal
argumentOfPerigee = str2double(line2(35:42));
meanAnomaly = str2double(line2(44:51));
meanMotion = str2double(line2(53:63));
revolutionNumber = str2double(line2(64:68));

tle = {satelliteNumber, classification, internationalDesignator, epochYear, epochDay, firstDerivativeMeanMotion, secondDerivativeMeanMotion, bstarDrag, elementSetNumber, inclination, rightAscension, eccentricity, argumentOfPerigee, meanAnomaly, meanMotion, revolutionNumber};
end
```, caption: [Source code for the `read_tle` function]
) <tle_read2>

The `M_to_E` function is used to convert $M$ to $E$ in @MtoE.
#figure(```matlab
function E = M_to_E(M, e)

% Choose a low tolerance for the Newton-Raphson method
error = 1e-8;

% Initial guess for E based on M and eccentricity
if M < pi
    E = M + e/2;
else
    E = M - e/2;
end

% Use Newton-Raphson Method to solve for E
ratio = 1;
while abs(ratio) > error
    ratio = (E-e*sin(E) - M)/(1-e*cos(E));
    E = E - ratio;
end
end
```, caption: [Source code for the `M_to_E` function]
) <MtoE>