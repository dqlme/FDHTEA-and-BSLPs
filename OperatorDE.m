function Offspring=OperatorDE(Parent,pool,lower,upper)
    N=size(pool,2);
    n_var=size(Parent.decs,2);
    pop=[Parent.decs, Parent.objs];
    Offspring=[];
    for i =1:N
        new_point=DE(pop,pool(i),n_var);
        new_point=max(lower, min(new_point, upper));
        Offspring=[Offspring;new_point];
    end
end

function new_point=DE(pop,j,n_var)
    popsize=size(pop,1);%种群大小
    F=0.6;%尺度因子
    CR=0.8;%交叉概率最佳0.8
    point=pop(j,:);%第j个个体
    p1=unidrnd(popsize);  
    s1=pop(p1,:);
    while p1==j
        p1=unidrnd(popsize);
        s1=pop(p1,:);
    end
    p2=unidrnd(popsize);
    s2=pop(p2,:);
    while p1==p2 || p2==j
        p2=unidrnd(popsize);
        s2=pop(p2,:);
    end
    p3=unidrnd(popsize);
    s3=pop(p3,:);
    while p1==p3 || p2==p3 ||p3==j
        p3=unidrnd(popsize);
        s3=pop(p3,:);
    end
    oldpoint=point(1,1:n_var);
    %突变
    u=s1(1,1:n_var)+F.*(s2(1,1:n_var)-s3(1,1:n_var));
    %交叉
    randarray=rand(1,n_var); 
    select=randarray<CR; 
    k=unidrnd(n_var);        
    select(k)=true;
    u(~select)=oldpoint(~select);  % 将没被选中变异的元素还原为旧个体的值
    new_point=u;
end