function N = initRot(imu)
    still = imu.t <= imu.t(1) + 5;
    a0 = mean(imu.a(still,:), 1);
    m0 = mean(imu.m(still,:), 1);

    up = a0 / norm(a0);
    north = m0 - dot(m0, up) * up;
    north = north / norm(north);
    east = cross(north, up);
    east = east / norm(east);
    north = cross(up, east);

    N = [east; north; up];
end
