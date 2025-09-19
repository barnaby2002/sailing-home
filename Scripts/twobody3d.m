function twobody3d

clc; clear all; close all;
G = 6.67259e-20;

m1 = 1e26;
m2 = 1e26;
t0 = 0;
tf = 480;

R1_0 = [0; 0; 0];
R2_0 = [3000; 0; 0];

V1_0 = [10; 20; 30];
V2_0 = [0; 40; 0];

y0 = [R1_0; R2_0; V1_0; V2_0];

opts = odeset('Reltol',1e-13,'AbsTol',1e-14,'Stats','on');
[t, y] = ode113(@rates, [t0 tf], y0, opts);

output
return

function dydt = rates(t, y)

R1 = [y(1); y(2); y(3)];
R2 = [y(4); y(5); y(6)];

V1 = [y(7); y(8); y(9)];
V2 = [y(10); y(11); y(12)];

r = norm(R2 - R1);

A1 = G*m2*(R2-R1)/r^3;
A2 = G*m1*(R1-R2)/r^3;

dydt = [V1; V2; A1; A2];

end

function output

X1 = y(:,1); Y1 = y(:,2); Z1 = y(:,3);
X2 = y(:,4); Y2 = y(:,5); Z2 = y(:,6);

XG=[]; YG=[]; ZG=[];
for i = 1:length(t)
    XG = [XG; (m1*X1(i) + m2*X2(i))/(m1+m2)];
    YG = [YG; (m1*Y1(i) + m2*Y2(i))/(m1+m2)];
    ZG = [ZG; (m1*Z1(i) + m2*Z2(i))/(m1+m2)];
end

figure (1)
title("Figure 2.3: Motion relative to the inertial frame")
hold on
plot3(X1, Y1, Z1, "-r")
plot3(X2, Y2, Z2, "-g")
plot3(XG, YG, ZG, "-b")
common_axis_settings
figure (2)
title("Figure 2.4a: Motion of m2 and G relative to m1")
hold on
plot3(X2 - X1, Y2 - Y1, Z2 - Z1, "-g")
plot3(XG - X1, YG - Y1, ZG - Z1, "-b")
common_axis_settings
figure (3)
title("Figure 2.4b: Motion of m1 and m2 relative to G")
hold on
plot3(X1 - XG, Y1 - YG, Z1 - ZG, "-r")
plot3(X2 - XG, Y2 - YG, Z2 - ZG, "-g")
common_axis_settings

function common_axis_settings
% wwwwwwwwwwwwwwwwwwwwwwwwwww
%{
This function establishes axis properties common to the several plots.
%}
% ---------------------------
text(0, 0, 0, "o")
axis("equal")
view([2,4,1.2])
grid on
axis equal
xlabel("X (km)")
ylabel("Y (km)")
zlabel("Z (km)")
end %common_axis_setting
end

end