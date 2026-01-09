function [dx, dy, da] = UUVModel(psi, u, r)
dx = u*cos(psi);
dy = u*sin(psi);
da = r;
end