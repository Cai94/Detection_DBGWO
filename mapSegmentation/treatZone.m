function Zone = treatZone(Zone, LorW, Limit)
if LorW(1) == 0 || LorW(2) == 0 || LorW(1) > Limit(1) || LorW(2) > Limit(2)
    disp('Error');
    return;
elseif LorW(3) == 0
    if Zone(LorW(1), LorW(1)) == 1
        Zone = Zone - 1;
    elseif Zone(LorW(1), LorW(1)) == 2
        Zone = (-1) .* (Zone - 2);
    end
elseif LorW(3) == 1
    if Zone(LorW(1), LorW(1)) == 1
        Zone = (-1) .* (Zone - 2);
    elseif Zone(LorW(1), LorW(1)) == 2
        Zone = Zone - 1;
    end
end
end