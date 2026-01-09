function [psi, u, r] = paramsLimit(psi, u, r, UUV)
if psi > toRadian(180)
    psi = psi - toRadian(180);
elseif psi < -toRadian(180)
    psi = psi + toRadian(180);
end

u = min(u, UUV.u_max_FWD);
u = max(u, UUV.u_max_REV);
r = min(r, UUV.r_max);
r = max(r, -UUV.r_max);
end