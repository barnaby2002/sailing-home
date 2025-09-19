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