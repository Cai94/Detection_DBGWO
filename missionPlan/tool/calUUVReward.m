function Individ = calUUVReward(Individ, UUV, Map)
nT = size(Individ.U, 2);
pMap = Map.P;

Num_zone = reshape(Individ.Zone,1,numel(Individ.Zone));
List_zone = unique(Num_zone);
N_list = hist(Num_zone, List_zone);

for n = 1: UUV.n
    reward = 0;
    for k = 1: nT
        num_zone = Individ.Zone(n,k);
        num_list = find(List_zone==num_zone);
        reward = reward + (pMap(num_zone)-pMap(num_zone)*(1-UUV.P)^N_list(num_list))/N_list(num_list);
    end
    Individ.UUVReward(n,1) = reward;
end
end

