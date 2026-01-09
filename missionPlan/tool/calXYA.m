function [X,Y,A] = calXY(UUV, Individ)
nUUV = size(Individ.U, 1);
nT = size(Individ.U, 2);

for i = 1: nUUV
    x_strat = UUV.Point_initial(i,1); 
    y_strat = UUV.Point_initial(i,2);
    a_strat = UUV.Angle_initial(i);
    for t = 1: nT
        u = Individ.U(i,t);
        r = Individ.R(i,t);
        [dx, dy, da] = UUVModel(a_strat, u, r);
        x_strat = x_strat + dx;
        y_strat = y_strat + dy;
        a_strat = a_strat + da;
        X(i,t) = x_strat;
        Y(i,t) = y_strat;
        A(i,t) = a_strat;
    end
end
end