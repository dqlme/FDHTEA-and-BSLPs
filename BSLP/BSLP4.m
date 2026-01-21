function y = BSLP4(x)
ra=[8, 50, 3; 41.5, 8, 5; 45, 70, 8; 35, 95, 5; 50, 23, 7; 
    30, 77, 3; 18, 49, 4; 15, 30, 2; 37, 73, 5; 93, 53, 6; 
    52, 96, 7; 88, 40, 3.5; 65, 5, 4; 65, 75, 5; 95, 95, 7; 
    45, 45, 4; 70, 30, 6; 10, 90, 9; 5, 5, 2; 30, 35, 5;
    5, 70, 4; 25, 60, 7];
rs=[1, 37, 5; 34.5, 84, 4; 75, 55, 6; 58, 20, 7];
ps=[42.5, 85.5, 2; 12, 40, 8; 50.5, 10.5, 7; 90, 46, 6];
y=zeros(1,4);
distances_ra = pdist2(ra, x);
y(1)=min(distances_ra);

distances_rs = pdist2(rs, x);
y(2)=min(distances_rs); 

distances_ps = pdist2(ps, x);
y(3)=min(distances_ps);

e_ra=10/(1+distances_ra);
e_rs=3/(1+distances_rs);
e_ps=3/(1+distances_ps);
y(4)=sum(e_ra)+sum(e_ps)+sum(e_rs);
end