clear;clc;close all;
I= 10;
f=50;
we= 2*pi*f;
t=linspace(0,(3/f),3000);
ia= I*cos(we*t);
ib= I*cos(we*t - 2*pi/3);
ic= I*cos(we*t + 2*pi/3);
plot(t,ia); grid on;
title("I_a"); ylabel("I_a");xlabel("time");
hold on;
plot(t,ib);
plot(t,ic);
plot(t,ia+ib+ic);
i_alpha= ia;
i_beta= (ia+2*ib)/sqrt(3);
theta=we*t -pi/2;
i_d=i_alpha.*cos(theta) + i_beta.*sin(theta);
i_q= -i_alpha.*sin(theta)+ i_beta.*cos(theta);
ialpha_r= i_d.*cos(theta)-i_q.*sin(theta);
ibeta_r=i_d.*sin(theta)+i_q.*cos(theta);
ia_r=i_alpha;
ib_r=(sqrt(3)*ibeta_r-ialpha_r)/2;
ic_r=-(ia_r+ib_r);

plot(t,ic_r,"--");plot(t,ib_r,"--");plot(t,ia_r,"--");
legend("a","b","c","a+b+c","ar","br","cr");



