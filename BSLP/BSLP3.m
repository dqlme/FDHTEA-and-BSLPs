function y = BSLP3(x)
y=zeros(1,4);
ra=[5,5,1;50,20,4;95,25,3;
    45,80,2;30,40,5;75,40,6;
    85,60,7;15,1,4;80,80,3;
    10,40,4];
rs=[95,5,5;20,30,3;50,95,7];
ps=[15,15,1;70,20,5;25,85,6];
distances_ra = pdist2(ra, x);
y(1)=min(distances_ra);

distances_rs = pdist2(rs, x);
y(2)=min(distances_rs); 

distances_ps = pdist2(ps, x);
y(3)=min(distances_ps);

e_ra=5/(1+distances_ra);
e_rs=3/(1+distances_rs);
e_ps=2/(1+distances_ps);
y(4)=sum(e_ra)+sum(e_ps)+sum(e_rs);
end