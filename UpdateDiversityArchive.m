function DArc=UpdateDiversityArchive(DArc,Num,maxnum)
S=Dominated(DArc);
[~,index] = sort(S);
DArc=DArc.sort_index(index);
STemp=unique(S);
PFnum=length(STemp);
numbers=DArc.length;
partNum = floor(map_to_range(PFnum,Num,maxnum));
Sx=floor(numbers/partNum);
Sy=1/(partNum-1);
finalS=segmentation(partNum, numbers, Sx, Sy);
finalS=finalS';
Dis=DArc.decs;
Dis=Crowding(Dis);
y=[finalS -Dis];
[~,index] = sortrows(y);
DArc=DArc.sort_index(index);
DArc=DArc.select_index(1,Num);
end

function output_value = map_to_range(input_value,Num,maxnum)
% 定义输入值的范围
input_min = 0;
input_max = Num*2;

% 定义输出值的范围
output_min = 1;
output_max = maxnum;

% 将输入值映射到输出值范围
output_value = output_min + (output_max - output_min) * (1 - (input_value - input_min) / (input_max - input_min));

% 确保输出值在1到6之间
output_value = max(min(output_value, output_max), output_min);
end


function finalS=segmentation(partNum, numbers, Sx, Sy)
F1s=1:Sx:numbers;
F1d=Sx:Sx:numbers;
if(length(F1d)<partNum)
    F1d=[F1d,numbers];
end
F2=0:Sy:1;
finalS=ones(1,numbers);
for j=1:partNum
    s=F1s(j);
    d=F1d(j);
    finalS(s:d)=F2(j);
end
end