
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