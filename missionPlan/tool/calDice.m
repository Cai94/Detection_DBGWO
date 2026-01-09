function Dice = calDice(Pop)
nPop = length(Pop); 
nUUV = size(Pop{1}.U, 1);
nT = size(Pop{1}.U, 2);

for n = 1: nUUV 
    for i = 1: nPop 
        for j = i: nPop 
            Zone1 = Pop{i}.Zone(n,:);
            Zone2 = Pop{j}.Zone(n,:);
            Zone_intersect = intersect(Zone1,Zone2);
            Count1 = hist(Zone1, Zone_intersect);
            Count2 = hist(Zone2, Zone_intersect);
            Count = min(Count1, Count2);
            n_intersection = sum(Count);
            Dice{n,1}(i,j) = 1-n_intersection/nT;
            Dice{n,1}(j,i) = 1-n_intersection/nT;
        end
    end
end
end