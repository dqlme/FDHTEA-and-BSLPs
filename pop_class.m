classdef pop_class
    %POP 此处显示有关此类的摘要
    %   此处显示详细说明
    
    properties
        objs % 目标变量
        decs % 决策变量
        length
    end
    
    methods
        function obj = pop_class(inputArg1,inputArg2)
            %POP 构造此类的实例
            %   此处显示详细说明
            obj.decs = inputArg1;
            obj.objs = inputArg2;
            obj.length =size(inputArg1,1);
        end
        
        function outputArg = getDec(obj,i)
            %METHOD1 此处显示有关此方法的摘要
            %   此处显示详细说明
            outputArg = obj.decs(i,:);
        end
        function outputArg = getObj(obj,i)
            %METHOD1 此处显示有关此方法的摘要
            %   此处显示详细说明
            outputArg = obj.objs(i,:);
        end
        function obj = sort_index(obj,index)
            %METHOD1 此处显示有关此方法的摘要
            %   此处显示详细说明
            obj.decs=obj.decs(index,:);
            obj.objs=obj.objs(index,:);
            obj.length=size(obj.decs,1);
        end
        function obj = select_index(obj,l,u)
            %METHOD1 此处显示有关此方法的摘要
            %   此处显示详细说明
            obj.decs=obj.decs(l:u,:);
            obj.objs=obj.objs(l:u,:);
            obj.length=u-l+1;
        end
        function obj = delete_index(obj,index)
            %METHOD1 此处显示有关此方法的摘要
            %   此处显示详细说明
%             for i=1:size(index,1)
%                 if index(i)==true
%                     obj.decs(i,:)=[];
%                     obj.objs(i,:)=[];
%                     obj.length=obj.length-1;
%                 end
%             end
              obj.decs(index,:)=[];
              obj.objs(index,:)=[];
              obj.length=size(obj.decs,1);
        end
        function obj = com_pop(obj,p)
            %METHOD1 此处显示有关此方法的摘要
            %   此处显示详细说明
              obj.decs=[obj.decs;p.decs];
              obj.objs=[obj.objs;p.objs];
              obj.length=size(obj.decs,1);
        end
    end
end

