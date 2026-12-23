clc
Nmedia = nargout(str2func("G_kp_besselj"));

%% Materials parameters

dataDir = "Materials";
lam = 0.710;

nb = readmatrix(fullfile(dataDir, "nbk7.txt"), "NumHeaderLines", 1);
cr = readmatrix(fullfile(dataDir, "cr.txt"),"NumHeaderLines",1);
au = readmatrix(fullfile(dataDir, "au.txt"), "NumHeaderLines", 1);
wa = readmatrix(fullfile(dataDir, "h2o.txt"), "NumHeaderLines", 1);

n2 = []; d2 = [];
if(Nmedia == 4)
    n2 = interp1(cr(:,1), cr(:,2), lam, "pchip") + ...
        1i*interp1(cr(:,1), cr(:,3), lam, "pchip");
    d2 = 2e-3;
end

n = [
    interp1(nb(:,1), nb(:,2), lam, "pchip"), ...
    n2, ...
    interp1(au(:,1), au(:,2), lam, "pchip") + ...
        1i*interp1(au(:,1), au(:,3), lam, "pchip"), ...
    interp1(wa(:,1), wa(:,2), lam, "pchip") + ...
        1i*interp1(wa(:,1), wa(:,3), lam, "pchip")
];

k0 = 2*pi/lam;
d = [0, d2, 50e-3, 0]*n(1)*k0;

e = n.^2;