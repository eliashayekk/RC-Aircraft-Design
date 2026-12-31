function Bank7
s=load('../../09_Archive/11_Revision_E/19_R5/Sim.mat','c');c=s.c;c.m=.614;c.bias=0;c.k=0;c.de=0;c.dr=0;c.th=0;c.start=1;c.duration=1;c.height=6;c.feedback=0;c.touched=false;c.latched=false;c.hold=11;
out=[];series=[];
for v=[7 8.4 10]
for damp=[.65 1 1.35]
for k=[0 .2]
for gust=[0 1]
c.damp=damp;c.gust=0;c.k=k;[x,res]=trim(c,v);c.gust=gust;c.de=x(14);c.th=x(16);x(7)=deg2rad(5);x(3)=-30;
run=[];dt=.005;
for i=0:1600
t=i*dt;run(end+1,:)=[t rad2deg(x(7)) rad2deg(x(13)) -x(3) norm(x(4:6))];
if abs(x(7))>pi/4,break,end
a=flatRhs(t,x,c);b=flatRhs(t+dt/2,x+a*dt/2,c);d=flatRhs(t+dt/2,x+b*dt/2,c);e=flatRhs(t+dt,x+d*dt,c);x=x+dt*(a+2*b+2*d+e)/6;
end
out(end+1,:)=[v damp k gust t max(abs(run(:,2))) run(end,2) max(abs(run(:,3))) min(run(:,4))];
if v==8.4 && damp==1,series=[series;repmat([k gust],size(run,1),1) run];end
end
end
end
end
writetable(array2table(out,'VariableNames',{'V','damping','k','gust','seconds','peakBank','endBank','peakAileron','minAltitude'}),'Bank.csv');writematrix(series,'Trace.csv')
disp(out(out(:,1)==8.4 & out(:,2)==1,:))
end
function [x,r]=trim(c,V)
v=[.07;0;.25];
for i=1:15
 [f,x]=resid(v,c,V);
 if norm(f)<1e-10,break,end
 J=zeros(3);for j=1:3,d=zeros(3,1);d(j)=1e-6;J(:,j)=(resid(v+d,c,V)-resid(v-d,c,V))/2e-6;end
 v=v-J\f;
end
r=norm(f);assert(r<1e-7 && x(16)>0 && x(16)<1)
end
function [f,x]=resid(v,c,V)
x=zeros(16,1);x(3)=-6;x(4)=V*cos(v(1));x(6)=V*sin(v(1));x(8)=v(1);x(14)=v(2);x(16)=v(3);
a=flatRhs(10,x,c);f=a([4 6 11]);
end
function [A,B]=jac(x,c,h)
J=zeros(16);
for i=1:16
 d=zeros(16,1);d(i)=h;J(:,i)=(flatRhs(10,x+d,c)-flatRhs(10,x-d,c))/(2*h);
end
A=J(1:12,1:12);B=J(1:12,13:16);
end



