clear all
close all
clc

%% Def

Nmedia = 3;

medium = sym("ell");

e = sym("epsilon",[1 Nmedia]);

d = sym("d", [1 Nmedia]);

kp = sym("kappa_rho");

assume(real(kp),'positive');

for m=1:Nmedia
    eval("syms d" + num2str(m,"%d"));
    if(m == 1 || m == Nmedia)
        d(m) =  0;
        assumeAlso(e(m),'positive');
    else
        assumeAlso(d(m),'positive');
        assumeAlso(imag(e(m)),'positive');
    end
end

assumeAlso(-( real(e(Nmedia-1)) + e(1) ) ,'positive');

d_list = [sym("d1"), d(2:(Nmedia-1)), sym("d"+num2str(Nmedia,"%d"))];

vars1 = { kp, e, d_list }

%% Fresnel and Matrix Transfer Method

syms kz(mmm)

ra = @(i,j) reflectance(i,j);
ta = @(i,j) transmittance(i,j);

M = @(m) (1./ta(m,m-1)).*( diag(exp(1i.*kz(m).*d(m).*[1,-1]))*...
    [ta(m-1,m).*ta(m,m-1) - ra(m-1,m).*ra(m,m-1), ra(m,m-1); -ra(m-1,m), 1]);

T{1} = eye(2);

for m = 2:Nmedia
    T{m} = M(m)*T{m-1};
end

aa = T{Nmedia}(1,1);
bb = T{Nmedia}(1,2);
cc = T{Nmedia}(2,1);
dd = T{Nmedia}(2,2);

SN = (1./dd).*[aa.*dd-bb.*cc, bb; -cc, 1];

r1N = SN(2,1);

Gamma = [1; r1N];

fa = @(m) string(simplify([1,0]*T{m}*Gamma));
ba = @(m) string(simplify([0,1]*T{m}*Gamma));

%% kz Root continuation

k = @(m) sqrt(e(m)./e(1));
kz = @(m) 1i.*sqrt( 1i.*( kp -  k(m)) ).*sqrt(-1i.*( kp + k(m) ));

%% TM coefficients

A = @(m,n) (e(n).*kz(m) - e(m).*kz(n));
B = @(m,n) 2.*sqrt( e(m).*e(n) );
D = @(m,n) e(n).*kz(m) + e(m).*kz(n);

for m=1:Nmedia
    fp{m} = simplify(sym(eval(fa(m))));
    bp{m} = simplify(sym(eval(ba(m))));

    [~,den_fp] = numden(fp{m});
    [~,den_bp] = numden(bp{m});

    denominators_p(m,:) = [den_fp,den_bp];
end

den_p_lcm = lcm(denominators_p);

%% Generate MATLAB function for TM fresnel coef. denominator

matlabFunction(den_p_lcm,File="fresnel_tm_den_poly",Vars=vars1,Optimize=true);

%% TE coefficients

A = @(m,n) (kz(m) - kz(n));
B = @(m,n) 2;
D = @(m,n) kz(m) + kz(n);

for m=1:Nmedia
    fs{m} = simplify(sym(eval(fa(m))));
    bs{m} = simplify(sym(eval(ba(m))));
end

%% Generate MATLAB function for all media fresnel coefficients

matlabFunction(fp{:},bp{:},fs{:},bs{:},File="fresnel_coefficients",Vars=vars1,Optimize=true);

%% Full dyadic computation
clc
rho = sym("rho_delta");
z = sym("z");

assumeAlso(rho,"positive");
assumeAlso(z,"real");

phi = sym("phi_delta");
assumeAlso(phi,"real");

Rho  = [ cos(phi);sin(phi);0];
Phi = [-sin(phi);cos(phi);0];
Z   = [0;0;1];

ZZ = Z*Z.';
I_ZZ = eye(3) - ZZ;

ZRho = Z*Rho.';
RhoZ = Rho*Z.';

RhoRho = Rho*Rho.';
PhiPhi = Phi*Phi.';

syms besselj(nu, x, sc) besselh(nu, type, x, sc)

zell = @(medium) sum(d(1:medium),2);

phSc = sym("phSc");

fPhase = @(medium) exp( 1i.*(  kz(medium).*(z - zell(medium)) + phSc ));
bPhase = @(medium) exp( 1i.*( -kz(medium).*(z - zell(medium)) + phSc ));

phScBessel = -1i.*abs(imag(kp.*rho));
phScHankel = kp.*rho;

