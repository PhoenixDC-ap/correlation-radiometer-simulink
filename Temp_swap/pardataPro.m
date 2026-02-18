clear all
close all
Path='.\simulation_results_0';
cd(Path);
File = dir(fullfile(Path,'*.mat'));  % 显示文件夹下所有符合后缀名为.txt文件的完整信息
files_name =sort_nat({File.name});
startI=201;
EndI=12001;
startQ=201;
EndQ=12001;

phase=(500:500:20000);
for k=1:1:40
txtname=char(files_name(k));
load(txtname);
I=resultData.I(141:140:end);
Q=resultData.Q(141:140:end);
var_I(k)=var(resultData.I(startI:EndI));
var_Q(k)=var(resultData.Q(startQ:EndQ));
mean_I(k)=mean(resultData.I(startI:EndI));
mean_Q(k)=mean(resultData.Q(startQ:EndQ));


co=corrcoef(resultData.I(startI:EndI),resultData.Q(startQ:EndQ));
Co0(k)=co(2,1);
 Re=resultData.Re(startI:EndI);

%   Re=resultData.Re(141:140:end);

var_Re0(k)=std(Re);
snrI=sqrt(var_I)/mean_I;
end
Path='.\simulation_results_45';
cd(Path);
File = dir(fullfile(Path,'*.mat'));  % 显示文件夹下所有符合后缀名为.txt文件的完整信息
files_name =sort_nat({File.name});
for k=1:1:40
txtname=char(files_name(k));
load(txtname);
var_I(k)=var(resultData.I(startI:EndI));
var_Q(k)=var(resultData.Q(startQ:EndQ));
mean_I(k)=mean(resultData.I(startI:EndI));
mean_Q(k)=mean(resultData.Q(startQ:EndQ));
co=corrcoef(resultData.I(startI:EndI),resultData.Q(startQ:EndQ));
Co45(k)=co(2,1);
 Re=resultData.Re(startI:EndI);
%    Re=resultData.Re(141:140:end);
var_Re45(k)=std(Re)/sqrt(5/7);
% var_Re45(k)=sqrt(var_I(k)/2+var_Q(k)/2)/sqrt(5/7);
snrI=sqrt(var_I)/mean_I;
end

Path='.\simulation_results_135';
cd(Path);
File = dir(fullfile(Path,'*.mat'));  % 显示文件夹下所有符合后缀名为.txt文件的完整信息
files_name =sort_nat({File.name});
for k=1:1:40
txtname=char(files_name(k));
load(txtname);
var_I(k)=var(resultData.I(startI:EndI));
var_Q(k)=var(resultData.Q(startQ:EndQ));
mean_I(k)=mean(resultData.I(startI:EndI));
mean_Q(k)=mean(resultData.Q(startQ:EndQ));
co=corrcoef(resultData.I(startI:EndI),resultData.Q(startQ:EndQ));
Co45(k)=co(2,1);
 Re=resultData.Re(startI:EndI);
%    Re=resultData.Re(141:140:end);
var_Re135(k)=std(Re)/sqrt(5/7);
% var_Re45(k)=sqrt(var_I(k)/2+var_Q(k)/2)/sqrt(5/7);
snrI=sqrt(var_I)/mean_I;
end
Path='.\simulation_results_225';
cd(Path);
File = dir(fullfile(Path,'*.mat'));  % 显示文件夹下所有符合后缀名为.txt文件的完整信息
files_name =sort_nat({File.name});
for k=1:1:40
txtname=char(files_name(k));
load(txtname);
var_I(k)=var(resultData.I(startI:EndI));
var_Q(k)=var(resultData.Q(startQ:EndQ));
mean_I(k)=mean(resultData.I(startI:EndI));
mean_Q(k)=mean(resultData.Q(startQ:EndQ));
co=corrcoef(resultData.I(startI:EndI),resultData.Q(startQ:EndQ));
Co45(k)=co(2,1);
 Re=resultData.Re(startI:EndI);
%    Re=resultData.Re(141:140:end);
var_Re225(k)=std(Re)/sqrt(5/7);
% var_Re45(k)=sqrt(var_I(k)/2+var_Q(k)/2)/sqrt(5/7);
snrI=sqrt(var_I)/mean_I;
end
Path='.\simulation_results_315';
cd(Path);
File = dir(fullfile(Path,'*.mat'));  % 显示文件夹下所有符合后缀名为.txt文件的完整信息
files_name =sort_nat({File.name});
for k=1:1:40
txtname=char(files_name(k));
load(txtname);
var_I(k)=var(resultData.I(startI:EndI));
var_Q(k)=var(resultData.Q(startQ:EndQ));
mean_I(k)=mean(resultData.I(startI:EndI));
mean_Q(k)=mean(resultData.Q(startQ:EndQ));
co=corrcoef(resultData.I(startI:EndI),resultData.Q(startQ:EndQ));
Co45(k)=co(2,1);
 Re=resultData.Re(startI:EndI);
