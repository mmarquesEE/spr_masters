function Out = mdft(In,x,y,kx,ky)
%MDFT calculates 2D DFT using matrix triple product (MTP)
%
% LIU Xin
% liuxin24@hku.hk
% Dec.29, 2021

X = reshape(x,[],1);
YT = reshape(y,1,[]);

KxT = reshape(kx,1,[]);
Ky = reshape(ky,[],1);

Mx = exp(-1i*X*KxT);
My = exp(-1i*Ky*YT);
Out = My*In*Mx;

end