close all
clear all
clc

%% Fresnel coefficients

Nmedia = 4;

%% Model parameters

dataDir = "Materials";
lam = 0.710;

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
d = [0, 2e-3, 50e-3, 0]*n(1)*k0;

e = n.^2;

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

%%

theta0 = deg2rad(68);

k1 = n(1).*k0;

w0x = 500/k1;

Nx = 2048; Nz = 512;

xmax = 2*k1*w0x;
x = xmax*linspace(-1,1,Nx);
z = 1000/k1*linspace(-1,1,Nz);

r(1,1,:) = x; r(2:3,1,:) = 0;

kx = linspace(0.9,0.9999,Nx);

Ri = Ry(theta0);

temp = pagemtimes(Ri,gaussian_beam(pagemtimes(Ri.',r),1,w0x,w0x));
ei(:,1) = squeeze(sqrt( temp(1,1,:).^2 + temp(3,1,:).^2 ));

Ei = mdft(ei.',x,[0],kx,[0]).';

%%

handle = str2func("fresnel_coefficients");

nout = nargout(handle);
fb_coefs = cell(1,nout);

[fb_coefs{:}] = fresnel_coefficients(kx,e,d);

fb_coefs = reshape(fb_coefs,Nmedia,[]);

%%

handle = str2func("fresnel_coefficients");

for i=1:Nz
    ell = find(z(i) < cumsum([d(1:(Nmedia-1)), Inf]),1,'first');
    zell = sum(d(1:ell),2);

    Kzell = 1i*sqrt(1i*(kx - sqrt(e(ell)./e(1)) )).*sqrt(-1i.*(kx + sqrt(e(ell)./e(1)) ));

    fp(:,1) = fb_coefs{ell,1}.*exp( 1i.*Kzell.*(z(i)-zell));
    bp(:,1) = fb_coefs{ell,2}.*exp(-1i.*Kzell.*(z(i)-zell));

    Eo = (fp + bp).*Ei.*exp(1i.*kx.'.*xmax);

    eo(Nz - i + 1,:) = midft(Eo.',x,[0],kx,[0]);
end

%%

close all

I = abs(eo).^2; I = I./max(I,[],'all');

imagesc(I,XData=x,YData=z), colormap hot, xlim(xmax/4*[-1,1])

%%
function E = gaussian_beam(r, n, w0x, w0y)

colons = repmat({':'},1,ndims(r)-2);

x(:,1,colons{:}) = r(1,1,colons{:}); 
y(:,1,colons{:}) = r(2,1,colons{:}); 
z(:,1,colons{:}) = r(3,1,colons{:});

zRx = n*w0x^2/2;
zRy = n*w0y^2/2;

qx = z - 1i*zRx;
qy = z - 1i*zRy;

U = 1./sqrt(qx.*qy).*exp(0.5i*n.*(x.^2./qx + y.^2./qy));

E(1,1,colons{:}) = U;
E(3,1,colons{:}) = -x./qx;

end