function w0 = zeroGyro(imu)
    still = imu.t <= imu.t(1) + 5;
    w0 = imu.w - mean(imu.w(still,:), 1);
end