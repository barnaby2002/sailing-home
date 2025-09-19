function E = M_to_E(M, e)

error = 1e-8;

if M < pi
    E = M + e/2;
else
    E = M - e/2;
end

ratio = 1;
while abs(ratio) > error
    ratio = (E-e*sin(E) - M)/(1-e*cos(E));
    E = E - ratio;
end

end