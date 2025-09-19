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
MATLAB Scripts e19
ylabel("Y (km)")
zlabel("Z (km)")
end %common_axis_setting