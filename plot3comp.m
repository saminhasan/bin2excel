function plot3comp(t, X, ttl, ytxt)
    figure("Name", ttl)
    tiledlayout(3,1)
    labs = ["x" "y" "z"];
    for j = 1:3
        nexttile
        plot(t, X(:,j)); grid on
        yline(0, "k:")
        ylabel(labs(j) + " " + ytxt)
    end
    xlabel("time (s)")
end
