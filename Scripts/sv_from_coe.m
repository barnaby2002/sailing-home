function [r, v] = sv_from_coe(COE, mu)
    % Extract orbital elements
    h = COE(:, 1);
    e = COE(:, 2);
    RA = COE(:, 3);
    incl = COE(:, 4);
    w = COE(:, 5);
    TA = COE(:, 6);

    % Perifocal frame vectors
    rp = (h.^2./mu) .* (1 ./ (1 + e .* cos(TA))) .* [cos(TA), sin(TA), zeros(size(TA))];
    vp = (mu./h) .* [-sin(TA), e + cos(TA), zeros(size(TA))];

    % Initialize output
    r = zeros(3, size(COE, 1));
    v = zeros(3, size(COE, 1));

    % Loop over each orbital element
    for i = 1:size(COE, 1)
        % Rotation matrices
        R3_RA = [cos(RA(i)),  sin(RA(i)), 0;
                 -sin(RA(i)),  cos(RA(i)), 0;
                 0,         0,       1];
        
        R1_i = [1, 0,            0;
                0, cos(incl(i)),    sin(incl(i));
                0, -sin(incl(i)),   cos(incl(i))];
        
        R3_w = [cos(w(i)),  sin(w(i)), 0;
                -sin(w(i)),  cos(w(i)), 0;
                0,         0,       1];
        
        % Transformation matrix
        Q_pX = R3_w * R1_i * R3_RA;
        
        % Geocentric equatorial frame vectors
        r(:, i) = Q_pX * rp(i, :)';
        v(:, i) = Q_pX * vp(i, :)';
    end
end