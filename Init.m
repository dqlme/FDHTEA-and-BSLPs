function [chrom,obj,FEx]=Init(Popsize,n,M,func_name,xl,xu,FEx)
chrom=zeros(Popsize,n); % 初始化种群
obj=zeros(Popsize,M);   % 初始化目标函数矩阵
for i=1:Popsize
    chrom(i,:)=xl+(xu-xl).*rand(1,n); % 随机生成个体
    obj(i,:)=feval(func_name,chrom(i,:)); 
    FEx=FEx+1;
end
end

