function [dx,out]=flatRhs(t,x,c)
% NED position, FRD velocity, 3-2-1 attitude, body rates, servo states
v=x(4:6);f=x(7);a=x(8);y=x(9);p=x(10);q=x(11);r=x(12);
cf=cos(f);sf=sin(f);ca=cos(a);sa=sin(a);cy=cos(y);sy=sin(y);
R=[ca*cy sf*sa*cy-cf*sy cf*sa*cy+sf*sy;ca*sy sf*sa*sy+cf*cy cf*sa*sy-sf*cy;-sa sf*ca cf*ca];
vel=R*v;alt=-x(3);climb=-vel(3);
tau=(t-c.start)/c.duration;pulse=(tau>=0 && tau<=1)*(1-cos(2*pi*tau))/2;
wind=c.gust*pulse*[0;1.5;-.6];va=v-R'*wind;
V=norm(va);alpha=atan2(va(3),max(.01,va(1)));beta=asin(va(2)/max(V,.01));
deg=pi/180;ad=alpha/deg;
k=min(24,max(1,floor((ad+4)*2)+1));z=min(12,max(-8,ad))*2+9-k;
pol=c.P(k,:)+z*(c.P(k+1,:)-c.P(k,:));
% wheel patches and friction
X=[c.cg c.cg c.cg-.596];Y=[.142 -.142 0];Z=[.1468 .1468 .035];
gap=alt-R(3,:)*[X;Y;Z]-[.0254 .0254 .0125];
vc=R*[v(1)+q*Z-r*Y;v(2)+r*X-p*Z;v(3)+p*Y-q*X];
n=(gap<0).*max(0,-gap.*[3600 3600 1500]+vc(3,:).*[18 18 6]);
forward=cy*vc(1,:)+sy*vc(2,:);side=-sy*vc(1,:)+cy*vc(2,:);
fx=-.035*n.*tanh(forward/.18);fy=-.35*n.*tanh(side/.4);
G=R'*[cy*fx-sy*fy;sy*fx+cy*fy;-n];
mg=[sum(Y.*G(3,:)-Z.*G(2,:));sum(Z.*G(1,:)-X.*G(3,:));sum(X.*G(2,:)-Y.*G(1,:))];
prop=alt-R(3,:)*[c.cg+.210;0;.009]-.127*hypot(R(3,2),R(3,3));
% virtual pilot. Pitch positive, elevator positive trailing edge down.
target=8.4;phase=1;
if t<4 && alt<.35
 pitch=(3+7*min(1,max(0,(V-6)/2)))*deg;thr=min(1,t/.45);
elseif t<18
 phase=2+(t>=9);vs=min(1.2,max(-.6,.8*(c.height-alt)));
 pitch=deg*3.6+vs/8.4+.075*(vs-climb);thr=.24+.24*(target-V)+.22*vs;
elseif alt>c.flare && ~c.latched
 phase=4;vs=-.83;target=8.1;pitch=deg*4+vs/8.1+.075*(vs-climb);thr=.065+.22*(target-V);
else
 phase=5;pitch=deg*c.angle;thr=0;
 if alt<.19 || t>30,phase=6;pitch=deg*11;end
end
if c.touched && c.hold<11,phase=6;thr=0;pitch=deg*(c.hold+(11-c.hold)*max(0,min(1,(6.3-V)/2)));end
if t>18 && alt<1.5 && phase<6 && c.feedback>0
 desired=-min(.8,.22+max(0,alt-.25)*.68);
 pitch=pitch+max(-.09,min(.12,c.feedback*(desired-climb)));
end
gain=c.gain;
cmd=[-.48*gain*f-c.track*(.024*x(2)+.052*vel(2))-.09*p;gain*1.05*(a-pitch)+.115*q;-.48*beta+.15*r+.26*y;thr];
cmd=[-c.k*(f+.25*p);c.de;c.dr;c.th];lim=[14;16;18]*deg;cmd=[max(-lim,min(lim,cmd(1:3)));min(1,max(0,cmd(4)))];
du=max(-5,min(5,(cmd-x(13:16))./[.065;.065;.065;.15]));
da=x(13);de=x(14);dr=x(15);
Q=.5*1.225*V^2*.288;T=c.T*x(16)*max(0,1-(V/16)^2);
h=c.damp/(2*max(2,V));pb=p*1.2*h;qb=q*.24*h;rb=r*1.2*h;
CL=pol(1)+.35*de+3*qb;CD=pol(2)+c.drag+.2*beta^2+.15*(da^2+de^2+dr^2);
Cside=-.2216*beta+.12*dr;
Cl=.0220*beta+.288*da-.48*pb+.09*rb;
Cm=pol(3)-1.117*de-9*qb+c.bias/.24*CL;
Cn=.0740*beta-.060*dr-.00364*da-.14*rb-.035*pb;
F=Q*[-CD*cos(alpha)*cos(beta)+CL*sin(alpha)-Cside*cos(alpha)*sin(beta);-CD*sin(beta)+Cside*cos(beta);-CD*sin(alpha)*cos(beta)-CL*cos(alpha)-Cside*sin(alpha)*sin(beta)];
F=F+[T;0;0]+sum(G,2);
M=Q*[1.2*Cl;.24*Cm;1.2*Cn]+mg+[0;.009*T;0];
I=c.I;
dx=[vel;F/c.m+9.80665*R(3,:)'-[q*v(3)-r*v(2);r*v(1)-p*v(3);p*v(2)-q*v(1)];p+(q*sf+r*cf)*sa/ca;q*cf-r*sf;(q*sf+r*cf)/ca;(M-[q*r*(I(3)-I(2));p*r*(I(1)-I(3));p*q*(I(2)-I(1))])./I;du];
if nargout>1,out=[V ad beta/deg T n prop wind(2:3)' alt climb CL CD phase min(gap(1:2))];end
end








