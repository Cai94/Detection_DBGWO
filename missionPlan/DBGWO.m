function Record = DBGWO(UUV, Map, Params)

L = orthogonal(UUV.n, 2);
Zr = uniformReferPoint(Params.n_pop, UUV.n);

addpath(genpath('.\tool'));

Record.Best = {};
Record.Reward = [];
Record.Time = [];

for i = 1: Params.n_pop
    Pop{i,1}.U = zeros(UUV.n, Params.n_T);
    Pop{i,1}.R = zeros(UUV.n, Params.n_T);
    Pop{i,1}.X = zeros(UUV.n, Params.n_T);
    Pop{i,1}.Y = zeros(UUV.n, Params.n_T);
    Pop{i,1}.Angle = zeros(UUV.n, Params.n_T);
    Pop{i,1}.Zone = zeros(UUV.n, Params.n_T);
    Pop{i,1}.Reward = zeros(UUV.n, 1);
    Pop{i,1}.PMap = [];
end
load Pop_0.mat

for i = 1: Params.n_pop
    Pop{i} = calUUVReward(Pop{i}, UUV, Map);
end
BestDim = findBestDim(Pop);
DominantSet = findDominantSet(Pop,Zr,Params.n_pop);

Pop_new = Pop;

Record.Best{1} = Pop{1};
Record.Reward(1) = Pop{1}.Reward;
Record.Time(1) = 0;

fprintf('Generation = %d\n', 1);
fprintf('Best Cost = %d\n', Record.Reward(1));