%    Re=resultData.Re(141:140:end);
var_Re315(k)=std(Re)/sqrt(5/7);
% var_Re45(k)=sqrt(var_I(k)/2+var_Q(k)/2)/sqrt(5/7);
snrI=sqrt(var_I)/mean_I;
end
% figure;
% plot(phase,mean_I);hold on
% plot(phase,mean_Q);hold on
% figure;
% plot(phase,var_I);hold on
% plot(phase,var_Q);hold on
% 
% legend
% figure
% plot(phase,Co);hold on
% plot(phase,var_Re);
snrI=sqrt(var_I)./mean_I;

txtname=char(files_name(20));
load(txtname);

figure
plot(resultData.I(1:end));
hold on
plot(resultData.Q(1:end));
% aI=xcorr(parallelResults(k).DataI(2e6:4e6),parallelResults(k).DataQ(2e6:4e6),'coeff');
% figure;
% plot(aI);
trec=375;

phase=phase+0;

tref=290;
tsys=trec+(tref+phase)/2;

Tre0=sqrt(tsys.^2+(tref/2-phase./2).^2);
Tre45=sqrt(tsys.^2)/sqrt(5/7);
var_opt=(var_Re45+var_Re135+var_Re225+var_Re315)/4;
enhance_simu=100*(var_Re0-var_opt)./var_Re0;
enhance_the=100*(Tre0-Tre45)./Tre0;


 figure;
 subplot(2,1,1);
 plot(phase,Tre0/max(Tre0),'color',[60,109,180]./256,'Marker','none','MarkerSize',4,'LineStyle','-','LineWidth', 1);hold on ;

 plot(phase,var_Re0./max(var_Re0),'color',[235,29,34]./256,'Marker','o','MarkerSize',2,'LineStyle','none','LineWidth', 1);hold on ;

  plot(phase,Tre45/max(Tre0),'color',[60,109,180]./256,'Marker','none','MarkerSize',4,'LineStyle','-.','LineWidth', 1);hold on ;
 plot(phase,var_opt./max(var_Re0),'color',[235,29,34]./256,'Marker','square','MarkerSize',2,'LineStyle','none','LineWidth', 1);
 
 grid on

ax = gca;
set(ax, 'FontSize', 8); % 设置字体大小为14
set(ax, 'FontName', 'Times New Roman'); % 设置字体名称为Arial
xlim([500,20000]);
xlabel({'|T_A-T_r|/K','(a)'});
ylabel('Normalized Sensitivity');
hLegend=legend('Theory (Single-channel \phi=0)','Simulation (Single-channel \phi=0)','Theory (Ideal decorrelated φ_opt)','Simulation (4-phase averaged)','Location','best','NumColumns',2);
set(hLegend, 'FontSize', 7);
set(hLegend, 'ItemTokenSize', [10, 10]);

 subplot(2,1,2);
 plot(phase,enhance_the,'color',[60,109,180]./256,'LineStyle','-','LineWidth', 1);hold on
 plot(phase,enhance_simu,'color',[235,29,34]./256,'Marker','o','MarkerSize',2,'LineStyle','--','LineWidth', 1);hold on

 grid on

ax = gca;
set(ax, 'FontSize', 8); % 设置字体大小为14
set(ax, 'FontName', 'Times New Roman'); % 设置字体名称为Arial
xlim([500,20000]);
xlabel({'|T_A-T_r|/K','(b)'});
ylabel('Relative Sensitivity Enhancement/%');
hLegend=legend('Theory upper bound (T_d=2τ_c)','Simulation (T_d=2τ_c)','Location','best');
set(hLegend, 'FontSize', 7);

set(hLegend, 'ItemTokenSize', [10, 10]);
figure;
 plot(phase,enhance_the,'color',[60,109,180]./256,'LineStyle','-','LineWidth', 1);hold on
 plot(phase,enhance_simu,'color',[235,29,34]./256,'Marker','o','MarkerSize',2,'LineStyle','--','LineWidth', 1);hold on

 grid on

ax = gca;
set(ax, 'FontSize', 12); % 设置字体大小为14
set(ax, 'FontName', 'Times New Roman'); % 设置字体名称为Arial
xlim([500,20000]);
xlabel({'|T_A-T_r|/K'});
ylabel('Relative Sensitivity Enhancement/%');
hLegend=legend('Theory upper bound (T_d=2τ_c)','Simulation (T_d=2τ_c)','Location','best');
set(hLegend, 'FontSize', 12);
set(hLegend, 'ItemTokenSize', [10, 10]);
