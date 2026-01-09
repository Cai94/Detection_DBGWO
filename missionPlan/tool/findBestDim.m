function BestDim = findBestDim(Pop)
nPop = length(Pop);
nDim = size(Pop{1}.U, 1);
nT = size(Pop{1}.U, 2);

for n = 1: nDim
    Reward = [];
    for i = 1: nPop
        Reward(i) = Pop{i}.UUVReward(n);
    end
    [~, num] = max(Reward);
    BestDim{n,1} = Pop{num}.U(n,:);
    BestDim{n,2} = Pop{num}.R(n,:);
    BestDim{n,3} = Pop{num}.UUVReward(n); 
    BestDim{n,4} = Pop{num}.Zone(n,:);
end
end