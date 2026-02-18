clear all
close all

Path='./simulation_results';
File = dir(fullfile(Path,'*.mat'));  % 显示文件夹下所有符合后缀名为.txt文件的完整信息
files_name =sort_nat({File.name});

N=0;
phase=(0:5:355);

startI=100;
EndI=4001-20*N;
startQ=100+20*N;
EndQ=4001;
trec=375;
ta=10000;
tref=290;
tsys=trec+(tref+ta)/2;
Ti=tsys^2+cos(2*phase*pi/180)*((tref/2-ta/2)^2);
TQ=tsys^2-cos(2*phase*pi/180)*((tref/2-ta/2)^2);
phase=(0:5:355);
t=0:0.3/4000:0.3;

for N=1:1:4
    startI=100;
EndI=4001-20*(N-1);
startQ=100+20*(N-1);
EndQ=4001;
for k=1:1:72
txtname=char(files_name(k));
load(txtname);

co=corrcoef(resultData.I(startI:EndI),resultData.Q(startQ:EndQ));
Co(N,k)=co(2,1);

end
M_c(N)=(abs(Co(N,10))+abs(Co(N,28))+abs(Co(N,46))+abs(Co(N,64)))/4;
Co_the(N,:)=-sin(2*phase*pi/180).*((tref/2-ta/2)^2)./sqrt(Ti.*TQ)*exp(-N+1);
% plot(phase,Co_the(N,:),'color',[60,109,180]./256,'LineStyle','-','linewidth',1);hold on


end
figure;
subplot(2,1,1);
plot(phase,Co(1,:),'color',[60,109,180]./256,'LineStyle','-','linewidth',1);hold on;
plot(phase,Co(2,:),'color',[251,205,017]./256,'LineStyle','--','linewidth',1);hold on;
plot(phase,Co(3,:),'color',[235,29,34]./256,'LineStyle','-.','linewidth',1);hold on;


grid on
ax = gca;

set(ax, 'FontSize', 8); % 设置字体大小为14
set(ax, 'FontName', 'Times New Roman'); % 设置字体名称为Arial
xlim([0,360]);
ylim([-1,1]);
xlabel({'Modulation Phase/deg','(a)'});
ylabel('Correlation Coefficient')
hLegend=legend('T_d=0','T_d=\tau_c','T_d=2\tau_c','Location','best');
set(hLegend, 'FontSize', 7);

set(hLegend, 'ItemTokenSize', [10, 18]);


M_c=M_c/max(M_c);

yita=(0:0.05:3);

the=exp(-yita);
nn=[0,1,2,3];
subplot(2,1,2);

plot(nn,M_c,'Color',[60,109,180]./256,'Marker','.','MarkerSize',15,'LineStyle','-','linewidth',1);hold on
plot(yita,the,'k','LineStyle','--','linewidth',1);hold on
yline(0.05,'Color',[235,29,34]./256,'LineStyle','-.','linewidth',1)
grid on
ax = gca;

set(ax, 'FontSize', 8); % 设置字体大小为14
set(ax, 'FontName', 'Times New Roman'); % 设置字体名称为Arial
xlim([0,3]);
ylim([0,1]);
xlabel({'Normalized delay T_d/\tau_c','(b)'});
ylabel('Average absolute correlation coefficient')
hLegend=legend('Simulation','Exponential reference exp(-T_d/\tau_c)','Location','best');
set(hLegend, 'FontSize', 7);
xticks([0,1,2,3]);
set(hLegend, 'ItemTokenSize', [10, 18]);


