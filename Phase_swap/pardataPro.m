clear all
close all
 Path='.\simulation_results';
File = dir(fullfile(Path,'*.mat'));  % 显示文件夹下所有符合后缀名为.txt文件的完整信息
files_name =sort_nat({File.name});
startI=401;
EndI=4001;
startQ=401;
EndQ=4001;

phase=(0:5:355);
figure;
t=0:0.3/4000:0.3;
subplot(1,2,1);
for k=1:1:72
txtname=char(files_name(k));
load(txtname);



var_I(k)=var(resultData.I(startI:EndI));
var_Q(k)=var(resultData.Q(startQ:EndQ));
mean_I(k)=mean(resultData.I(startI:EndI));
mean_Q(k)=mean(resultData.Q(startQ:EndQ));
co=corrcoef(resultData.I(startI:EndI),resultData.Q(startQ:EndQ));
Co(k)=co(2,1);
 Re=cos(phase(k)*pi/180).*resultData.I(101:3961)+(-sin(phase(k)*pi/180)).*resultData.Q(141:4001);
var_Re(k)=var(resultData.Re(startQ:EndQ));
mean_Re(k)=mean(resultData.Re(startQ:EndQ));
var_comb(k)=var(Re);

snrI=sqrt(var_I)/mean_I;
plot(resultData.I(startI:EndI),resultData.Q(startI:EndI),'color',[60,109,180]./256,'Marker','.','LineStyle','none','LineWidth',1);hold on
end
ax = gca;
hLegend=legend('Simulation results on complex plane');
set(hLegend, 'FontSize', 7);

set(hLegend, 'ItemTokenSize', [10, 10]);
axis equal
set(ax, 'FontSize', 8); % 设置字体大小为14
set(ax, 'FontName', 'Times New Roman'); % 设置字体名称为Arial
xlabel({'In-phase channel','(a)'})
ylabel('Quadrature channel')

xlim([-7,7]);
ylim([-7,7]);
grid on

txtname=char(files_name(61));
load(txtname);

subplot(1,2,2);
plot(t,resultData.I(1:end),'color',[235,29,34]./256,'LineWidth',1);
hold on
plot(t,resultData.Q(1:end),'color',[60,109,180]./256,'LineWidth',1);

hold on
plot(t,resultData.Re(1:end),'color',[251,205,017]./256,'LineWidth',1);
ax = gca;
set(ax, 'FontSize', 8); % 设置字体大小为14
set(ax, 'FontName', 'Times New Roman'); % 设置字体名称为Arial
xlabel({'Sample time/s','(b)'});
ylabel('Simulation results');
ylim([0,7]);
hLegend=legend('I-channel','Q-channel','Quadrature Reconstruction','Location','best');
set(hLegend, 'FontSize', 7);

set(hLegend, 'ItemTokenSize', [10, 10]);
grid on

trec=375;
ta=10000;
tref=290;
tsys=trec+(tref+ta)/2;

Ti=tsys^2+cos(2*phase*pi/180)*((tref/2-ta/2)^2);
TQ=tsys^2-cos(2*phase*pi/180)*((tref/2-ta/2)^2);


the_I=cos(phase*pi/180);
the_Q=-sin(phase*pi/180);
figure;
subplot(2,1,1);
plot(phase,the_I,'color',[60,109,180]./256,'LineStyle','-','linewidth',1);hold on
plot(phase,mean_I/mean_I(1),'color',[60,109,180]./256,'Marker','o','MarkerSize',2,'LineStyle','none','linewidth',1);hold on

plot(phase,the_Q,'color',[235,29,34]./256,'LineStyle','--','linewidth',1);hold on
plot(phase,mean_Q/mean_Q(55),'color',[235,29,34]./256,'Marker','square','MarkerSize',2,'LineStyle','none','linewidth',1);hold on
ax = gca;
xlim([0,360]);
set(ax, 'FontSize', 8); % 设置字体大小为14
set(ax, 'FontName', 'Times New Roman'); % 设置字体名称为Arial
xlabel({'Modulation Phase/deg','(a)'})
ylabel('Normalized Mean')
hLegend=legend('Theory – I','Simulation – I','Theory – Q','Simulation – Q','Location','northoutside','NumColumns',2);
set(hLegend, 'FontSize', 7);
hLegend.ItemTokenSize =[10,18];
grid on

subplot(2,1,2);
plot(phase,Ti/Ti(1),'color',[60,109,180]./256,'LineStyle','-','linewidth',1);hold on
plot(phase,var_I/var_I(1),'color', [60,109,180]./256,'Marker','o','MarkerSize',2,'LineStyle','none','linewidth',1);hold on
plot(phase,TQ/TQ(19),'color',[235,29,34]./256,'LineStyle','--','linewidth',1);hold on
plot(phase,var_Q/var_Q(19),'color',  [235,29,34]./256,'Marker','square','MarkerSize',2,'LineStyle','none','linewidth',1);hold on
grid on
ax = gca;
set(ax, 'FontSize', 8); % 设置字体大小为14
set(ax, 'FontName', 'Times New Roman'); % 设置字体名称为Arial
xlim([0,360]);
ylim([0,1]);
xlabel({'Modulation Phase/deg','(b)'});
ylabel('Normalized Variance');
hLegend=legend('Theory – \sigma^2_I','Simulation – \sigma^2_I','Theory – \sigma^2_Q','Simulation – \sigma^2_Q','Location','northoutside','NumColumns',2);
set(hLegend, 'FontSize', 7);
hLegend.ItemTokenSize =[10,18];

