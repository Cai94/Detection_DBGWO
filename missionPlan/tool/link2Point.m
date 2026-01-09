
function [Point, Index] = link2Point(Point_old, Point_domain)
for i = 1: size(Point_old, 1)
    D2 = [];
    for j = 1: size(Point_domain, 1)
        D2(j) = (Point_old(i,1) - Point_domain(j,1))^2 + (Point_old(i,2) - Point_domain(j,2))^2;
    end
    [~,index] = min(D2);
    Point(i, :) = Point_domain(index, :);
    Index(i) = index;
end
end