function Index = site2Zone(Point, Domain)
flag = 0;
if size(Point,1) < size(Point,2) && size(Point,1) == 2 
    flag = 1;
end

if flag == 0 
    Point = roundLimit(Point, [size(Domain,1), size(Domain,2)]); 
    for i = 1: size(Point, 1)
        Index(i,1) = Domain(Point(i,1),Point(i,2));
    end
else
    Point = [roundLimit(Point', [size(Domain,1), size(Domain,2)])];
    for i = 1: size(Point, 1)
        Index(i,1) = Domain(Point(i,1),Point(i,2));
    end
    Index = Index';
end
end