Co_the=-sin(2*phase*pi/180).*((tref/2-ta/2)^2)./sqrt(Ti.*TQ);
Tre=Ti.*cos(phase*pi/180).^2+TQ.*sin(phase*pi/180).^2+2*-sin(2*phase*pi/180).*((tref/2-ta/2)^2).*cos(phase*pi/180).*-(sin(phase*pi/180));
figure;
subplot(2,1,1);
plot(phase,Co_the,'color',[60,109,180]./256,'LineStyle','-','linewidth',1);hold on
plot(phase,Co,'color',[235,29,34]./256,'Marker','o','MarkerSize',2,'LineStyle','none','linewidth',1);hold on


ax = gca;
xlim([0,360]);
ylim([-1,1]);
set(ax, 'FontSize', 8); % 设置字体大小为14
set(ax, 'FontName', 'Times New Roman'); % 设置字体名称为Arial
xlabel({'Modulation Phase/deg','(a)'})
ylabel('Correlation Coefficient')
hLegend=legend('Theory','Simulation','Location','best');

set(hLegend, 'FontSize', 7);

set(hLegend, 'ItemTokenSize', [10, 18]);
grid on

subplot(2,1,2);
plot(phase,Tre/max(Tre),'k','LineStyle','-','linewidth',1);hold  on
plot(phase,var_Re/max(var_Re),'color',[251,205,017]./256 ,'Marker','square','MarkerSize',2,'LineStyle','none','linewidth',1);



ylim([0,1.2]);
grid on
ax = gca;
ax.YColor = [0 0 0];  % 纯黑色
ylabel('Normalized Variance')
set(ax, 'FontSize', 8); % 设置字体大小为14
set(ax, 'FontName', 'Times New Roman'); % 设置字体名称为Arial
xlim([0,360]);
xlabel({'Modulation Phase/deg','(b)'});
hLegend=legend('Theory','Simulation','Location','best');
set(hLegend, 'FontSize', 7);

set(hLegend, 'ItemTokenSize', [10, 18]);





snrI=sqrt(var_I)./mean_I;

% spec=fft(resultData.Q_det);
% spec=squeeze(spec);
% figure;
% plot(real(spec));
% spec2=fft(resultData.s1);
% spec2=squeeze(spec2);
% figure;
% plot(real(spec2));


% spec3=fft(resultData.s2);
% spec3=squeeze(spec3);
% figure;
% plot(real(spec3));
% 
% cco=corrcoef(squeeze(resultData.s2),squeeze(resultData.s1))

% aI=xcorr(parallelResults(k).DataI(2e6:4e6),parallelResults(k).DataQ(2e6:4e6),'coeff');
% figure;
% plot(aI);
var_Q(1)/var_I(1)
TQ(1)/Ti(1)

var_the=cos(phase*pi/180).^2.*var_I+(-sin(phase*pi/180)).^2.*var_Q;

figure;

plot(phase,var_the/max(var_the),'color',[60,109,180]./256,'Marker','none','MarkerSize',15,'LineStyle','-','linewidth',1);hold on
plot(phase,var_comb/max(var_comb),'color',[235,29,34]./256 ,'Marker','o','MarkerSize',2,'LineStyle','none','linewidth',1);hold on



plot(phase,var_Re/max(var_Re),'color',[128,128,128]./256 ,'Marker','^','MarkerSize',3,'LineStyle','none','linewidth',1);
ax = gca;

ylim([0,1.1]);
grid on
ax = gca;
ylabel('Normalized Variance')
set(ax, 'FontSize', 8); % 设置字体大小为14
set(ax, 'FontName', 'Times New Roman'); % 设置字体名称为Arial
xlim([0,360]);
xlabel({'modulation phase/deg'});
hLegend=legend('Theory','Simulation (T_d=2\tau_c)','Simulation (T_d=0)','Location','best');
set(hLegend, 'FontSize', 7);
set(hLegend, 'ItemTokenSize', [10, 10]);


figure;

plot(phase,Ti/Ti(1),'color',[60,109,180]./256,'LineStyle','-','linewidth',1);hold on

plot(phase,TQ/TQ(19),'color',[235,29,34]./256,'LineStyle','--','linewidth',1);hold on

grid on
ax = gca;
set(ax, 'FontSize', 12); % 设置字体大小为14
set(ax, 'FontName', 'Times New Roman'); % 设置字体名称为Arial
xlim([0,360]);
ylim([0,1]);
xlabel({'Modulation Phase/deg'});
ylabel('Normalized Variance');
hLegend=legend('\sigma^2_I','\sigma^2_Q','Location','northoutside','NumColumns',2);
set(hLegend, 'FontSize', 12);
hLegend.ItemTokenSize =[30,10];



