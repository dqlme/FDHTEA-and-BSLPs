function CArc=UpdateConvergenceArchive(Pop,Num)
    S=Dominated(Pop);
    S = (S - min(S)) / (max(S) - min(S));
    S=S';
    zero_indices = find(S == 0);
    CArc = Pop.sort_index(zero_indices);  
    if CArc.length < Num
        Dis=Crowding(Pop.decs);
        y=[S -Dis];
        [~,index] = sortrows(y);
        Pop=Pop.sort_index(index);
        CArc=Pop.select_index(1,Num);
    elseif CArc.length > Num   
        tmp_pop = CArc;
            while tmp_pop.length > Num       
                dist = pdist2(tmp_pop.decs,tmp_pop.decs);
                dist(logical(eye(length(dist)))) = inf;
                dist = sort(dist);
                dist = sum(dist(1:3,:),1);
                [~,ind] = min(dist);
                tmp_pop=tmp_pop.delete_index(ind);
            end
        CArc =tmp_pop;
    end
end

