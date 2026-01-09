function [Reachable, UR, Psi] = reachable(UUV, Map, x, y, psi, u, r)

u_min = max([(u + UUV.du_max_REV), UUV.u_max_REV]);
u_max = min([(u + UUV.du_max_FWD), UUV.u_max_FWD]);
r_min = max([(r - UUV.dr_max), -UUV.r_max]);
r_max = min([(r + UUV.dr_max), UUV.r_max]);

Reachable = {};
UR = {}; 
Psi = {}; 
nu = 1;
for ui = u_min: UUV.du_observe: u_max
    nr = 1;
    for ri = r_min: UUV.dr_observe: r_max
        n = 1;
        X_box(n) = x;
        Y_box(n) = y; 
        Psi_box(n) = psi; 
        flag = 1; 
        for ti = 0: UUV.dt_observe: UUV.T
            [dx, dy, dpsi] = UUVModel(Psi_box(n), ui, ri);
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
                flag = 0; 
                break
            elseif Map.Domain(xx, yy) == 0
                flag = 0; 
                break
            end
        end
        if flag == 1
            Reachable{nu}(nr, 1) = X_box(end);
            Reachable{nu}(nr, 2) = Y_box(end);
            UR{nu, nr} = [ui, ri];
            Psi{nu, nr} = Psi_box(end);
            nr = nr + 1;
        end
    end
    nu = nu + 1;
end


Point_Reachable = [];
Point_UR = [];
Point_Psi = [];
for i = 1: length(Reachable)
    Point_Reachable = [Point_Reachable; Reachable{i}];
end
for i = 1: numel(UR)
    Point_UR = [Point_UR; UR{i}];
    Point_Psi = [Point_Psi; Psi{i}];
end

Reachable = Point_Reachable;
UR = Point_UR;
Psi = Point_Psi;

end