function a = a_from_mean_motion(n, mu)
% finding semi-major axis from mean motion and gravitational parameter

% convert mean motions from revolutions per day to radians per second
n = n * 2 * pi/86400;

% now convert to semi-major axis
a = (mu/(n^2))^(1/3);

end