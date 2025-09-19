function F_solar = modulated_radiation(t, pos, vel, sunPos, mu, As)

    % Apply radiation pressure only when eccentricity is increasing

    persistent prev_ecc;
    if isempty(prev_ecc)
        prev_ecc = 0;
    end

    [~, e, ~, ~, ~, ~] = coe_from_sv(pos, vel, mu);

    if isempty(prev_ecc) || e >= prev_ecc
        F_solar = radiation(t, pos, vel, sunPos, mu, As, false);
    else
        F_solar = [0; 0; 0]; % No radiation pressure when eccentricity is decreasing
    end

    prev_ecc = e; % Update the previous eccentricity for the next call

end