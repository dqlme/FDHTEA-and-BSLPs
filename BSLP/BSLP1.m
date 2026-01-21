function y = BSLP1(x)
ra=[5,5;50,20;95,25;
    45,80;30,40;75,40;
    85,60;15,70;80,80;
    10,40];
rs=[95,5;20,30;50,95];
ps=[15,15;70,20;25,85;];
y=zeros(1,3);
distances_ra = pdist2(ra, x);
y(1)=min(distances_ra);
distances_rs = pdist2(rs, x);
y(2)=min(distances_rs);
distances_ps = pdist2(ps, x);
y(3)=min(distances_ps);
end