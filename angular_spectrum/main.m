close all
clear all
clc

%% Fresnel coefficients

Nmedia = 3;

fresnel_coefficients = str2func("fresnel_coefficients");

%% Model parameters

dataDir = "Materials";
lam = 0.67;

nb = readmatrix(fullfile(dataDir, "nbk7.txt"), "NumHeaderLines", 1);
cr = readmatrix(fullfile(dataDir, "cr.txt"),"NumHeaderLines",1);
au = readmatrix(fullfile(dataDir, "au.txt"), "NumHeaderLines", 1);
wa = readmatrix(fullfile(dataDir, "h2o.txt"), "NumHeaderLines", 1);

n = [
    interp1(nb(:,1), nb(:,2), lam, "pchip"), ...
    interp1(cr(:,1), cr(:,2), lam, "pchip") + ...
        1i*interp1(cr(:,1), cr(:,3), lam, "pchip"), ...
    interp1(au(:,1), au(:,2), lam, "pchip") + ...
        1i*interp1(au(:,1), au(:,3), lam, "pchip"), ...
    interp1(wa(:,1), wa(:,2), lam, "pchip") + ...
        1i*interp1(wa(:,1), wa(:,3), lam, "pchip")
];

k0 = 2*pi/lam;
d = [0, 0.05, 0]*n(1)*k0;

e = n.^2;

%%



%% Rotation matrices

Rx = @(theta) [ 1      0           0;
          0   cos(theta)  -sin(theta);
          0   sin(theta)   cos(theta) ];

Ry = @(theta) [ cos(theta)   0   sin(theta);
             0         1      0;
         -sin(theta)   0   cos(theta) ];

Rz = @(theta) [ cos(theta)  -sin(theta)   0;
          sin(theta)   cos(theta)   0;
              0            0        1 ];
