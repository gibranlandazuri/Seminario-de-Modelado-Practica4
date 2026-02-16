function dx = disco2(~, x, m, k)

dx = zeros(2,1);

dx(1) = x(2);
dx(2) = -(2*k)/(3*m) * x(1);

end

