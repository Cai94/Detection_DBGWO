function X = calMarkov(Trans, X)
n = 1;
while 1
    X_0 = X;
    X = X*Trans;
    X = X ./ max(X);
    n = n + 1;
    DP = abs(X - X_0);
    if isempty(DP(DP > eps)) 
        break
    end
end
end