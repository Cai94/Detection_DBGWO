function [Point, Level] = multiSidesFitting(side_limit, Border, Point_dmax)
Point(1, :) = Border(Point_dmax(1), :);
Point(2, :) = Border(Point_dmax(2), :);
Level(1) = Point_dmax(1);
Level(2) = Point_dmax(2);

flag_end = 0;
while flag_end == 0
    flag_end = 1;
    Point_new = [Point; Point(end,:)];
    Level_new = [Level, Level(end)];
    i = 1;
    while i < length(Point_new)
        dl = ((Point_new(i,1)-Point_new(i+1,1))^2+(Point_new(i,2)-Point_new(i+1,2))^2)^0.5; % 计算相邻两点距离
        if dl > side_limit
            flag_end = 0;
            level_1 = Level_new(i);
            level_2 = Level_new(i+1);
            [Point_in, level_in] = insertPoint(Border, level_1, level_2);
            if i == 1 && i+1 == size(Point_new,1)
                Point_new = [Point_new(1, :);Point_in;Point_new(2, :)];
                Level_new = [Level_new(1),level_in,Level_new(2)];
            elseif i == 1 && i+1 ~= size(Point_new,1)
                Point_new = [Point_new(1, :);Point_in;Point_new(2:end, :)];
                Level_new = [Level_new(1),level_in,Level_new(2:end)];
            elseif i ~= 1 && i+1 == size(Point_new,1)
                Point_new = [Point_new(1:i, :);Point_in;Point_new(i+1, :)];
                Level_new = [Level_new(1:i),level_in,Level_new(i+1)];
            else
                Point_new = [Point_new(1:i, :);Point_in;Point_new(i+1:end, :)];
                Level_new = [Level_new(1:i),level_in,Level_new(i+1:end)];
            end
        end
        i = i + 1;
    end

    dl = ((Point_new(end,1)-Point_new(1,1))^2+(Point_new(end,2)-Point_new(1,2))^2)^0.5; % 计算相邻两点距离
    if dl > side_limit
        flag_end = 0;
        level_1 = Level_new(end);
        level_2 = Level_new(1);
        [Point_in, level_in] = insertPoint(Border, level_1, level_2);
        Point_new = [Point_new; Point_in];
        Level_new = [Level_new,level_in];
    end

    if flag_end == 0
        Point = Point_new;
        Level = Level_new;
    end
end

if size(Point, 1) < 4
    [Point, Level] = fourSidesFitting(Border, Point_dmax);
end

for i = 1: length(Point)
    n_end = length(Level) + 1 - i;
    level_end = Level(n_end);
    Point_end = Point(n_end, :);
    [level_max, index_max] = max(Level(1: n_end));
    Point_max = Point(index_max, :);
    Level(index_max) = level_end;
    Point(index_max, :) = Point_end;
    Level(n_end) = level_max;
    Point(n_end, :) = Point_max;
end

end