clear all
close all
clc

%%

materials_parameters;
rotation_matrices;

%%

Nkp = 256;
reax = linspace(0,2,Nkp);
imax = linspace(-1,1,Nkp);

[Reax,Imax] = meshgrid(reax,imax);

kp = Reax + 1i.*Imax;

R = 4*sqrt(2);
theta = deg2rad(70);

rho = R*sin(theta); z = -R*cos(theta);

G = cell(1,Nmedia);
[G{:}] = G_kp_besselj(kp(:).', e, d, rho, 0, z);

for i=1:Nmedia
    temp = reshape(G{i},3,3,Nkp,[]);
    G{i} = temp;
end

%%

fun = squeeze(G{1}(3,3,:,:));

complexPlot(kp,fun)