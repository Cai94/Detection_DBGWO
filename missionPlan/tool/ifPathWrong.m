function flag = ifPathWrong(UUV, Map, x_strat, y_strat, psi_strat, u, r)

flag = 0;
n = 1;
X_box(n) = x_strat;
Y_box(n) = y_strat; 
Psi_box(n) = psi_strat; 
for ti = 0: UUV.dt_observe: UUV.T
    [dx, dy, dpsi] = UUVModel(psi_strat, u, r);
    dx = dx * UUV.dt_observe;
    dy = dy * UUV.dt_observe;
    dpsi = dpsi * UUV.dt_observe;
    n = n + 1;
    X_box(n) = X_box(n-1) + dx;
    Y_box(n) = Y_box(n-1) + dy;
    Psi_box(n) = Psi_box(n-1) + dpsi;
    xx = round(X_box(n));
    yy = round(Y_box(n));
    if xx < 1 || xx > size(Map.Domain,1) || yy < 1 || yy > size(Map.Domain,2)
        flag = 1;
        break
    elseif Map.Domain(xx, yy) == 0
        flag = 1;
        break
    end
end
end