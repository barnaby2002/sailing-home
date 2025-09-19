function inShadow = inShadow(sunPos, satPos)
    % Returns true if the satellite is in Earth's shadow (umbra), false otherwise
    
    R_earth = 6378.1; % Earth radius in km
    
    % Normalize vectors
    sunDir = sunPos / norm(sunPos);
    satDir = satPos / norm(satPos);
    
    % Angular separation between Sun and satellite (as seen from Earth)
    theta = acos(dot(sunDir, satDir));
    
    % Angular radius of Earth as seen from the satellite and Sun
    theta1 = asin(R_earth / norm(satPos)); % from satellite
    theta2 = asin(R_earth / norm(sunPos)); % from Sun
    
    % If satellite is within the Earth's shadow cone
    if theta < theta1 + theta2
        inShadow = true;
    else
        inShadow = false;
    end
    
end
    