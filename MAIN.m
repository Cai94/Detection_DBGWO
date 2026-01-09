clc
clear
close all

addpath(genpath('.\tool'));
addpath(genpath('.\missionPlan'));

load UUV.mat
load Map.mat
load Params.mat

Record = DBGWO(UUV, Map, Params);