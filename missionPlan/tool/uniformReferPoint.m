function Zr = uniformReferPoint(N,M)

H1 = 1;
while nchoosek(H1+M,M-1) <= N
    H1 = H1 + 1;
end
Zr = nchoosek(1:H1+M-1,M-1) - repmat(0:M-2,nchoosek(H1+M-1,M-1),1) - 1;
Zr = ([Zr,zeros(size(Zr,1),1)+H1]-[zeros(size(Zr,1),1),Zr])/H1;
if H1 < M
    H2 = 0;
    while nchoosek(H1+M-1,M-1)+nchoosek(H2+M,M-1) <= N
        H2 = H2 + 1;
    end
    if H2 > 0
        W2 = nchoosek(1:H2+M-1,M-1) - repmat(0:M-2,nchoosek(H2+M-1,M-1),1) - 1;
        W2 = ([W2,zeros(size(W2,1),1)+H2]-[zeros(size(W2,1),1),W2])/H2;
        Zr  = [Zr;W2/2+1/(2*M)];
    end
end
Zr = max(Zr,1e-6);
N = size(Zr,1);
end
