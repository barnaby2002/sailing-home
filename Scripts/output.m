function output(t, y, mu, name, JD0)

R_earth = 6378.1;

X1 = y(:,1); Y1 = y(:,2); Z1 = y(:,3);
Vx = y(:,4); Vy = y(:,5); Vz = y(:,6);

S = position_of_sun((JD0+t/86400)').' * 1e-4;

% Verify S dimensions
if size(S,1) ~= 3
    error("Incorrect output dimensions")
end

Sx = S(1,:);
Sy = S(2,:);
Sz = S(3,:);


R = [X1, Y1, Z1];
V = [Vx, Vy, Vz];
r = norm(R);
v = norm(V);

[h, e, RA, incl, w, ~] = coe_from_sv(R', V', mu);

perigee = h .^ 2 / mu .* (1 ./ (1 + e));
apogee  = h .^ 2 / mu .* (1 ./ (1 - e));
a = 0.5 * (perigee + apogee);
period  = (2*pi)/(sqrt(mu)) .* a .^ 1.5;
perigee = perigee - R_earth;
apogee  = apogee  - R_earth;

kinetic   = 0.5 * msat * v^2;
potential = -mu * msat / r;
% total mechanical energy;
mech = kinetic + potential;

h       = smoothdata(h);
e       = smoothdata(e);
RA      = smoothdata(RA);
incl    = smoothdata(incl);
w       = smoothdata(w);
perigee = smoothdata(perigee);
apogee  = smoothdata(apogee);
a       = smoothdata(a);
period  = smoothdata(period);

% disp("ΔΩ = " + (rad2deg(RA(size(t,1))-RA(1))-360))
% disp("Δω = " + rad2deg(w(size(t,1))-w(1)))

figure(1)
hold on;
title("Motion of " + name + " in Earth-centered Inertial Reference Frame")
plot3(X1, Y1, Z1, "-r", Sx, Sy, Sz, "-b")
projectImageOnSphere("earth.jpg", R_earth)
common_axis_settings
hold off;


figure(2)

hold on;

subplot(3, 3, 1)
plot(t, smoothdata(h))
title('Specific Angular Momentum (h)')
xlabel('Time (s)')
ylabel('h (km^2/s)')

subplot(3, 3, 2)
plot(t, smoothdata(e))
title('Eccentricity (e)')
xlabel('Time (s)')
ylabel('e')

subplot(3, 3, 3)
plot(t, rad2deg(smoothdata(incl)))  % Convert inclination to degrees
title('Inclination (i)')
xlabel('Time (s)')
ylabel('i (deg)')

subplot(3, 3, 4)
plot(t, rad2deg(smoothdata(RA)))  % Convert RAAN to degrees
title('Right Ascension of Ascending Node (Ω)')
xlabel('Time (s)')
ylabel('Ω (deg)')

subplot(3, 3, 5)
plot(t, rad2deg(smoothdata(w)))  % Convert argument of periapsis to degrees
title('Argument of Periapsis (ω)')
xlabel('Time (s)')
ylabel('ω (deg)')

subplot(3, 3, 6)
plot(t, smoothdata(a))
title('Semi-Major Axis (a)')
xlabel('Time (s)')
ylabel('a (km)')

subplot(3, 3, 7)
plot(t, smoothdata(period))  
title('Orbital Period (T)')
xlabel('Time (s)')
ylabel('T (s)')

subplot(3, 3, 8)
plot(t, smoothdata(perigee))
title ('Perigee (r_p)')
xlabel('Time (s)')
ylabel('Perigee (km)')

subplot(3, 3, 9)
plot(t, smoothdata(apogee))
title ('Apogee (r_a)')
xlabel('Time (s)')
ylabel('Apogee (km)')

hold off;

% figure(3)
% subplot(2,1,1)
% plot(t/3600, rad2deg(unwrap(RA-RA(1))))
% title ('Regression of Node, ΔΩ')
% xlabel('Time (hr)')
% ylabel('ΔΩ (deg)')
% 
% subplot(2,1,2)
% plot(t/3600, rad2deg(w-w(1)))
% title ('Advance of Perigee, Δω')
% xlabel('Time (hr)')
% ylabel('Δω (deg)')
% 
figure(4)
subplot(3,2,1)
plot(t/86400, h-h(1))
title ('Variation in Momentum, Δh')
xlabel('Time (days)')
ylabel('Δh (km^2/s)')

subplot(3,2,2)
plot(t/86400, e-e(1))
title ('Variation in Eccentricity, Δe')
xlabel('Time (days)')
ylabel('Δe')

subplot(3, 2, 3)
plot(t/86400, a-a(1))
title('Variation of Semi-Major Axis (Δa)')
xlabel('Time (days)')
ylabel('Δa (km)')

subplot(3, 2, 4)
plot(t/86400, rad2deg(unwrap(RA-RA(1))))  % Convert RAAN to degrees
title('Variation of Right Ascension of Ascending Node (ΔΩ)')
xlabel('Time (days)')
ylabel('ΔΩ (deg)')

subplot(3,2,5)
plot(t/86400, rad2deg(unwrap(incl-incl(1))))
title ('Variation of Inclination, Δi')
xlabel('Time (days)')
ylabel('Δi (deg)')

subplot(3, 2, 6)
plot(t/86400, rad2deg(unwrap(w-w(1))))  % Convert argument of periapsis to degrees
title('Variation of Argument of Periapsis (ω)')
xlabel('Time (days)')
ylabel('ω (deg)')

figure(5)
plot(t/86400, mech)
title(' Conservation of Mechanical Energy')
xlabel('Time (days)')
ylabel('Mechanical Energy, km^2/s^2')


function common_axis_settings
% wwwwwwwwwwwwwwwwwwwwwwwwwww
%{
This function establishes axis properties common to the several plots.
%}
% ---------------------------
%text(0, 0, 0, "o")
axis("equal")
view([2,4,1.2])
grid on
axis equal
xlabel("X (km)")
ylabel("Y (km)")
zlabel("Z (km)")
end %common_axis_setting
end