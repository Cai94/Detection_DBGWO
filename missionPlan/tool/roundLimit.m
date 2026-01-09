function Point = roundLimit(Point, limit)

for i = 1: size(Point, 1) 
    x = Point(i,1);
    y = Point(i,2);
    x = round(x);
    y = round(y);
    x = max(1, x);
    y = max(1, y);
    x = min(x, limit(1));
    y = min(y, limit(2));
    Point(i,1) = x;
    Point(i,2) = y;
end