for m=1:Nmedia
for pol = ["TM","TE"]
    
if pol == "TM"
    fpz = fp{m}.*fPhase(m);
    bpz = bp{m}.*bPhase(m);
    fsz = 0; bsz = 0;
else
    fpz = 0; bpz = 0;
    fsz = fs{m}.*fPhase(m);
    bsz = bs{m}.*bPhase(m);
end

if m==1
    fpz = 0; fsz = 0;
elseif m == Nmedia
    bpz = 0; bsz = 0;
end

I1 = kp.*( kp.^2./( k(m).*k(1) ).*(fpz + bpz) );
I2 = kp.*( ( ( kz(m).*kz(1) )./( k(m).*k(1) ).*(fpz - bpz) + (fsz + bsz) )./2 );
I3 = kp.*( -1i.*kp.*(fpz + bpz).*kz(1)./( k(m).*k(1) ) );
I4 = kp.*( -1i.*kp.*(fpz - bpz).*kz(m)./( k(m).*k(1) ) );
I5 = kp.*( ( ( ( kz(m).*kz(1) )./( k(m).*k(1) ).*(-(fpz - bpz)) + ( fsz + bsz ) )./2 ) );

common_fctrs = {(I1.*ZZ + I2.*I_ZZ), (I3.*ZRho + I4.*RhoZ), (I5.*(RhoRho - PhiPhi))};

G_kp_besselj_m = zeros(3);
G_kp_besselh_1_m.near = zeros(3);
G_kp_besselh_1_m.far  = zeros(3);

G_kp_besselh_2_m.near = zeros(3);
G_kp_besselh_2_m.far  = zeros(3);

for i=1:3
    G_kp_besselj_m   = G_kp_besselj_m + ...
        subs(common_fctrs{i},{phSc},{phScBessel}).*besselj(i-1,kp.*rho,1);
    
    for field = ["near", "far"]

        if(field == "near")
            hankel1 = @(nu, x) besselh(nu, 1, x, 1);
        else
            hankel1 = @(nu, x) sqrt(2./(pi*x)).*exp(-1i*(nu*pi/2 + pi/4));
        end

        G_kp_besselh_1_m.(field) = G_kp_besselj_m + ...
            subs( ...
                common_fctrs{i}, ...
            {phSc},{phScHankel}).*hankel1(i-1,kp.*rho);

        G_kp_besselh_2_m.(field) = G_kp_besselj_m + ...
            subs( ...
                subs(common_fctrs{i},{phSc},{phScHankel}), ...
            {kp},{conj(kp)}).*conj(hankel1(i-1,kp.*rho));
    end

    G_kp_besselj.(pol){m} = G_kp_besselj_m(:);

    G_kp_besselh_1.(pol).near{m} = G_kp_besselh_1_m.near(:);
    G_kp_besselh_1.(pol).far{m}  = G_kp_besselh_1_m.far(:);

    G_kp_besselh_2.(pol).near{m} = G_kp_besselh_2_m.near(:);
    G_kp_besselh_2.(pol).far{m}  = G_kp_besselh_2_m.far(:);
end
end
end

%%

for pol = ["TM","TE"]
    matlabFunction( ...
        G_kp_besselj.(pol){:}, ...
        File="G_kp_" + pol + "_besselj", ...
        Vars={ kp, e, d_list, rho, phi, z}, ...
    Optimize=true);

    for field = ["near","far"]
        matlabFunction( ...
            G_kp_besselh_1.(pol).(field){:}, ...
            File="G_kp_" + pol + "_" + field + "_hankel1", ...
            Vars={ kp, e, d_list, rho, phi, z}, ...
        Optimize=true);

        matlabFunction( ...
            G_kp_besselh_2.(pol).(field){:}, ...
            File="G_kp_" + pol + "_" + field + "_hankel2", ...
            Vars={ kp, e, d_list, rho, phi, z}, ...
        Optimize=true);
    end
end

%%

function out = reflectance(i,j)

syms A(x,y)
syms D(x,y)

if(i <= j)
    a = A(i,j);
    d = D(i,j);
else
    a =-A(j,i);
    d = D(j,i);
end

out = a./d;

end

function out = transmittance(i,j)

syms B(x,y)
syms D(x,y)
syms kz(z)

a = i;
if a > j
    i=j; j=a;
end

b = kz(a).*B(i,j);
d = D(i,j);

out = b./d;

end