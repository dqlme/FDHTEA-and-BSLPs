function S=Dominated(CArc)
      PopObj=CArc.objs;      
      N=size(PopObj,1);
      Dominate = false(N);
       for i = 1 : N
           for j = i+1 : N
               k = any(PopObj(i,:)<PopObj(j,:)) - any(PopObj(i,:)>PopObj(j,:));
               if k == 1
                   Dominate(i,j) = true;%i支配j
               elseif k == -1
                   Dominate(j,i) = true;
               end
           end
       end
       S = sum(Dominate,1);
end