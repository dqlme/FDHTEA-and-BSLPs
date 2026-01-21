function [CrowdDis]=Crowding(Pop)
    [N, ~]=size(Pop);
    K=round(0.05*N);
    distance=pdist2(Pop,Pop);
    distance(logical(eye(length(distance)))) = inf;
    [value,~]=sort(distance,2);
    CrowdDis=sum(value(:,1:K+1),2)./K;
    Zmax = max(CrowdDis(:));
    Z = min(CrowdDis(:));
    CrowdDis=(CrowdDis-Z)./(Zmax-Z);
end