function  radtest2(coe0, msat, length, mu, epoch_year, epoch_day)

% run with no perturbations
perturbations = [0;0;0;0;0];
[t1, y1] = coe_to_trajectory(coe0, msat, length, mu, epoch_year, epoch_day, "", perturbations, false);
f1 = figure;
f2 = figure;
output(t1, y1, mu, "no perturbations", f1, f2)

% run with solar radiation % note: area is set to 0
perturbations = [1;0;0;0;0];
[t2, y2] = coe_to_trajectory(coe0, msat, length, mu, epoch_year, epoch_day, "", perturbations, false);
f3 = figure;
f4 = figure;
output(t2, y2, mu, "solar radiation", f3, f4)
