function p_sun = sun_grav(JD, pos)

mu_sun = 132.712e9;

R_sun = position_of_sun(JD);
r_sun = norm(R_sun);

R_rel = R_sun' - pos;
r_rel = norm(R_rel);


q = dot(pos, (2*(R_sun') - (pos)))/r_sun^2;
Fq = (q^2-3*q+3)/(1+(1-q)^1.5)*q;

p_sun = mu_sun/r_rel^3 * (Fq*(R_sun')-(pos));

end