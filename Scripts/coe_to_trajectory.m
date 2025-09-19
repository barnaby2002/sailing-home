function [times, states, p_radiation] = coe_to_trajectory(coe, msat, length, mu, initial_julian_day, perturbations, boom_length, modulated, opts)

    % Expects coe as a row vector

    R_earth = 6378.1;

    h = coe(1); % specific angular momentum
    e = coe(2); % scalar eccentricity
    RA = coe(3);% right ascension of the ascending node
    incl = coe(4);% inclination
    w = coe(5); % argument of perigee
    TA = coe(6);% true anomaly

    % find state vector

    [r, v] = sv_from_coe([h, e, RA, incl, w, TA], mu);
    y = [r, v];

    Area = ((2*boom_length)^2)/2;
    C_D = 1;

    % opts = odeset('Reltol',1e-12,'AbsTol',1e-12,'Stats','on', 'Event', @altitude_event);

    [times, states] = ode113(@cowell, [0 length], y, opts);

    num_steps = size(times, 1);
    p_radiation = zeros(num_steps, 3);

    for i = 1:num_steps
        y_current = states(i, :)'';
        JD = initial_julian_day + times(i)/86400;
        sunPos = position_of_sun(JD);
        F_radiation = radiation(coe, y_current(1:3), y_current(4:6), sunPos, 2, Area, true);
        p_radiation(i, :) = (F_radiation / msat)';
    end

    return;

    %% 
    function dydt = cowell(t, y)

        r = norm(y(1:3));

        grav = mu*(-y(1:3))/r^3;

        p_J2 = J2(y(1:3), mu, R_earth);

        JD = initial_julian_day + t/86400;
        sunPos = position_of_sun(JD);

        if modulated
            F_radiation = modulated_radiation(t, y(1:3), y(4:6), sunPos, mu, Area);
        else
            F_radiation = radiation(coe, y(1:3), y(4:6), sunPos, 2, Area, true);
        end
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

        acc = grav + p;

        dydt = [y(4:6); acc];

    end

end