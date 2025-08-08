% % 6D Hyperchaotic System - Dense Chaotic Attractor Visualizations
% 
% % Parameters
% a = 18;   b = 16;   c = 0.5;
% d = 5.3;  e = 32;   f = 9;
% g = 5;    h = 2;    i = 4.1;
% j = 3;    k = 12;   l = 4; m = 50;
% 
% % System definition
% sys = @(t, x) [
%     -a*x(1) + b*x(2) - a*x(6)*cos(x(4)) - c*x(3)*x(5);
%     -d*x(2) + e*x(1) - f*x(1)*cos(x(5)) - g*x(1)*x(3);
%     -h*x(3) - i*x(1) + j*x(4)*sin(x(1)) + x(1)*x(2);
%     -h*x(4) + k*x(2) - g*x(1)*cos(x(6)) - x(2)*x(3);
%     -h*x(5) + x(3) - l*x(3)*cos(x(2)) - x(1)*x(2);
%     -m*x(6) + j*x(5) + l*x(2)*sin(x(3)) - l*x(3)*x(4)
% ];
% 
% % Simulation settings
% numTraj = 50;
% tspan = [0 100];
% N = 50; % Points per trajectory (increase for smoother plots)
% colors = jet(numTraj);
% base_init = [0.1 0.5 3.5 0.6 0.4 0.1];
% 
% % 3D PHASE SPACES TO PLOT
% phase_pairs = {
%     [1 2 3],   'x_1', 'x_2', 'x_3', 'Chaotic Attractor: (x, y, z)';
%     [1 2 6],   'x_1', 'x_2', 'x_6', 'Chaotic Attractor: (x, y, v)';
%     [3 2 1],   'x_3', 'x_2', 'x_1', 'Chaotic Attractor: (z, y, x)';
%     [6 1 2],   'x_6', 'x_1', 'x_2', 'Chaotic Attractor: (v, x, y)';
%     [2 3 1],   'x_2', 'x_3', 'x_1', 'Chaotic Attractor: (y, z, x)';
%     };
% 
% % 2D PHASES
% ph2d = {
%     [3 2], 'x_3', 'x_2', 'z vs y';
%     [1 3], 'x_1', 'x_3', 'x vs z';
%     [1 2], 'x_1', 'x_2', 'x vs y';
%     [3 1], 'x_3', 'x_1', 'z vs x';
%     };
% 
% %% 3D Plots with Full Cuboid
% 
% figure;
% for n = 1:size(phase_pairs,1)
%     subplot(2,3,n)
%     hold on;
%     % Store min/max for all axes across all trajectories
%     all_x = []; all_y = []; all_z = [];
%     for k = 1:numTraj
%         x0 = base_init + 0.01*randn(1,6);
%         [t, X] = ode45(sys, linspace(tspan(1),tspan(2),N), x0);
%         ind = phase_pairs{n,1};
%         xp = X(:, ind(1));
%         yp = X(:, ind(2));
%         zp = X(:, ind(3));
%         plot3(xp, yp, zp, 'Color', colors(k,:), 'LineWidth', 0.7);
%         all_x = [all_x; xp];
%         all_y = [all_y; yp];
%         all_z = [all_z; zp];
%     end
%     xlabel(phase_pairs{n,2});
%     ylabel(phase_pairs{n,3});
%     zlabel(phase_pairs{n,4});
%     title(phase_pairs{n,5});
%     view(45, 20);
%     grid on;
%     % box on;
%     % ---- DRAW 3D CUBOID ----
%     % Calculate full range to cover all points
%     xl = [min(all_x) max(all_x)];
%     yl = [min(all_y) max(all_y)];
%     zl = [min(all_z) max(all_z)];
%     % 8 cuboid corners
%     cubepoints = [
%         xl(1) yl(1) zl(1);
%         xl(1) yl(1) zl(2);
%         xl(1) yl(2) zl(1);
%         xl(1) yl(2) zl(2);
%         xl(2) yl(1) zl(1);
%         xl(2) yl(1) zl(2);
%         xl(2) yl(2) zl(1);
%         xl(2) yl(2) zl(2)
%     ];
%     % Cuboid edges as pairs of indices
%     cube_edges = [
%         1 2; 1 3; 1 5;
%         2 4; 2 6;
%         3 4; 3 7;
%         4 8;
%         5 6; 5 7;
%         6 8;
%         7 8
%     ];
%     % Plot the cuboid box in black
%     for e = 1:size(cube_edges,1)
%         plot3( ...
%             cubepoints(cube_edges(e,:),1), ...
%             cubepoints(cube_edges(e,:),2), ...
%             cubepoints(cube_edges(e,:),3), ...
%             'k-', 'LineWidth', 0.5 ...
%         );
%     end
%     hold off;
% end
% sgtitle('Dense 3D Hyperchaotic Attractors with 3D Cuboid Frame');
% 
% %% 2D Projections (Standard Boxed)
% 
% figure;
% for n = 1:size(ph2d,1)
%     subplot(2,2,n)
%     hold on;
%     for k = 1:numTraj
%         x0 = base_init + 0.01*randn(1,6);
%         [t, X] = ode45(sys, linspace(tspan(1),tspan(2),N), x0);
%         ind = ph2d{n,1};
%         plot(X(:, ind(1)), X(:, ind(2)), 'Color', colors(k,:), 'LineWidth', 0.7);
%     end
%     xlabel(ph2d{n,2});
%     ylabel(ph2d{n,3});
%     title(ph2d{n,4});
%     grid on;
%     % box on;
%     hold off;
% end
% sgtitle('Dense 2D Hyperchaotic Projections');
% 
% 
% 









