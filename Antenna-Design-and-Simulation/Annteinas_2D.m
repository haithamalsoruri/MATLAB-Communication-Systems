clear; clc; close all;

theta = linspace(0, 2*pi, 1000);

% 1. Isotropic
P_iso = ones(size(theta));

% 2. Omnidirectional
P_omni = abs(sin(theta));

% 3. Directional
n = 8;
P_dir = abs(cos(theta)).^n;

figure;

subplot(1,3,1)
polarplot(theta, P_iso)
title('Isotropic')

subplot(1,3,2)
polarplot(theta, P_omni)
title('Omnidirectional')

subplot(1,3,3)
polarplot(theta, P_dir)
title('Directional')