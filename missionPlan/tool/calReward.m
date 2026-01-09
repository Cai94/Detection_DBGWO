function Individ = calReward(Individ, UUV, Map)

nT = size(Individ.U, 2);
pMap = Map.P;

Num_zone = reshape(Individ.Zone,1,numel(Individ.Zone));
List_zone = unique(Num_zone);
N_list = hist(Num_zone, List_zone);

for i = 1: length(List_zone)
    num = List_zone(i);
    n = N_list(i);
    pMap(num) = pMap(num)*(1-UUV.P)^n;
end

Individ.PMap = pMap;
Individ.Reward = sum(Map.P) - sum(pMap);
end

