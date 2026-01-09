function [Point_Hex, Map_Hex] = hexCov(Zone, R_Cov)
if length(R_Cov) > 1
    R_Cov = min(R_Cov);
end
Point_Hex = [];

flag = 0;
Point_main = {};
n_max = 0;
for dx = 1: 3^0.5*R_Cov
    for dy = 1: R_Cov / 2
        Point_box = {}; 
        n_point = 0; 
        nx = 1;
        ny = 1;
        for y = dy: R_Cov / 2: size(Zone, 2) + R_Cov / 2
            ry = round(y);
            if flag == 0
                for x = dx: 3^0.5*R_Cov: size(Zone, 1) + 3^0.5*R_Cov
                    rx = round(x);
                    if rx > 0 && ry > 0 && rx <= size(Zone, 1) && ry <= size(Zone, 2)
                        if Zone(rx, ry) == 0 
                            Point_box{nx, ny} = [rx, ry];
                            nx = nx + 1;
                        end
                    end
                end
                nx = 1;
                flag = 1;
            elseif flag == 1
                for x = dx + 3^0.5*R_Cov/2: 3^0.5*R_Cov: size(Zone, 1) + 3^0.5*R_Cov
                    rx = round(x);
                    if rx > 0 && ry > 0 && rx <= size(Zone, 1) && ry <= size(Zone, 2) 
                        if Zone(rx, ry) == 0 
                            Point_box{nx, ny} = [rx, ry];
                            nx = nx + 1;
                        end
                    end
                end
                nx = 1;
                flag = 0;
            end
            ny = ny + 1;
        end
        for i = 1: size(Point_box, 1)
            for j = 1: size(Point_box, 2)
                if ~isempty(Point_box{i,j})
                    n_point = n_point + 1;
                end
            end
        end
        if n_point >= n_max 
            Point_main = Point_box;
            n_max = n_point;
        end
    end
end

n_hex = 0;
for i = 1: size(Point_main, 1) * size(Point_main, 2)
    if ~isempty(Point_main{i})
        Point_Hex = [Point_Hex; [Point_main{i}]];
    end
end
Map_Hex = [];
end