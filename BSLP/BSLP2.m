function y = BSLP2(x)
ra=[8, 50; 41.5, 8; 45, 70; 35, 95; 50, 23; 
    30, 77; 18, 49; 15, 30; 37, 73; 93, 53; 
    52, 96; 88, 40; 65, 5; 65, 75; 95, 95; 
    45, 45; 70, 30; 10, 90; 5, 5; 30, 35;
    5, 70; 25, 60];
rs=[1, 37; 34.5, 84; 75, 55; 58, 20];
ps=[42.5, 85.5; 12, 40; 50.5, 10.5; 90, 46];
y=zeros(1,3);
distances_ra = pdist2(ra, x);
y(1)=min(distances_ra);
distances_rs = pdist2(rs, x);
y(2)=min(distances_rs);
distances_ps = pdist2(ps, x);
y(3)=min(distances_ps);
end