% 6D Hyperchaotic System - Dense Chaotic Attractor Visualizations

% Parameters
a = 18;   b = 16;   c = 0.5;
d = 5.3;  e = 32;   f = 9;
g = 5;    h = 2;    i = 4.1;
j = 3;    k = 12;   l = 4; m = 50;

% System definition
sys = @(t, x) [
    -a*x(1) + b*x(2) - a*x(6)*cos(x(4)) - c*x(3)*x(5);
    -d*x(2) + e*x(1) - f*x(1)*cos(x(5)) - g*x(1)*x(3);
    -h*x(3) - i*x(1) + j*x(4)*sin(x(1)) + x(1)*x(2);
    -h*x(4) + k*x(2) - g*x(1)*cos(x(6)) - x(2)*x(3);
    -h*x(5) + x(3) - l*x(3)*cos(x(2)) - x(1)*x(2);
    -m*x(6) + j*x(5) + l*x(2)*sin(x(3)) - l*x(3)*x(4)
];

% Simulation settings
numTraj = 50;
tspan = [0 100];
N = 50; % Points per trajectory (increase for smoother plots)
colors = jet(numTraj);
base_init = [0.1 0.5 3.5 0.6 0.4 0.1];

% 3D PHASE SPACES TO PLOT
phase_pairs = {
    [1 2 3],   'x_1', 'x_2', 'x_3', 'Chaotic Attractor: (x, y, z)';
    [1 2 6],   'x_1', 'x_2', 'x_6', 'Chaotic Attractor: (x, y, v)';
    [3 2 1],   'x_3', 'x_2', 'x_1', 'Chaotic Attractor: (z, y, x)';
    [6 1 2],   'x_6', 'x_1', 'x_2', 'Chaotic Attractor: (v, x, y)';
    [2 3 1],   'x_2', 'x_3', 'x_1', 'Chaotic Attractor: (y, z, x)';
    };

% 2D PHASES
ph2d = {
    [3 2], 'x_3', 'x_2', 'z vs y';
    [1 3], 'x_1', 'x_3', 'x vs z';
    [1 2], 'x_1', 'x_2', 'x vs y';
    [3 1], 'x_3', 'x_1', 'z vs x';
    };

%% 3D Plots with Box Outline
figure;
for n = 1:size(phase_pairs,1)
    subplot(2,3,n)
    hold on;
    for k = 1:numTraj
        x0 = base_init + 0.01*randn(1,6);
        [t, X] = ode45(sys, linspace(tspan(1),tspan(2),N), x0);
        ind = phase_pairs{n,1};
        xp = X(:, ind(1));
        yp = X(:, ind(2));
        zp = X(:, ind(3));
        plot3(xp, yp, zp, 'Color', colors(k,:), 'LineWidth', 0.7);
    end
    xlabel(phase_pairs{n,2});
    ylabel(phase_pairs{n,3});
    zlabel(phase_pairs{n,4});
    title(phase_pairs{n,5});
    view(45, 20);
    % grid on;
    box on; % Enable box outline
    hold off;
end
sgtitle('Dense 3D Hyperchaotic Attractors with Box Outline');

%% 2D Projections (Standard Boxed)
figure;
for n = 1:size(ph2d,1)
    subplot(2,2,n)
    hold on;
    for k = 1:numTraj
        x0 = base_init + 0.01*randn(1,6);
        [t, X] = ode45(sys, linspace(tspan(1),tspan(2),N), x0);
        ind = ph2d{n,1};
        plot(X(:, ind(1)), X(:, ind(2)), 'Color', colors(k,:), 'LineWidth', 0.7);
    end
    xlabel(ph2d{n,2});
    ylabel(ph2d{n,3});
    title(ph2d{n,4});
    % grid on;
    box on; % Enable box outline
    hold off;
end
sgtitle('Dense 2D Hyperchaotic Projections');