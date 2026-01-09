function [Limit, Border, Zone] = imgExtract(img, LorW)

[y_limit, x_limit, z_limit] = size(img);
Limit(1, 1) = x_limit;
Limit(1, 2) = y_limit;

cform = makecform('srgb2lab');  
img_lab = applycform(img, cform);  
ab = double(img_lab(:, :, 2: 3)); 
nrows = size(ab, 1);
ncols = size(ab, 2);
ab = reshape(ab, nrows * ncols, 2); 

n_zone = 2; 
[cluster_idx, cluster_center] = kmeans(ab, n_zone, 'distance','sqEuclidean', 'Replicates', n_zone); 
Zone = reshape(cluster_idx, nrows, ncols);
Zone = treatZone(Zone, LorW, Limit);
[Border, Label, n_Border, Relation] = bwboundaries(Zone);

m_Border = size(Border, 1);
Zone = Zone.';
for i = 1: size(Zone, 1)
    Zone(i, :) = fliplr(Zone(i, :));
end
for m = 1: m_Border
    for i = 1: size(Border{m}, 1)
        Border{m}(i, 1) = y_limit + (-1) .* Border{m}(i, 1);
    end
end

n_Border = size(Border, 1);
for m = 1: n_Border
    for i = 1: size(Border{m}, 1)
        box = Border{m}(i, 1);
        Border{m}(i, 1) = Border{m}(i, 2);
        Border{m}(i, 2) = box;
    end
end


end

