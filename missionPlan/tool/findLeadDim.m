function LeadDim = findLeadDim(Pop, n_best)
nPop = length(Pop);
nDim = size(Pop{1}.U, 1);
nT = size(Pop{1}.U, 2);

for n = 1: nDim
    Reward = [];
    for i = 1: nPop
        Reward(i) = Pop{i}.UUVReward(n);
    end
    [~, Num] = sort(Reward, 'descend');
    Num = Num(1:n_best);
    for i = 1: n_best
        num = Num(i);
        LeadDim{n}{i,1} = Pop{num}.U(n,:);
        LeadDim{n}{i,2} = Pop{num}.R(n,:);
        LeadDim{n}{i,3} = Pop{num}.UUVReward(n);
    end
end
end