Rs=0.5;
Lq=1e-3;
Ld=1e-3;
psi_f=0.1;
p=4;
J=0.01;
B=0.001;
vd=0;
vq=10;
TL=0;
dt=1e-5;
T=0.3;
N=round(T/dt);
Id = zeros(1,N); Iq = zeros(1,N); wm = zeros(1,N); Te = zeros(1,N);
for k = 1:N-1
    we = p*wm(k);                          % electrical speed
    % 1) compute dId, dIq from the voltage equations
    dId= (vd-Rs*Id(k)+we*Lq*Iq(k))*dt/Ld ;
    dIq= (vq-Rs*Iq(k)-we*(Ld*Id(k)+psi_f))*dt/Lq;
    % 2) compute Te(k) from the torque equation
    Te(k)=(p*(psi_f*Iq(k)+(Ld-Lq)*(Id(k)*Iq(k))))*3/2;
    % 3) compute dwm from the mechanical equation
    dwm=(Te(k)-TL-B*wm(k))*dt/J;
    % 4) update: Id(k+1) = Id(k) + dId*dt  (same for Iq, wm)
    Id(k+1)=Id(k)+dId; Iq(k+1)=Iq(k)+dIq; wm(k+1)=wm(k)+dwm;
end
disp(Te(N))
t=(0:N-1)*dt;
subplot(2,2,1); plot(t,Iq); hold on; plot(t,Id);xlabel("time");ylabel("current in park");
subplot(2,2,2); plot(t,wm);ylabel("mechancial angular speed");xlabel("time");
subplot(2,2,3); plot(t,Te);ylabel("torque");xlabel("time");