function F_solar = radiation(~, pos, vel, sunPos, ~, As, active)
    % This function expects positions in km and returns force in kN
    
    % Ensure vectors are column vectors
    if size(pos, 2) > 1
        pos = pos';
    end
    if size(sunPos, 2) > 1
        sunPos = sunPos';
    end
    if size(vel, 2) > 1
        vel = vel';
    end
    
    % Check if spacecraft is in shadow
    if ~inShadow(sunPos, pos)
        F_solar = [0; 0; 0];
        return
    end
    
    % Vector from spacecraft to Sun
    sunDir = (sunPos - pos) / norm(sunPos - pos);
    
    % Set area to zero if moving towards the Sun
    if active && dot(vel, sunDir) > 0
        As = 0;
    end
    
    P_sr = 4.56e-6; % Solar radiation pressure in N/m^2
    
    % Cannonball model (theta = 0)
    zeta = 0.94; rho = 0.88;
    ef = 0.05; eb = 0.55;
    Bf = 0.79; Bb = 0.55;
    
    a1 = 0.5 * (1 + zeta * rho);
    a2 = 0.5 * (Bf * (1 - zeta) * rho + (1 - rho) * (ef * Bf - eb * Bb) / (ef + eb));
    cos_theta = 1;
    
    F_normal = 2 * P_sr * As * cos_theta * (a1 * cos_theta + a2);
    F_solar = (F_normal * sunDir);  % Convert from N
end
    