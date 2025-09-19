function [h, e, RA, incl, w, TA] = coe_from_sv(R, V, mu)

eps = 1e-10;

r = vecnorm(R);
v = vecnorm(V);

vr = sum(R .* V) ./ r;

H = cross(R, V, 1);
h = vecnorm(H);

incl = acos(H(3,:)./h);

N = cross([0;0;1] * ones(1, size(R,2)), H, 1);
n = vecnorm(N);

    % Preallocate output vectors
RA = zeros(1, size(R, 2));
w = zeros(1, size(R, 2));
TA = zeros(1, size(R, 2));

RA(n ~= 0) = acos(N(1, n~=0) ./ n(n~=0));
RA(N(2, :) < 0) = 2 * pi - RA(N(2, :) < 0);

E = (1./mu) .* ((v.^2 - mu./r).*R - r.*vr.*V);
e = vecnorm(E);

idx_n_ne_0 = (n ~= 0);
idx_e_gt_eps = (e > eps);
idx_w_calc = idx_n_ne_0 & idx_e_gt_eps;  % Only calculate w where n and e are non-zero
    
w(idx_w_calc) = acos(sum(N(:, idx_w_calc) .* E(:, idx_w_calc)) ./ ...
                     (n(idx_w_calc) .* e(idx_w_calc)));
w(E(3, :) < 0) = 2 * pi - w(E(3, :) < 0);

 % Calculate true anomaly (TA)
    idx_e_pos = (e > eps);  % Where eccentricity is positive
    TA(idx_e_pos) = acos(sum(E(:, idx_e_pos) .* R(:, idx_e_pos)) ./ ...
                         (e(idx_e_pos) .* r(idx_e_pos)));
    TA(vr < 0) = 2 * pi - TA(vr < 0);
    
    % Special case: circular orbits (e ≈ 0)
    idx_circular = ~idx_e_pos & idx_n_ne_0;  % Circular orbit case
    cp = cross(N, R, 1);  % Cross product between N and R
    idx_cp_pos = cp(3, :) >= 0;
    
    TA(idx_circular & idx_cp_pos) = acos(sum(N(:, idx_circular & idx_cp_pos) .* ...
                                              R(:, idx_circular & idx_cp_pos)) ./ ...
                                         (n(idx_circular & idx_cp_pos) .* r(idx_circular & idx_cp_pos)));
    
    TA(idx_circular & ~idx_cp_pos) = 2 * pi - ...
                                     acos(sum(N(:, idx_circular & ~idx_cp_pos) .* ...
                                              R(:, idx_circular & ~idx_cp_pos)) ./ ...
                                          (n(idx_circular & ~idx_cp_pos) .* r(idx_circular & ~idx_cp_pos)));

end