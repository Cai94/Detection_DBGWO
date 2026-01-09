function [Path_2Key, D_2Key] = calPatn2Key(D_Hex, Index_Key)
num_key = length(Index_Key);
num_point = length(D_Hex);

Path_2Key = {};
D_2Key = [];

for i = 1: num_point
    D = inf * ones(1, num_key);
    for n = 1: num_key
        if i == Index_Key(n)
            Path_2Key{i,n} = [Index_Key(n)];
            D_2Key(i,n) = 0;
        else
            [D_2Key(i,n), Path_2Key{i,n}] = calDijkstra(D_Hex,i,Index_Key(n));
        end
    end
end
Box_Path = Path_2Key;
Path_2Key = {};
Box_D = D_2Key;
D_2Key = [];
for i = 1: num_point
    [D_2Key(i), index] = min(Box_D(i, :));
    Path_2Key{i} = Box_Path{i, index};
end
end