function [p_moon, Rm] = moon_grav(JD, pos)

R_earth = 6378.1;

mu_moon = 4903;

T0 = (JD-2451545)/36525;

epsilon = 23.439 - 0.00130042*T0;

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

lambda = b0 + c0*T0;
for i=1:6
    lambda = lambda + a(i)*sind(b(i)+c(i)*T0);
end
lambda = mod(lambda, 360);

delta = 0;
for i=1:4
    delta = delta + d(i)*sind(e(i)+f(i)*T0);
end
delta = mod(delta, 360);

HP = g0;
for i=1:4
    HP = HP + g(i)*cosd(h(i)+k(i)*T0);
end
HP = mod(HP, 360);

rm = R_earth / sind(HP);

Rm = rm * [cosd(delta)*cosd(lambda);
    cosd(epsilon)*cosd(delta)*sind(lambda)-sind(epsilon)*sind(delta);
    sind(epsilon)*cosd(delta)*sind(lambda)+cosd(epsilon)*sind(delta)];

Rms = Rm - pos;
rms = norm(Rms);

p_moon = mu_moon*(Rms/rms^3 - Rm/rm^3);

end