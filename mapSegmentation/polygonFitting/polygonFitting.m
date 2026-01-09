function [Zone_point, m_main] = polygonFitting(side_limit, Border)

for m = 1: length(Border)
    Long_Border(m) =  length(Border{m});
end
[~, m_main] = max(Long_Border);

Point_dmax = zeros(m, 2);
D_max = zeros(m, 1);
for m = 1: length(Border)
    box = 0;
    for i = 1: length(Border{m})
        for j = i: length(Border{m})
            d = norm(Border{m}(i, :) - Border{m}(j, :));
            if d > box
                Point_dmax(m, 1) = i;
                Point_dmax(m, 2) = j;
                D_max(m) = d;
                box = d;
            end
        end
    end
end

for m = 1: length(Border)
    if D_max(m) == 0
        Zone_point{m} = Border{m};
        Point_level = [1, 2];
    elseif D_max(m) < side_limit
        [Zone_point{m}, Point_level] = fourSidesFitting(Border{m}, Point_dmax(m, :));
    else
        [Zone_point{m}, Point_level] = multiSidesFitting(side_limit, Border{m}, Point_dmax(m, :));
    end
end
end