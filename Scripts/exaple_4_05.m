deg = pi/180;
mu = 398600;

h = 80000;
e = 1.4;
RA= 40;
incl = 30;
w = 60;
TA = 30;

coe = [h, e, RA*deg, incl*deg, w*deg, TA*deg];

[r, v] = sv_from_coe(coe, mu);

fprintf("\n r(km)   = [%g %g %g]", r(1), r(2), r(3))
fprintf("\n v(km/s) = [%g %g %g] \n", v(1), v(2), v(3))