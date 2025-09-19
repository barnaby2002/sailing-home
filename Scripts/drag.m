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



