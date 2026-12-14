clear; clc;

[theta, phi] = meshgrid(linspace(0, pi, 100), linspace(0, 2*pi, 100));

% 1. Isotropic
R_iso = ones(size(theta));

% 2. Omnidirectional
R_omni = abs(sin(theta));

% 3. Directional
n = 10;
R_dir = abs(cos(theta)).^n;

% تحويل إلى Cartesian
[X_iso,Y_iso,Z_iso] = sph2cart(phi, pi/2-theta, R_iso);
[X_omni,Y_omni,Z_omni] = sph2cart(phi, pi/2-theta, R_omni);
[X_dir,Y_dir,Z_dir] = sph2cart(phi, pi/2-theta, R_dir);

figure;

subplot(1,3,1)
surf(X_iso, Y_iso, Z_iso)
title('Isotropic')
shading interp

subplot(1,3,2)
surf(X_omni, Y_omni, Z_omni)
title('Omnidirectional')
shading interp

subplot(1,3,3)
surf(X_dir, Y_dir, Z_dir)
title('Directional')
shading interp