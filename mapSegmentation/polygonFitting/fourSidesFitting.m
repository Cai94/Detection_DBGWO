function [Point, Level] = fourSidesFitting(Border, Point_dmax)
Point(1, :) = Border(Point_dmax(1), :);
Point(3, :) = Border(Point_dmax(2), :);
Level = zeros(1, 4);
Level(1) = Point_dmax(1);
Level(3) = Point_dmax(2);
d_max = 0;
for i = Point_dmax(1): Point_dmax(2)
    d = abs(det([Point(3, :) - Point(1, :); Border(i, :) - Point(1, :)]))/norm(Point(3, :) - Point(1, :));
    if d > d_max
        Point(2, :) = Border(i, :);
        d_max = d;
        Level(2) = i;
    end
end % µã2
d_max = 0;
for i = 1: Point_dmax(1)
    d = abs(det([Point(3, :) - Point(1, :); Border(i, :) - Point(1, :)]))/norm(Point(3, :) - Point(1, :));
    if d > d_max
        Point(4, :) = Border(i, :);
        d_max = d;
        Level(4) = i;
    end
end
for i = Point_dmax(2): length(Border)
    d = abs(det([Point(3, :) - Point(1, :); Border(i, :) - Point(1, :)]))/norm(Point(3, :) - Point(1, :));
    if d > d_max
        Point(4, :) = Border(i, :);
        d_max = d;
        Level(4) = i;
    end
end
end