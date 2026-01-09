function Individ = corrAndCalNewIndivid(Individ, UUV, Map)
nUUV = size(Individ.U, 1);
nT = size(Individ.U, 2);

for i = 1: nUUV
    for t = 1: nT
        Individ.U(i,t) = max([UUV.u_max_REV, Individ.U(i,t)]);
        Individ.U(i,t) = min([UUV.u_max_FWD, Individ.U(i,t)]);
        Individ.R(i,t) = max([-UUV.r_max, Individ.R(i,t)]);
        Individ.R(i,t) = min([UUV.r_max, Individ.R(i,t)]);
    end
end

[X,Y,~] = calXYA(UUV, Individ);

for i = 1: nUUV 
    u_strat = UUV.U_initial(i);
    r_strat = UUV.R_initial(i);
    x_strat = UUV.Point_initial(i,1);
    y_strat = UUV.Point_initial(i,2); 
    a_strat = UUV.Angle_initial(i); 
    for t = 1: nT
        [Reachable, UR, Psi] = reachable(UUV, Map, x_strat, y_strat, a_strat, u_strat, r_strat);
        num_near = nearXY(X(i,t), Y(i,t), Reachable(:,1), Reachable(:,2));
        Individ.U(i,t) = UR(num_near,1);
        Individ.R(i,t) = UR(num_near,2);
        Individ.X(i,t) = Reachable(num_near,1);
        Individ.Y(i,t) = Reachable(num_near,2);
        Individ.Angle(i,t) = Psi(num_near);
        Individ.Zone(i,t) = Map.Domain(round(Individ.X(i,t)), round(Individ.Y(i,t)));

        u_strat = Individ.U(i,t);
        r_strat = Individ.R(i,t);
        x_strat = Individ.X(i,t);
        y_strat = Individ.Y(i,t);
        a_strat = Individ.Angle(i,t);
    end
end
end

function num = nearXY(x, y, X_base, Y_base)
d2_min = inf;
for i = 1: length(X_base)
    d2 = (X_base(i) - x)^2 + (Y_base(i) - y)^2;
    if d2 < d2_min
        num = i;
        d2_min = d2;
    end
end
end