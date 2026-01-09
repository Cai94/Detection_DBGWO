clc
clear
close all

addpath(genpath('.\tool'));
addpath(genpath('.\mapSegmentation'));
addpath(genpath('.\threatAssessment'));

UUV.R = 60;
UUV.u_max_FWD = 40;

Map.dl_min = UUV.u_max_FWD/5;
Map.T = 10;

Point_key = [480 400; 180 190; 130 430];

img = imread('./part.jpg');
[Limit, Border, Zone] = imgExtract(img, [1, 1, 0]);

Point_Border = zoneFitting(Zone, UUV.R);
[Point_Hex, ~] = hexCov(Zone, UUV.R);
[Map_domain, Point_domain, Point_zone, Index_domain, Index_tri, Area_domain, Cover_domain, Table_domain, Table_point, Index_side, List_domainCovTri, List_tri2domain] = domainConstruction([Point_Border; Point_Hex], Zone, UUV.R, Map.dl_min);

for i = 1:size(Point_key,1)
    Index_Key(i) = Map_domain(Point_key(i,1),Point_key(i,2));
end
P_object = threatAssessment(Table_domain, Index_Key);