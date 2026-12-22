clear all
close all
clc

%% Def

Nmedia = 4;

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

vars = { kp, e, d_list }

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

%%

matlabFunction(den_p_lcm,File="fresnel_tm_den_poly",Vars=vars,Optimize=true);

%% TE coefficients

A = @(m,n) (kz(m) - kz(n));
B = @(m,n) 2;
D = @(m,n) kz(m) + kz(n);

for m=1:Nmedia
    fs{m} = simplify(sym(eval(fa(m))));
    bs{m} = simplify(sym(eval(ba(m))));
end

%%

matlabFunction(fp{:},bp{:},fs{:},bs{:},File="fresnel_coefficients",Vars=vars,Optimize=true);

%%

rho = sym("rho");
z = sym("z");

assumeAlso(rho,"positive");
assumeAlso(z,"real");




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