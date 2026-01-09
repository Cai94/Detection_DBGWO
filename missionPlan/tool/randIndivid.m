function Individ = randIndivid(UUV, Map)
nUUV = UUV.n;
nT = Map.T/UUV.T;

for i = 1: nUUV 
    flag = 0; 
    while flag == 0
        flag = 1; 
        u = UUV.U_initial(i); 
        r = UUV.R_initial(i); 
        x = UUV.Point_initial(i,1); 
        y = UUV.Point_initial(i,2); 
        a = UUV.Angle_initial(i); 
        U_move = []; 
        R_move = []; 
        X_move = []; 
        Y_move = []; 
        A_move = []; 
        Zone_move = []; 
        for t = 1: nT 
            [Reachable, UR, Psi] = reachable(UUV, Map, x, y, a, u, r); 
            if isempty(Psi) 
                flag = 0;
                break
            end
            num_select = randi(length(Psi)); 
            x = Reachable(num_select, 1);
            y = Reachable(num_select, 2);
            a = Psi(num_select);
            u = UR(num_select, 1);
            r = UR(num_select, 2);
            U_move(1,t) = u; 
            R_move(1,t) = r; 
            X_move(1,t) = x; 
            Y_move(1,t) = y; 
            A_move(1,t) = a; 
            Zone_move(1,t) = Map.Domain(round(x), round(y)); 
        end
    end
    Individ.U(i,:) = U_move; 
    Individ.R(i,:) = R_move; 
    Individ.X(i,:) = X_move; 
    Individ.Y(i,:) = Y_move;
    Individ.Angle(i,:) = A_move; 
    Individ.Zone(i,:) = Zone_move;
end
end


