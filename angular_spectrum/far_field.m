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

w0x = 2/k1;
w0y = 20/k1;

Nx = 200; Ny = 200;

x = k1*w0x*linspace(-2,2,Nx);
y = k1*w0y*linspace(-2,2,Ny);

kx = linspace(0.9,0.97,Nx);
ky = 2.5e-3*linspace(-1,1,Ny);

[X,Y] = meshgrid(x,y);
Z = zeros(size(X,1),size(X,2));

[Kx,Ky] = meshgrid(kx,ky);

coordinates = {X,Y,Z};

for i=1:3
    r(i,1,:,:) = coordinates{i};
end

Kp = (Kx.^2 + Ky.^2).^(1/2);

handle = str2func("fresnel_coefficients");

Kz1 = 1i*sqrt(1i*(Kp - 1)).*sqrt(-1i.*(Kp + 1));
KzN = 1i*sqrt(1i*( Kp - sqrt(e(Nmedia)/e(1)) )).*...
                sqrt(-1i*( Kp + sqrt(e(Nmedia)/e(1)) ));

K1(1,1,:,:) = Kx; K1(2,1,:,:) = Ky; K1(3,1,:,:) =  Kz1;
Kr(1,1,:,:) = Kx; Kr(2,1,:,:) = Ky; Kr(3,1,:,:) = -Kz1;
KN(1,1,:,:) = Kx; Kr(2,1,:,:) = Ky; Kr(3,1,:,:) = -KzN;

svec = pagemtimes(skew([0;0;1]),K1);
svec = normalize(svec,'norm');

p1_f = cross(svec,K1);
p1_b = cross(svec,Kr);

p1_f = cross(svec,KN);

%%
nout = nargout(handle);
fb_coefs = cell(1,nout);

[fb_coefs{:}] = fresnel_coefficients(Kp,e,d);

fb_coefs = reshape(fb_coefs,Nmedia,[]);

fp1(1,1,:,:) = fb_coefs{1,1};
fs1(1,1,:,:) = fb_coefs{1,3};

bp1(1,1,:,:) = fb_coefs{1,2};
bs1(1,1,:,:) = fb_coefs{1,4};

fpN(1,1,:,:) = fb_coeffs{Nmedia,1};
fsN(1,1,:,:) = fb_coeffs{Nmedia,3};

%% Far field

Ri = Ry(rad2deg(theta0));

ei = pagemtimes(Ri,gaussian_beam(pagemtimes(Ri.',r),1,w0x,w0y));

for i=1:3
    Ei(i,1,:,:) = mdft(squeeze(ei(i,1,:,:)),x,y,kx,ky);
end

Eip = dot(p1_f,Ei);
Eis = dot(svec,Ei);

Erp = bp1.*Eip;
Ers = bs1.*Eis;

Er = Erp.*p1_b + Ers.*svec;

Ro = roty(180 - rad2deg(theta0));

Er = Kr(3,1,:,:).*Er.*exp(1i.*k1.*50e3);

Erx = squeeze(Er(1,1,:,:));
Ery = squeeze(Er(2,1,:,:));
Erz = squeeze(Er(3,1,:,:));

I = abs(Erx).^2 + abs(Ery).^2 + abs(Erz).^2;
I = I./max(I,[],'all');

imagesc(I,XData=rad2deg(asin(kx))), colormap gray
figure, plot(rad2deg(asin(kx)),squeeze(mean(I,1)));

%% Near field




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