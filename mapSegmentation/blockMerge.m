function [Index_block, Table_block] = blockMerge(Index_block, Table_block, n_block1, n_block2)
if n_block1 > n_block2
    box = n_block1;
    n_block1 = n_block2;
    n_block2 =box;
end

l_block1 = length(find(Index_block(n_block1, :) ~= 0));
l_block2 = length(find(Index_block(n_block2, :) ~= 0));
n = 1;
for i = 1: l_block1
    for j = 1: l_block2
        if Index_block(n_block1, i) == Index_block(n_block2, j)
            n_link = n;
            No_block1(n) = i;
            No_block2(n) = j;
            n = n + 1;
        end
    end
end

if max(No_block1) < l_block1 
    n_circshift = l_block1 - max(No_block1);
    Box = Index_block(n_block1, 1: l_block1);
    Box = circshift(Box,[0, n_circshift]);
    Index_block(n_block1, 1: l_block1) = Box; 
elseif min(No_block1) == 1 && max(No_block1) == l_block1 
    for i = 1: l_block1
        if length(find(No_block1 == i)) == 0
            n_circshift = i - 1;
            Box = Index_block(n_block1, 1: l_block1);
            Box = circshift(Box,[0, (-n_circshift)]);
            Index_block(n_block1, 1: l_block1) = Box; 
            break;
        end
    end
end
if min(No_block2) > 1
    n_circshift = min(No_block2) - 1;
    Box = Index_block(n_block2, 1: l_block2);
    Box = circshift(Box,[0, (-n_circshift)]);
    Index_block(n_block2, 1: l_block2) = Box;
elseif min(No_block2) == 1 && max(No_block2) == l_block2
    for i = 1: l_block2
        if length(find(No_block2 == i)) == 0
            n_circshift = n_link - i + 1;
            Box = Index_block(n_block2, 1: l_block2);
            Box = circshift(Box,[0, n_circshift]);
            Index_block(n_block2, 1: l_block2) = Box; 
            break;
        end
    end
end

if Index_block(n_block1, l_block1 - n_link + 1: l_block1) == Index_block(n_block2, 1: n_link) 
    Box = Index_block(n_block2, 1: l_block2);
    Box = fliplr(Box);
    Box = circshift(Box,[0, n_link - l_block2]);
    Index_block(n_block2, 1: l_block2) = Box; 
end

Box = Index_block(n_block1, 1: (l_block1 - n_link + 1));
Index_block(n_block1, :) = zeros(1, size(Index_block, 2));
Index_block(n_block1, 1: (l_block1 - n_link + 1)) = Box;
Box = Index_block(n_block2, 1: l_block2);
Box = circshift(Box, [0, -1]);
Index_block(n_block2, :) = zeros(1, size(Index_block, 2));
Index_block(n_block2, 1 :l_block2) = Box;
for i = 1: (l_block2 - n_link + 1)
    Index_block(n_block1, l_block1 - n_link + 1 + i) = Index_block(n_block2, n_link + i - 1);
end
Index_block(n_block2, :) = [];

Table_block(n_block1, n_block2) = 0;
Table_block(n_block2, n_block1) = 0;
Table_block(n_block1, :) = Table_block(n_block1, :) | Table_block(n_block2, :);
Table_block(:, n_block1) = Table_block(n_block1, :).';
Table_block(n_block2, :) = [];
Table_block(:, n_block2) = [];
end