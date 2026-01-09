function [Group, Group_dim] = groupDis(D, d_group)
if isa(D,'cell')
    n_cell = length(D);
    n_dim = length(D{1});
    Group = {};
    Taboo = [];
    for i = 1: n_dim
        if isempty(find(Taboo == i, 1))
            Box = [1: n_dim];
            for n = 1: n_cell 
                D_i = D{n}(i,:);
                Index = find(D_i <= d_group); 
                Box = intersect(Box, Index);
            end
            Group{length(Group)+1} = Box;
            Taboo = union(Taboo, Box);
        end
    end

    for n = 1: n_cell
        Group_dim{n} = {}; 
        Taboo = []; 
        for i = 1: n_dim
            if isempty(find(Taboo == i, 1)) 
                D_i = D{n}(i,:);
                Index = find(D_i <= d_group);
                Group_dim{n}{length(Group_dim{n})+1} = Index;
                Taboo = union(Taboo, Index);
            end
        end
    end
else 
    n_dim = length(D);
    Group = {};
    Taboo = [];
    for i = 1: n_dim
        if isempty(find(Taboo == i, 1)) 
            D_i = D(i,:); 
            Index = find(D_i <= d_group); 
            Group{length(Group)+1} = Index;
            Taboo = union(Taboo, Index); 
        end
    end
    Group_dim = Group;
end
end