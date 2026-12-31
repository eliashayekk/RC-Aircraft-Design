p='../09_Archive/11_Revision_E/';
f=fopen('R7.xfl','r','ieee-be');fseek(f,133161,'bof');T=fread(f,[36 11],'double')';fclose(f);
assert(all(T(:,1)==4 & T(:,2)==(-5:5)' & T(:,3)==8))
writetable(array2table(T(:,[1:3 5:9 12 13]),'VariableNames',{'alpha','beta','V','CL','CY','CDi','CDv','Cm','Cl','Cn'}),'Beta.csv')
d=(T(7,:)-T(5,:))/deg2rad(2);disp(d([6 12 13]))
A=readmatrix([p '21_Dynamics/A.csv']);B=readmatrix([p '21_Dynamics/B.csv']);D=[5 10 12 7];F=A(D,D);G=B(D,1);
s=load([p '19_R5/Sim.mat'],'c');I=s.c.I;V=8.4;Q=.5*1.225*V^2*.288*1.2;

assert(abs(T(1,5)-.52009)<1e-5)
out=[];
for k=[0 .06 .12 .16 .20 .24 .28 .32]
e=[];
for m=[.65 1 1.35]
for r=[.045 .09 .135]
for a=[.7 1 1.3]
for u=[.5 1]
for tau=[.065 .12]
H=F;H(2,1)=Q*d(12)*a/I(1)/V;H(3,1)=Q*d(13)/I(3)/V;
H(2,3)=Q*r*1.2/(2*V)/I(1);H(2:3,2:3)=H(2:3,2:3)*m;
C=[H G*u;[0 -k*.25 0 -k -1]/tau];z=max(real(eig(C)));e(end+1)=z;
if m==1 && r==.09 && a==1 && u==1 && tau==.065,nom=z;end
end
end
end
end
end
out(end+1,:)=[k nom max(e) sum(e<0)];
end
disp(out);writetable(array2table(out,'VariableNames',{'gain','nominal','worst','stableOf108'}),'Modes.csv')
t=readtable([p '18_R4/Budget.csv'],'TextType','string');
drop=startsWith(t.part,["Dihedral brace","Brace extra","Cap extra"])|endsWith(t.part,["upper cap","lower cap"]);
writetable(t(drop,:),'Removed.csv');t(drop,:)=[];
% straight caps 9 wide through 100 per side narrowing to 6 by 250
t=[t;table(["Continuous caps";"Twin ply cheeks";"Seat";"Cross";"Root adhesive"],[2*3*(6*1200+3*350)*420e-6;2*2*24*200*550e-6;.6;.16;1.5],[262;262;262;766;262],[420;550;550;100;0],'VariableNames',t.Properties.VariableNames)];
writetable(t,'Mass.csv');disp([sum(t.g) sum(t.g.*t.x)/sum(t.g)])
y=(0:600)';w=6+3*min(1,max(0,(250-y)/150));L=6*max(.62,sum(t.g)/1000)*9.80665+1.5;
M=L/4/600*(600-y).^2;stress=M./(21*3*w);fos=20./stress;
disp([L max(stress) min(fos)])
writetable(table(y,w,M,stress,fos),'Root.csv')
figure('Visible','off');tiledlayout(2,1);nexttile;plot(out(:,1),out(:,2:3),'o-');yline(0);legend('Nominal','Worst');ylabel('Growth rate /s');xlabel('Feedback gain');grid on
nexttile;plot(y,stress);yline(20/1.5);ylabel('Nominal cap MPa');xlabel('Semispan mm');grid on;exportgraphics(gcf,'Check.png')
