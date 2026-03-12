%% %%%%%%%%%%%%%%%%%%%%%%
%% Created by Jax @ 20250708
%% 
%% %%%%%%%%%%%%%%%%%%%%%%
function [ rotMatrix, invrotMatrix ] = jx_rotMatrix(fatt)

axis_x = fatt(1);
axis_y = fatt(2);
axis_z = fatt(3);
theta_x = fatt(4);
theta_y = fatt(5);
theta_z = fatt(6);

Rx = [1,            0,                0;
    0, cosd(theta_x),   sind(theta_x);
    0, -sind(theta_x),  cosd(theta_x)];

Ry = [cosd(theta_y),  0,  -sind(theta_y);
    0,  1,              0;
    sind(theta_y),  0,  cosd(theta_y)];

Rz = [ cosd(theta_z),  sind(theta_z),  0;
    -sind(theta_z),  cosd(theta_z),  0;
    0,              0,  1];

rotMatrix    = Rx  * Rz * Ry ; 
    invrotMatrix = inv(Ry) * inv(Rz) *  inv(Rx);

end