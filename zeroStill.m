function X0 = zeroStill(t, X)
    still = t <= t(1) + 5;
    X0 = X - mean(X(still,:), 1);
end
