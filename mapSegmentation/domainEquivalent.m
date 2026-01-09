function [Point_Hex, Relation_Hex, D_Hex, Map_Hex] = domainEquivalent(Zone, R_Cov, Border, dx, dy)
if length(R_Cov) > 1
    R_Cov = min(R_Cov);
end
Point_Hex = [];


flag = 0;
nx = 1;
ny = 1;
Point_main = {};
for y = dy: 3^0.5*R_Cov / 2: size(Zone, 2) + 3^0.5*R_Cov / 2
    ry = round(y);
    if flag == 0
        for x = dx: 3*R_Cov: size(Zone, 1) + 3*R_Cov
            rx = round(x);
            if rx > 0 && ry > 0 && rx <= size(Zone, 1) && ry <= size(Zone, 2)
                if Zone(rx, ry) == 0 
                    Point_main{nx, ny} = [rx, ry];
                    nx = nx + 1;
                end
            end
        end
        nx = 1;
        flag = 1;
    elseif flag == 1
        for x = dx + 1.5*R_Cov: 3*R_Cov: size(Zone, 1) + 3*R_Cov
            rx = round(x);
            if rx > 0 && ry > 0 && rx <= size(Zone, 1) && ry <= size(Zone, 2)
                if Zone(rx, ry) == 0 
                    Point_main{nx, ny} = [rx, ry];
                    nx = nx + 1;
                end
            end
        end
        nx = 1;
        flag = 0;
    end
    ny = ny + 1;
end
n_hex = 0;
for i = 1: size(Point_main, 1) * size(Point_main, 2)
    if ~isempty(Point_main{i})
        Point_Hex = [Point_Hex; [Point_main{i}]];
    end
end

n_hex = size(Point_Hex, 1);
for x = 1: size(Zone, 1)
    for y = 1: size(Zone, 2)
        if Zone(x, y) == 0
            D = zeros(1, n_hex);
            for i = 1: n_hex
                D(i) = ((x - Point_Hex(i,1))^2 + (y - Point_Hex(i,2))^2)^0.5;
            end
            [~, index] = min(D);
            Map_Hex(x, y) = index;
        end
    end
end

end