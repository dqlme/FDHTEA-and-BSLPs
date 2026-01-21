function [Offspring, FEx]=evaluation(Offspring, FEx, fname, n_var, n_obj)
    for k =1:size(Offspring,1)
        temp_x=Offspring(k,1:n_var);
        t_reult=feval(fname,temp_x);
        FEx=FEx+1;
        if size(t_reult,1)~=1
            t_reult=reshape(t_reult,size(t_reult,2),size(t_reult,1));
        end    
        Offspring(k,n_var+1:n_var+n_obj)=t_reult;
    end
    Offspring=pop_class(Offspring(:,1:n_var),Offspring(:,n_var+1:n_var+n_obj));
end