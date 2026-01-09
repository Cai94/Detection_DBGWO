function [Point, level] = insertPoint(Border, level_1, level_2)
if level_1 < level_2
    d_max = 0;
    for i = level_1: level_2
        d = abs(det([Border(level_2, :) - Border(level_1, :); Border(i, :) - Border(level_1, :)]))/norm(Border(level_2, :) - Border(level_1, :));
        if d > d_max
            Point_box = Border(i, :);
            i_max = i;
            d_max = d;
        end
    end
    if d_max <= 10^(-2)
        level = round((level_1+level_2)/2);
        Point = Border(level,:);
    else
        Point = Point_box;
        level = i_max;
    end
elseif level_1 > level_2
    d_max = 0;
    for i = level_1: size(Border, 1)
        d = abs(det([Border(level_1, :) - Border(level_2, :); Border(i, :) - Border(level_2, :)]))/norm(Border(level_1, :) - Border(level_2, :));
        if d > d_max
            Point_box = Border(i, :);
            i_max = i;
            d_max = d;
        end
    end
    for i = 1: level_2
        d = abs(det([Border(level_1, :) - Border(level_2, :); Border(i, :) - Border(level_2, :)]))/norm(Border(level_1, :) - Border(level_2, :));
        if d > d_max
            Point_box = Border(i, :);
            i_max = i;
            d_max = d;
        end
    end
    if d_max <= 10^(-2)
        level = round((size(Border, 1)-level_1+level_2)/2 + level_1);
        if level > size(Border, 1)
            level = level - size(Border, 1);
        end
        Point = Border(level,:);
    else
        Point = Point_box;
        level = i_max;
    end
end
end