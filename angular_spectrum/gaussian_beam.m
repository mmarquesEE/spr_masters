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