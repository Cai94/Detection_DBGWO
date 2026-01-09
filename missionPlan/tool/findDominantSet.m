function DominantSet = findDominantSet(Pop,Zr,n_max)
nPop = length(Pop);
nDim = size(Pop{1}.U, 1);
nT = size(Pop{1}.U, 2);

Reward = [];
for i = 1: nPop
    for n = 1: nDim
        Reward(i,n) = Pop{i}.UUVReward(n);
    end
end

flag_Domed = zeros(nPop,1);
for i = 1: nPop
    for j = i: nPop
        Box = Reward(i,:) - Reward(j,:);
        if isempty(find(Box<0, 1)) && ~isempty(find(Box>0, 1))
            flag_Domed(j) = 1;
        elseif isempty(find(Box>0, 1)) && ~isempty(find(Box<0, 1))
            flag_Domed(i) = 1;
        end
    end
end

Index = find(flag_Domed==0);
for i = 1: length(Index)
    Dom{i,1} = Pop{Index(i)};
end
if isempty(Dom)
    disp('Error: Dominant set is empty.');
end
Reward = Reward(Index,:);

if length(Dom) <= n_max
    DominantSet = Dom;
else 
    for i = 1: length(Dom)
        W_reward(i,:) = Reward(i,:)/sum(Reward(i,:));
    end
    Index = [];
    for i = 1: size(Zr, 1)
        d2_min = inf;
        n_near = 0; 
        for j = 1: length(Dom)
            d2 = sum((W_reward(j,:) -  Zr(i,:)).^2);
            if d2 < d2_min
                if isempty(find(Index == j)) 
                    d2_min = d2;
                    n_near = j;
                end
            end
        end
        Index(i,1) = n_near;
    end
    DominantSet = Dom(Index);
end

end