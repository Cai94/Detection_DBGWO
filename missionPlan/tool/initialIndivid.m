function Individ = initialIndivid(UUV, Map)

nUUV = UUV.n;
nT = Map.T/UUV.T;

for i = 1: nUUV
    for t = 1: nT
        u = UUV.U_initial(i);
        r = UUV.R_initial(i); 
        x = UUV.Point_initial(i,1); 
        y = UUV.Point_initial(i,2); 
        a = UUV.Angle_initial(i);
        U_move(1,t) = u;
        R_move(1,t) = r;
        X_move(1,t) = x;
        Y_move(1,t) = y;
        A_move(1,t) = a;
        Zone_move(1,t) = Map.Domain(round(x), round(y));
    end

    Individ.U(i,:) = U_move; 
    Individ.R(i,:) = R_move; 
    Individ.X(i,:) = X_move; 
    Individ.Y(i,:) = Y_move; 
    Individ.Angle(i,:) = A_move; 
    Individ.Zone(i,:) = Zone_move; 
end
end


