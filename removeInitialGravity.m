function a0 = removeInitialGravity(imu)
    still = imu.t <= imu.t(1) + 5;
    a0 = imu.a - mean(imu.a(still,:), 1);
end

