function Out = midft(In,x,y,kx,ky)
%MIDFT calculates 2D IDFT using matrix triple product (MTP)
%
% LIU Xin
% liuxin24@hku.hk
% Dec.29, 2021

XT = reshape(x,1,[]);
Y = reshape(y,[],1);

Kx = reshape(kx,[],1);
KyT = reshape(ky,1,[]);

Mx = exp(1i*Kx*XT);
My = exp(1i*Y*KyT);
Out = My*In*Mx;
Out = Out*(1/(2*pi*length(XT)*length(Y)));

end