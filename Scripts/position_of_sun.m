function r = position_of_sun(julian_day)
% Calculates the position of the Sun in a geocentric reference frame.

n = julian_day - 2451545; % Days since J2000.0
T = n / 36525; % Centuries since J2000.0

Msun = mod(357.529 + 35999.05030 .*T - 0.0001559.*T.^2 - 0.00000048.*T.^3, 360);
Lsun = mod(280.459 + 36000.76983 .*T + 0.0003032.*T.^2, 360);

e = 0.016708617 - 0.000042037*T - 0.0000001236*T.^2;

C = + (1.914600 - 0.004817*T - 0.000014*T.^2).*sind(Msun) ...
    + (0.019993 - 0.000101*T) .* sind(2*Msun) ...
    + 0.000290 .* sind(3*Msun);

true_longitude = Lsun + C;
true_anomaly   = Msun + C;

R = 1.000001018 * (1-e.^2) ./ (1 + e.*cosd(true_anomaly)) * 1.496e8;

obliquity = (23 + (26 + 21.488/60)/60) - (46.8150*T - 0.00059*T.^2 + 0.001813*T.^3)/3600;

X = R .* (cosd(true_longitude));
Y = R .* (sind(true_longitude) .* cosd(obliquity));
Z = R .* (sind(true_longitude) .* sind(obliquity));

r = [X.', Y.', Z.'];

end