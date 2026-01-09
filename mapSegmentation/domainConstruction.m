function [Map_domain, Point_tri, Point_zone, Index, Id_in, Area, Cov, Table_domain, Table_point, Side, List, List_tri2domain] = domainConstruction(Point_Zone, Zone, side_limit, dl_min)

for i = 1: size(Point_Zone,1)
    for j = 1: size(Point_Zone,1)
        dd = (Point_Zone(i,1)-Point_Zone(j,1))^2+(Point_Zone(i,2)-Point_Zone(j,2))^2;
        dd = dd^0.5; 
        if dd <= side_limit
            DD(i,j) = dd; 
        else
            DD(i,j) = inf; 
        end
    end
end
DelNum = [];
for i = 1: size(Point_Zone,1)
    for j = i: size(Point_Zone,1)
        if i ~= j && DD(i,j) ~= inf && DD(i,j) < dl_min
            sumi = sum(DD(i,find(DD(i,:)~=inf)));
            sumj = sum(DD(i,find(DD(i,:)~=inf)));
            if sumi < sumj
                DelNum = [DelNum; i];
            else
                DelNum = [DelNum; j];
            end
        end
    end
end
Point_indl = Point_Zone;
Point_indl(DelNum, :) = [];

Tri = delaunayTriangulation(Point_indl); 
Point_tri = Tri.Points;
List_tri = Tri.ConnectivityList;
Point_central = incenter(Tri);

Point_central_norm = round(Point_central);
List_save_1 = [];
for i = 1: size(Point_central_norm, 1)
    if Zone(Point_central_norm(i,1), Point_central_norm(i,2)) == 0
        d1 = Zone(round((Point_tri(List_tri(i,1), 1)+Point_tri(List_tri(i,2), 1))/2), round((Point_tri(List_tri(i,1), 2)+Point_tri(List_tri(i,2), 2))/2));
        d2 = Zone(round((Point_tri(List_tri(i,1), 1)+Point_tri(List_tri(i,3), 1))/2), round((Point_tri(List_tri(i,1), 2)+Point_tri(List_tri(i,3), 2))/2));
        d3 = Zone(round((Point_tri(List_tri(i,3), 1)+Point_tri(List_tri(i,2), 1))/2), round((Point_tri(List_tri(i,3), 2)+Point_tri(List_tri(i,2), 2))/2));
        if d1+d2+d3 < 2
            List_save_1 = [List_save_1, i];
        end
    end
end
Tri_1 = Tri(List_save_1, :);
Tri_1 = triangulation(Tri_1, Point_tri);

Id_1 = Tri_1.ConnectivityList;
List_save_2 = [];
for i = 1: size(Id_1, 1)
    flag = 0;
    for j = 1: size(Id_1, 1)
        if length(intersect(Id_1(i,:), Id_1(j,:))) == 2 
            flag = 1;
            break
        end
    end
    if flag == 1
        List_save_2 = [List_save_2, i];
    end
end
Tri_in = Tri_1(List_save_2, :);
Tri_in = triangulation(Tri_in, Point_tri);
Point_tri = Tri_in.Points;
Point_central = incenter(Tri_in); 
Point_central_norm = round(Point_central); 

Id_in = Tri_in.ConnectivityList;
Table_domain = zeros(size(Id_in, 1));
for i_block = 1: size(Id_in, 1)
    for j_block = 1: size(Id_in, 1)
        flag_link = 0;
        for i_point = 1: length(Id_in(i_block, :))
            if i_block ~= j_block
                flag_link = flag_link + length(find(Id_in(j_block, :) == Id_in(i_block, i_point)));
            end
        end
        if flag_link == 2
            Table_domain(i_block, j_block) = 1;
            Table_domain(j_block, i_block) = 1;
        end
    end
end
Index = Id_in;
List = {}; 
for i = 1: size(Id_in, 1)
    List{i,1} = [i];
end

flag_end = 0;
while flag_end == 0 
    flag_end = 1;
    l_Index = size(Index, 1);
    i = 1;
    while i <= l_Index
        j = 1;
        while j <= l_Index
            if Table_domain(i, j) == 1 
                Box_i = find(Index(i, :) > 0);
                Box_j = find(Index(j, :) > 0); 
                Point_i = [Point_tri(Index(i, Box_i), 1), Point_tri(Index(i, Box_i), 2)];
                Point_j = [Point_tri(Index(j, Box_j), 1), Point_tri(Index(j, Box_j), 2)];
                flag_go = 1;
                for n_Point_1 = 1: size(Point_i, 1)
                    for n_Point_2 = 1: size(Point_j, 1)
                        dd = (Point_i(n_Point_1,1)-Point_j(n_Point_2,1))^2 + (Point_i(n_Point_1,2)-Point_j(n_Point_2,2))^2;
                        if dd > side_limit^2 
                            flag_go = 0;
                        end
                    end
                end
                if flag_go == 1
                    [Index, Table_domain] = blockMerge(Index, Table_domain, i, j);
                    flag_end = 0;
                    l_Index = size(Index, 1);
                    if i > l_Index
                        i = l_Index;
                    end
                    if j > l_Index
                        j = l_Index;
                    end

                    List{min(i, j)} = [[List{min(i, j)}], [List{max(i, j)}]];
                    List(max(i, j), :) = [];
                end
            end
            j = j + 1;
        end
        i = i + 1;
    end
