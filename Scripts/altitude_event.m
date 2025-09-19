function[value, isterminal, direction] = altitude_event(~,y)
% Terminates the solver when satellite altitude is less than 100km above
% the surface of Earth

 R_earth = 6378.1;
 critical_altitude = 100;

 R = y(1:3);
 alt = norm(R) - R_earth;

 value = alt - critical_altitude;
 isterminal = -1;
 direction = -1;
end