ts = 0;
for gn = 2: Params.gn_max
    dTime = 0;
    t_Start = clock;
    a = 2 - gn * ((2)/Params.gn_max);
    for i = 1: Params.n_pop
        % Alpha
        r1 = rand;
        r2 = rand;
        A1 = 2 * a * r1 - a;
        C1 = 2 * r2;
        D_Alpha_U = abs(C1 * Pop{1}.U - Pop{i}.U);
        D_Alpha_R = abs(C1 * Pop{1}.R - Pop{i}.R);
        X1_U = Pop{1}.U - A1 * D_Alpha_U;
        X1_R = Pop{1}.R - A1 * D_Alpha_R;

        % Beta
        for n = 1: UUV.n
            Beta_U(n,:) = [BestDim{n,1}];
            Beta_R(n,:) = [BestDim{n,2}];
        end
        r1 = rand;
        r2 = rand;
        A2 = 2 * a * r1 - a;
        C2= 2 * r2;
        D_Beta_U = abs(C2 * Beta_U - Pop{i}.U);
        D_Beta_R = abs(C2 * Beta_R - Pop{i}.R);
        X2_U = Beta_U - A2 * D_Beta_U;
        X2_R = Beta_R - A2 * D_Beta_R;

        % Delta
        n_rand = randi(length(DominantSet));
        Delta_U = [DominantSet{n_rand}.U];
        Delta_R = [DominantSet{n_rand}.R];
        r1 = rand;
        r2 = rand;
        A3 = 2 * a * r1 - a;
        C3 = 2 * r2;
        D_Delta_U = abs(C3 * Delta_U - Pop{i}.U); 
        D_Delta_R = abs(C3 * Delta_R - Pop{i}.R);
        X3_U = Delta_U - A3 * D_Delta_U;
        X3_R = Delta_R - A3 * D_Delta_R;

        k1 = (gn/Params.gn_max)*sin((gn*pi/(2*Params.gn_max)));
        k2 = 1-1/exp(ts^2/Params.gn_max);
        k3 = 1;

        w_sum = k1+k2+k3;
        k1 = k1/w_sum;
        k2 = k2/w_sum;
        k3 = k3/w_sum;

        X_U = k1*X1_U+k2*X2_U+k3*X3_U;
        X_R = k1*X1_R+k2*X2_R+k3*X3_R;

        Pop_X = Pop{i};
        Pop_X.U = X_U;
        Pop_X.R = X_R;
        Pop_X = corrAndCalNewIndivid(Pop_X, UUV, Map);
        X_U = Pop_X.U;
        X_R = Pop_X.R;
        X_X = Pop_X.X;
        X_Y = Pop_X.Y;
        X_Angle = Pop_X.Angle;
        X_Zone = Pop_X.Zone;

        for j = 1: size(L, 1)
            Pop_Box{j, 1} = Pop{i};
        end

        for j = 2: size(L, 1)
            for n = 1: UUV.n
                if L(j, n) == 2
                    Pop_Box{j}.U(n,:) = X_U(n,:);
                    Pop_Box{j}.R(n,:) = X_R(n,:);
                    Pop_Box{j}.Zone(n,:) = X_Zone(n,:);
                end
            end
            t_End = clock;
            dTime = dTime + etime(t_End,t_Start);
            Pop_Box{j} = calReward(Pop_Box{j}, UUV, Map);
            t_Start = clock;
        end

        K = zeros(2, UUV.n);
        for j = 1: length(Pop_Box)
            for n = 1: UUV.n
                if L(j, n) == 1
                    K(1 ,n) = K(1 ,n) + Pop_Box{j}.Reward;
                elseif L(j, n) == 2
                    K(2 ,n) = K(2 ,n) + Pop_Box{j}.Reward;
                end
            end
        end
        [~, Index] = max(K);
        if ~isempty(find(Index == 2, 1))
            for n = 1: UUV.n
                if Index(n) == 2
                    Pop_new{j}.U(n,:) = X_U(n,:);
                    Pop_new{j}.R(n,:) = X_R(n,:);
                    Pop_new{j}.X(n,:) = X_X(n,:);
                    Pop_new{j}.Y(n,:) = X_Y(n,:);
                    Pop_new{j}.Angle(n,:) = X_Angle(n,:);
                    Pop_new{j}.Zone(n,:) = X_Zone(n,:);
                end
            end
        else
            Pop_new{i} = Pop{i};
        end
    end
    t_End = clock; 
    dTime = dTime + etime(t_End,t_Start); 

    for i = 1: Params.n_pop 
        Pop_new{i} = calReward(Pop_new{i}, UUV, Map); 
        Pop_new{i} = calUUVReward(Pop_new{i}, UUV, Map); 
    end

    DominantSet = findDominantSet([DominantSet;Pop_new],Zr,Params.n_pop); 

    Pop_all = [Pop;Pop_new];

    Reward_pop = [];
    for i = 1: length(Pop_all) 
        Reward_pop(i) = Pop_all{i}.Reward;
    end
    [~,Index_reward] = sort(Reward_pop, 'descend'); 
    Pop_all = Pop_all(Index_reward');

    for i = 1: Params.n_pop
        Pop{i,1} = Pop_all{i,1};
    end

    BestDim = findBestDim(Pop);

    Record.Best{gn} = Pop{1};
    Record.Reward(gn) = Pop{1}.Reward;
    Record.Time(gn) = dTime;

    if Pop{1}.Reward > Record.Reward(gn-1)
        ts = 0;
    else
        ts = ts + 1;
    end

    fprintf('Generation = %d\n', gn);
    fprintf('Best Cost = %d\n', Record.Reward(gn));
    end
end


function L = orthogonal(n_Dim, t)
M = ceil(log2(n_Dim + 1));
p = t;
V = [];
K = [];
L = [];
D = [];
L1 = [];
L2 = [];
G = transpose(0:(t-1));
i = 1;
while(i <= M)
    R = kron(kron(ones(t^(i-1),1),G),ones(t^(M-i),1));
    V = [V,R];
    i = i+1;
end
U = rref(V');
[m,n] = find(U==1);
[~,t] = find(U((m+1):M,n)<=1);
B = U(:,unique(n(t)))';
L = V*B';
L = mod(L,p);
L = L+ones(size(L,1),size(L,2));
end