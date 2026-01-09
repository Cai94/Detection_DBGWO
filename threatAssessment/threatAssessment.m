function P_object = threatAssessment(Table, Index_Key)

for i = 1: length(Table)
    Table(i,i) = 1;
end

[Path_2Key, D_2Key] = calPatn2Key(Table, Index_Key);
for i = 1: length(D_2Key)
    if D_2Key(i) == 0
        D_2Key(i) = eps;
    end
end
DT_2Key = 1./D_2Key;
DT_2Key = DT_2Key.^0.02;

Trans = zeros(size(Table));
for i = 1: size(Table, 1)
    for j = 1: size(Table, 2)
        if Table(i,j) == 1
            Trans(i,j) = DT_2Key(j);
        end
    end
    if max(Trans(i,:)) == 0
        Trans(i,:) = zeros(1, size(Trans, 2));
    else
        Trans(i,:) = Trans(i,:)/sum(Trans(i,:));
    end
end

PP = ones(1,size(Trans,1));
PP = PP./sum(PP);
PP = calMarkov(Trans, PP);

P_object = PP ./ sum(PP);
end