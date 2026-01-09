function Point_Border = zoneFitting(Zone, R_Cov)
addpath(genpath('.\polygonFitting'));
Zone = 1 - Zone;
[Border, Label, n_Border, Relation] = bwboundaries(Zone);

[Zone_point, m_main] = polygonFitting(R_Cov, Border);

Point_Border = [];
for i = 1: length(Zone_point)
    Point_Border = [Point_Border; [Zone_point{i}]];
end
end