end

List_tri2domain = zeros(size(Id_in, 1), 1);
for i = 1: size(List, 1)
    for j = 1: length(List{i})
        List_tri2domain(List{i}(j)) = i;
    end
end

n_block = size(Table_domain, 1);
Side = cell(n_block);
for n_block1 = 1: n_block
    for n_block2 = 1: n_block
        if Table_domain(n_block1, n_block2) == 0
            Side{n_block1, n_block2} = 0;
            Side{n_block2, n_block1} = 0;
        else
            l_block1 = length(find(Index(n_block1, :) ~= 0));
            l_block2 = length(find(Index(n_block2, :) ~= 0));
            n = 1;
            for i = 1: l_block1
                for j = 1: l_block2
                    if Index(n_block1, i) == Index(n_block2, j)
                        n_link = n; 
                        No_block1(n) = i;
                        n = n + 1;
                    end
                end
            end

            if max(No_block1) < l_block1 
                Side{n_block1, n_block2} = Index(n_block1, min(No_block1): max(No_block1));
                Side{n_block2, n_block1} = Side{n_block1, n_block2};
            elseif max(No_block1) == l_block1
                if min(No_block1) == 1
                    for i = 1: l_block1
                        if length(find(No_block1 == i)) == 0
                            Box = Index(n_block1, 1: i - 1);
                            break;
                        end
                    end
                    Side{n_block1, n_block2} = Index(n_block1, l_block1 - (n_link - length(Box)) + 1: l_block1);
                    Side{n_block1, n_block2} = [Side{n_block1, n_block2}, Box];
                    Side{n_block2, n_block1} = Side{n_block1, n_block2};
                else
                    Side{n_block1, n_block2} = Index(n_block1, min(No_block1): max(No_block1));
                    Side{n_block2, n_block1} = Side{n_block1, n_block2};
                end
            end
        end
    end
end

Area = zeros(size(Index, 1), 1);
for i = 1: size(Index, 1)
    Box = Index(i, find(Index(i, :) > 0));
    Point_box = (Point_tri(Box, :))';
    Area(i) = polyarea(Point_box(1, :),Point_box(2, :));
end

Cov = cell(size(Point_tri, 1), 2);
for i = 1: size(Index, 1) 
    Box = Index(i, find(Index(i, :) > 0));
    for j = 1: length(Box)
        Cov{Box(j),1} = unique([[Cov{Box(j),1}], Box(find(Box~=Box(j)))]);
    end
end
for i = 1: size(Id_in, 1)
    Box = Id_in(i,:);
    for j = 1: 3
        Cov{Box(j),1} = unique([[Cov{Box(j),1}], Box(find(Box~=Box(j)))]);
    end
end
for i = 1: size(Id_in, 1)
    Box = Id_in(i,:);
    for j = 1: 3
        Cov{Box(j),2} = unique([[Cov{Box(j),2}], [List_tri2domain(i)]]);
    end
end

Table_point = zeros(size(Point_tri, 1));
for i = 1: size(Cov, 1)
    Index_link = [Cov{i, 1}]; 
    for j = 1: length(Index_link)
        num = Index_link(j);
        Table_point(i, num) = 1;
    end
end

Point_zone = cell(size(Index, 1), 1);
for n_tri = 1: size(Point_central, 1)
    n_domain = List_tri2domain(n_tri); 
    Point_zone{n_domain} = [[Point_zone{n_domain}]; Point_central(n_tri, :)];
end

Map_domain = zeros(size(Zone));
for x = 1: size(Zone,1)
    for y = 1: size(Zone,2)
        if Zone(x, y) == 0 
            DD = []; 
            for n_zone = 1: size(Point_zone, 1)
                d2_min = length(Zone)^2;
                for n_tir = 1: size(Point_zone{n_zone}, 1) 
                    x_tir = Point_zone{n_zone}(n_tir, 1);
                    y_tir = Point_zone{n_zone}(n_tir, 2);
                    d2 = (x - x_tir)^2 + (y - y_tir)^2;
                    if d2 < d2_min
                        d2_min = d2;
                    end
                end
                DD(n_zone,1) = d2_min;
            end
            [~, num_zone] = min(DD);
            Map_domain(x, y) = num_zone;
        end
    end
end
end