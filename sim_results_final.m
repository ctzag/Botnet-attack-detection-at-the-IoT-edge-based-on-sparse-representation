
clear;
clc;
close all


%% combo
load('C:\Users\ctzag\Dropbox\CAMAD 2018\MATLAB code\SEMIoTICS UoC code\global_IoT_summit_2019 MATLAB code paper\combo_100.mat')
m_ompT_100 = mean(TPR_omp);
s_ompT_100 = std(TPR_omp);
m_ompF_100 = mean(FPR_omp);
s_ompF_100 = std(FPR_omp);
m_aeT_100 = mean(TPR_AE);
s_aeT_100 = std(TPR_AE);
m_aeF_100 = mean(FPR_AE);
s_aeF_100 = std(FPR_AE);

load('C:\Users\ctzag\Dropbox\CAMAD 2018\MATLAB code\SEMIoTICS UoC code\global_IoT_summit_2019 MATLAB code paper\combo_300.mat')
m_ompT_300 = mean(TPR_omp);
s_ompT_300 = std(TPR_omp);
m_ompF_300 = mean(FPR_omp);
s_ompF_300 = std(FPR_omp);
m_aeT_300 = mean(TPR_AE);
s_aeT_300 = std(TPR_AE);
m_aeF_300 = mean(FPR_AE);
s_aeF_300 = std(FPR_AE);

load('C:\Users\ctzag\Dropbox\CAMAD 2018\MATLAB code\SEMIoTICS UoC code\global_IoT_summit_2019 MATLAB code paper\combo_500.mat')
m_ompT_500 = mean(TPR_omp);
s_ompT_500 = std(TPR_omp);
m_ompF_500 = mean(FPR_omp);
s_ompF_500 = std(FPR_omp);
m_aeT_500 = mean(TPR_AE);
s_aeT_500 = std(TPR_AE);
m_aeF_500 = mean(FPR_AE);
s_aeF_500 = std(FPR_AE);

load('C:\Users\ctzag\Dropbox\CAMAD 2018\MATLAB code\SEMIoTICS UoC code\global_IoT_summit_2019 MATLAB code paper\combo_700.mat')
m_ompT_700 = mean(TPR_omp);
s_ompT_700 = std(TPR_omp);
m_ompF_700 = mean(FPR_omp);
s_ompF_700 = std(FPR_omp);
m_aeT_700 = mean(TPR_AE);
s_aeT_700 = std(TPR_AE);
m_aeF_700 = mean(FPR_AE);
s_aeF_700 = std(FPR_AE);


%%-------------------------------------------------------------------------
a = [m_ompT_100,m_aeT_100;
m_ompT_300,m_aeT_300;
m_ompT_500,m_aeT_500;
m_ompT_700,m_aeT_700];

b = [s_ompT_100,s_aeT_100;
s_ompT_300,s_aeT_300;
s_ompT_500,s_aeT_500;
s_ompT_700,s_aeT_700];
ctrs = 1:4;
data = a;
figure(1)
hBar = bar(ctrs, data);
for k1 = 1:size(a,2)
    ctr(k1,:) = bsxfun(@plus, hBar(1).XData, [hBar(k1).XOffset]');
    ydt(k1,:) = hBar(k1).YData;
end
hold on
errorbar(ctr, ydt, b', '*k')
hold off

hBar(1).FaceColor = 'w';
hBar(2).FaceColor = [0.75 0.75 0.75];


xticks([1 2 3 4])
xticklabels({'100','300','500','700'})
xx = get(gca,'XTickLabel');
set(gca,'XTickLabel',xx,'fontsize',11)

ylim([0 1.3])
yticks([0 0.2 0.4 0.6 0.8 1 1.3])
yticklabels({'0','0.2','0.4','0.6','0.8','1',''})
yy = get(gca,'YTickLabel');
set(gca,'YTickLabel',yy,'fontsize',11)

legend({'SR', 'AE'},'FontSize',12, 'location','northeast')
ylabel('TPR','fontsize',12)
xlabel('number of training instances','fontsize',12)
set(gcf, 'Color', 'w');

% print(gcf, '-dpdf', 'combo_TPR.pdf');
% print(gcf, 'combo_TPR.pdf', '-dpdf', '-fillpage')
export_fig combo_TPR.pdf


%%-------------------------------------------------------------------------
a = [m_ompF_100,m_aeF_100;
m_ompF_300,m_aeF_300;
m_ompF_500,m_aeF_500;
m_ompF_700,m_aeF_700];

b = [s_ompF_100,s_aeF_100;
s_ompF_300,s_aeF_300;
s_ompF_500,s_aeF_500;
s_ompF_700,s_aeF_700];
ctrs = 1:4;
data = a;
figure(2)
hBar = bar(ctrs, data);
for k1 = 1:size(a,2)
    ctr(k1,:) = bsxfun(@plus, hBar(1).XData, [hBar(k1).XOffset]');
    ydt(k1,:) = hBar(k1).YData;
end
hold on
errorbar(ctr, ydt, b', '*k')
hold off

hBar(1).FaceColor = 'w';
hBar(2).FaceColor = [0.75 0.75 0.75];

xticks([1 2 3 4])
xticklabels({'100','300','500','700'})
xx = get(gca,'XTickLabel');
set(gca,'XTickLabel',xx,'fontsize',11)

yticks([0 0.2 0.4 0.6 0.8 1 1.2])
yticklabels({'0','0.2','0.4','0.6','0.8','1',''})
yy = get(gca,'YTickLabel');
set(gca,'YTickLabel',yy,'fontsize',11)
ylim([0 1])

legend({'SR', 'AE'},'FontSize',12, 'location','northeast')
ylabel('FPR','fontsize',12)
xlabel('number of training instances','fontsize',12)
set(gcf, 'Color', 'w');

% print(gcf, '-dpdf', 'combo_FPR.pdf');
% print(gcf, 'combo_FPR.pdf', '-dpdf', '-fillpage')
export_fig combo_FPR.pdf


clear;
clc;
close all
%% junk
load('C:\Users\ctzag\Dropbox\CAMAD 2018\MATLAB code\SEMIoTICS UoC code\global_IoT_summit_2019 MATLAB code paper\junk_100.mat')
m_ompT_100 = mean(TPR_omp);
s_ompT_100 = std(TPR_omp);
m_ompF_100 = mean(FPR_omp);
s_ompF_100 = std(FPR_omp);
m_aeT_100 = mean(TPR_AE);
s_aeT_100 = std(TPR_AE);
m_aeF_100 = mean(FPR_AE);
s_aeF_100 = std(FPR_AE);

load('C:\Users\ctzag\Dropbox\CAMAD 2018\MATLAB code\SEMIoTICS UoC code\global_IoT_summit_2019 MATLAB code paper\junk_300.mat')
m_ompT_300 = mean(TPR_omp);
s_ompT_300 = std(TPR_omp);
m_ompF_300 = mean(FPR_omp);
s_ompF_300 = std(FPR_omp);
m_aeT_300 = mean(TPR_AE);
s_aeT_300 = std(TPR_AE);
m_aeF_300 = mean(FPR_AE);
s_aeF_300 = std(FPR_AE);

load('C:\Users\ctzag\Dropbox\CAMAD 2018\MATLAB code\SEMIoTICS UoC code\global_IoT_summit_2019 MATLAB code paper\junk_500.mat')
m_ompT_500 = mean(TPR_omp);
s_ompT_500 = std(TPR_omp);
m_ompF_500 = mean(FPR_omp);
s_ompF_500 = std(FPR_omp);
m_aeT_500 = mean(TPR_AE);
s_aeT_500 = std(TPR_AE);
m_aeF_500 = mean(FPR_AE);
s_aeF_500 = std(FPR_AE);

load('C:\Users\ctzag\Dropbox\CAMAD 2018\MATLAB code\SEMIoTICS UoC code\global_IoT_summit_2019 MATLAB code paper\junk_700.mat')
m_ompT_700 = mean(TPR_omp);
s_ompT_700 = std(TPR_omp);
m_ompF_700 = mean(FPR_omp);
s_ompF_700 = std(FPR_omp);
m_aeT_700 = mean(TPR_AE);
s_aeT_700 = std(TPR_AE);
m_aeF_700 = mean(FPR_AE);
s_aeF_700 = std(FPR_AE);


%%-------------------------------------------------------------------------
a = [m_ompT_100,m_aeT_100;
m_ompT_300,m_aeT_300;
m_ompT_500,m_aeT_500;
m_ompT_700,m_aeT_700];

b = [s_ompT_100,s_aeT_100;
s_ompT_300,s_aeT_300;
s_ompT_500,s_aeT_500;
s_ompT_700,s_aeT_700];
ctrs = 1:4;
data = a;
figure(1)
hBar = bar(ctrs, data);
for k1 = 1:size(a,2)
    ctr(k1,:) = bsxfun(@plus, hBar(1).XData, [hBar(k1).XOffset]');
    ydt(k1,:) = hBar(k1).YData;
end
hold on
errorbar(ctr, ydt, b', '*k')
hold off

hBar(1).FaceColor = 'w';
hBar(2).FaceColor = [0.75 0.75 0.75];


xticks([1 2 3 4])
xticklabels({'100','300','500','700'})
xx = get(gca,'XTickLabel');
set(gca,'XTickLabel',xx,'fontsize',11)

ylim([0 1.3])
yticks([0 0.2 0.4 0.6 0.8 1 1.3])
yticklabels({'0','0.2','0.4','0.6','0.8','1',''})
yy = get(gca,'YTickLabel');
set(gca,'YTickLabel',yy,'fontsize',11)

legend({'SR', 'AE'},'FontSize',12, 'location','northeast')
ylabel('TPR','fontsize',12)
xlabel('number of training instances','fontsize',12)
set(gcf, 'Color', 'w');

% print(gcf, '-dpdf', 'junk_TPR.pdf');
% print(gcf, 'junk_TPR.pdf', '-dpdf', '-fillpage')
export_fig junk_TPR.pdf


%%-------------------------------------------------------------------------
a = [m_ompF_100,m_aeF_100;
m_ompF_300,m_aeF_300;
m_ompF_500,m_aeF_500;
m_ompF_700,m_aeF_700];

b = [s_ompF_100,s_aeF_100;
s_ompF_300,s_aeF_300;
s_ompF_500,s_aeF_500;
s_ompF_700,s_aeF_700];
ctrs = 1:4;
data = a;
figure(2)
hBar = bar(ctrs, data);
for k1 = 1:size(a,2)
    ctr(k1,:) = bsxfun(@plus, hBar(1).XData, [hBar(k1).XOffset]');
    ydt(k1,:) = hBar(k1).YData;
end
hold on
errorbar(ctr, ydt, b', '*k')
hold off

hBar(1).FaceColor = 'w';
hBar(2).FaceColor = [0.75 0.75 0.75];

xticks([1 2 3 4])
xticklabels({'100','300','500','700'})
xx = get(gca,'XTickLabel');
set(gca,'XTickLabel',xx,'fontsize',11)

yticks([0 0.2 0.4 0.6 0.8 1 1.2])
yticklabels({'0','0.2','0.4','0.6','0.8','1',''})
yy = get(gca,'YTickLabel');
set(gca,'YTickLabel',yy,'fontsize',11)
ylim([0 1])

legend({'SR', 'AE'},'FontSize',12, 'location','northeast')
ylabel('FPR','fontsize',12)
xlabel('number of training instances','fontsize',12)
set(gcf, 'Color', 'w');

% print(gcf, '-dpdf', 'junk_FPR.pdf');
% print(gcf, 'junk_FPR.pdf', '-dpdf', '-fillpage')
export_fig junk_FPR.pdf



%% scan
load('C:\Users\ctzag\Dropbox\CAMAD 2018\MATLAB code\SEMIoTICS UoC code\global_IoT_summit_2019 MATLAB code paper\scan_100.mat')
m_ompT_100 = mean(TPR_omp);
s_ompT_100 = std(TPR_omp);
m_ompF_100 = mean(FPR_omp);
s_ompF_100 = std(FPR_omp);
m_aeT_100 = mean(TPR_AE);
s_aeT_100 = std(TPR_AE);
m_aeF_100 = mean(FPR_AE);
s_aeF_100 = std(FPR_AE);

load('C:\Users\ctzag\Dropbox\CAMAD 2018\MATLAB code\SEMIoTICS UoC code\global_IoT_summit_2019 MATLAB code paper\scan_300.mat')
m_ompT_300 = mean(TPR_omp);
s_ompT_300 = std(TPR_omp);
m_ompF_300 = mean(FPR_omp);
s_ompF_300 = std(FPR_omp);
m_aeT_300 = mean(TPR_AE);
s_aeT_300 = std(TPR_AE);
m_aeF_300 = mean(FPR_AE);
s_aeF_300 = std(FPR_AE);

load('C:\Users\ctzag\Dropbox\CAMAD 2018\MATLAB code\SEMIoTICS UoC code\global_IoT_summit_2019 MATLAB code paper\scan_500.mat')
m_ompT_500 = mean(TPR_omp);
s_ompT_500 = std(TPR_omp);
m_ompF_500 = mean(FPR_omp);
s_ompF_500 = std(FPR_omp);
m_aeT_500 = mean(TPR_AE);
s_aeT_500 = std(TPR_AE);
m_aeF_500 = mean(FPR_AE);
s_aeF_500 = std(FPR_AE);

load('C:\Users\ctzag\Dropbox\CAMAD 2018\MATLAB code\SEMIoTICS UoC code\global_IoT_summit_2019 MATLAB code paper\scan_700.mat')
m_ompT_700 = mean(TPR_omp);
s_ompT_700 = std(TPR_omp);
m_ompF_700 = mean(FPR_omp);
s_ompF_700 = std(FPR_omp);
m_aeT_700 = mean(TPR_AE);
s_aeT_700 = std(TPR_AE);
m_aeF_700 = mean(FPR_AE);
s_aeF_700 = std(FPR_AE);


%%-------------------------------------------------------------------------
a = [m_ompT_100,m_aeT_100;
m_ompT_300,m_aeT_300;
m_ompT_500,m_aeT_500;
m_ompT_700,m_aeT_700];

b = [s_ompT_100,s_aeT_100;
s_ompT_300,s_aeT_300;
s_ompT_500,s_aeT_500;
s_ompT_700,s_aeT_700];
ctrs = 1:4;
data = a;
figure(1)
hBar = bar(ctrs, data);
for k1 = 1:size(a,2)
    ctr(k1,:) = bsxfun(@plus, hBar(1).XData, [hBar(k1).XOffset]');
    ydt(k1,:) = hBar(k1).YData;
end
hold on
errorbar(ctr, ydt, b', '*k')
hold off

hBar(1).FaceColor = 'w';
hBar(2).FaceColor = [0.75 0.75 0.75];


xticks([1 2 3 4])
xticklabels({'100','300','500','700'})
xx = get(gca,'XTickLabel');
set(gca,'XTickLabel',xx,'fontsize',11)

ylim([0 1.3])
yticks([0 0.2 0.4 0.6 0.8 1 1.3])
yticklabels({'0','0.2','0.4','0.6','0.8','1',''})
yy = get(gca,'YTickLabel');
set(gca,'YTickLabel',yy,'fontsize',11)

legend({'SR', 'AE'},'FontSize',12, 'location','northeast')
ylabel('TPR','fontsize',12)
xlabel('number of training instances','fontsize',12)
set(gcf, 'Color', 'w');

% print(gcf, '-dpdf', 'scan_TPR.pdf');
% print(gcf, 'scan_TPR.pdf', '-dpdf', '-fillpage')
export_fig scan_TPR.pdf


%%-------------------------------------------------------------------------
a = [m_ompF_100,m_aeF_100;
m_ompF_300,m_aeF_300;
m_ompF_500,m_aeF_500;
m_ompF_700,m_aeF_700];

b = [s_ompF_100,s_aeF_100;
s_ompF_300,s_aeF_300;
s_ompF_500,s_aeF_500;
s_ompF_700,s_aeF_700];
ctrs = 1:4;
data = a;
figure(2)
hBar = bar(ctrs, data);
for k1 = 1:size(a,2)
    ctr(k1,:) = bsxfun(@plus, hBar(1).XData, [hBar(k1).XOffset]');
    ydt(k1,:) = hBar(k1).YData;
end
hold on
errorbar(ctr, ydt, b', '*k')
hold off

hBar(1).FaceColor = 'w';
hBar(2).FaceColor = [0.75 0.75 0.75];

xticks([1 2 3 4])
xticklabels({'100','300','500','700'})
xx = get(gca,'XTickLabel');
set(gca,'XTickLabel',xx,'fontsize',11)

yticks([0 0.2 0.4 0.6 0.8 1 1.2])
yticklabels({'0','0.2','0.4','0.6','0.8','1',''})
yy = get(gca,'YTickLabel');
set(gca,'YTickLabel',yy,'fontsize',11)
ylim([0 1])

legend({'SR', 'AE'},'FontSize',12, 'location','northeast')
ylabel('FPR','fontsize',12)
xlabel('number of training instances','fontsize',12)
set(gcf, 'Color', 'w');

% print(gcf, '-dpdf', 'scan_FPR.pdf');
% print(gcf, 'scan_FPR.pdf', '-dpdf', '-fillpage')
export_fig scan_FPR.pdf



%% tcp
load('C:\Users\ctzag\Dropbox\CAMAD 2018\MATLAB code\SEMIoTICS UoC code\global_IoT_summit_2019 MATLAB code paper\tcp_100.mat')
m_ompT_100 = mean(TPR_omp);
s_ompT_100 = std(TPR_omp);
m_ompF_100 = mean(FPR_omp);
s_ompF_100 = std(FPR_omp);
m_aeT_100 = mean(TPR_AE);
s_aeT_100 = std(TPR_AE);
m_aeF_100 = mean(FPR_AE);
s_aeF_100 = std(FPR_AE);

load('C:\Users\ctzag\Dropbox\CAMAD 2018\MATLAB code\SEMIoTICS UoC code\global_IoT_summit_2019 MATLAB code paper\tcp_300.mat')
m_ompT_300 = mean(TPR_omp);
s_ompT_300 = std(TPR_omp);
m_ompF_300 = mean(FPR_omp);
s_ompF_300 = std(FPR_omp);
m_aeT_300 = mean(TPR_AE);
s_aeT_300 = std(TPR_AE);
m_aeF_300 = mean(FPR_AE);
s_aeF_300 = std(FPR_AE);

load('C:\Users\ctzag\Dropbox\CAMAD 2018\MATLAB code\SEMIoTICS UoC code\global_IoT_summit_2019 MATLAB code paper\tcp_500.mat')
m_ompT_500 = mean(TPR_omp);
s_ompT_500 = std(TPR_omp);
m_ompF_500 = mean(FPR_omp);
s_ompF_500 = std(FPR_omp);
m_aeT_500 = mean(TPR_AE);
s_aeT_500 = std(TPR_AE);
m_aeF_500 = mean(FPR_AE);
s_aeF_500 = std(FPR_AE);

load('C:\Users\ctzag\Dropbox\CAMAD 2018\MATLAB code\SEMIoTICS UoC code\global_IoT_summit_2019 MATLAB code paper\tcp_700.mat')
m_ompT_700 = mean(TPR_omp);
s_ompT_700 = std(TPR_omp);
m_ompF_700 = mean(FPR_omp);
s_ompF_700 = std(FPR_omp);
m_aeT_700 = mean(TPR_AE);
s_aeT_700 = std(TPR_AE);
m_aeF_700 = mean(FPR_AE);
s_aeF_700 = std(FPR_AE);


%%-------------------------------------------------------------------------
a = [m_ompT_100,m_aeT_100;
m_ompT_300,m_aeT_300;
m_ompT_500,m_aeT_500;
m_ompT_700,m_aeT_700];

b = [s_ompT_100,s_aeT_100;
s_ompT_300,s_aeT_300;
s_ompT_500,s_aeT_500;
s_ompT_700,s_aeT_700];
ctrs = 1:4;
data = a;
figure(1)
hBar = bar(ctrs, data);
for k1 = 1:size(a,2)
    ctr(k1,:) = bsxfun(@plus, hBar(1).XData, [hBar(k1).XOffset]');
    ydt(k1,:) = hBar(k1).YData;
end
hold on
errorbar(ctr, ydt, b', '*k')
hold off

hBar(1).FaceColor = 'w';
hBar(2).FaceColor = [0.75 0.75 0.75];


xticks([1 2 3 4])
xticklabels({'100','300','500','700'})
xx = get(gca,'XTickLabel');
set(gca,'XTickLabel',xx,'fontsize',11)

ylim([0 1.3])
yticks([0 0.2 0.4 0.6 0.8 1 1.3])
yticklabels({'0','0.2','0.4','0.6','0.8','1',''})
yy = get(gca,'YTickLabel');
set(gca,'YTickLabel',yy,'fontsize',11)

legend({'SR', 'AE'},'FontSize',12, 'location','northeast')
ylabel('TPR','fontsize',12)
xlabel('number of training instances','fontsize',12)
set(gcf, 'Color', 'w');

% print(gcf, '-dpdf', 'tcp_TPR.pdf');
% print(gcf, 'tcp_TPR.pdf', '-dpdf', '-fillpage')
export_fig tcp_TPR.pdf


%%-------------------------------------------------------------------------
a = [m_ompF_100,m_aeF_100;
m_ompF_300,m_aeF_300;
m_ompF_500,m_aeF_500;
m_ompF_700,m_aeF_700];

b = [s_ompF_100,s_aeF_100;
s_ompF_300,s_aeF_300;
s_ompF_500,s_aeF_500;
s_ompF_700,s_aeF_700];
ctrs = 1:4;
data = a;
figure(2)
hBar = bar(ctrs, data);
for k1 = 1:size(a,2)
    ctr(k1,:) = bsxfun(@plus, hBar(1).XData, [hBar(k1).XOffset]');
    ydt(k1,:) = hBar(k1).YData;
end
hold on
errorbar(ctr, ydt, b', '*k')
hold off

hBar(1).FaceColor = 'w';
hBar(2).FaceColor = [0.75 0.75 0.75];

xticks([1 2 3 4])
xticklabels({'100','300','500','700'})
xx = get(gca,'XTickLabel');
set(gca,'XTickLabel',xx,'fontsize',11)

yticks([0 0.2 0.4 0.6 0.8 1 1.2])
yticklabels({'0','0.2','0.4','0.6','0.8','1',''})
yy = get(gca,'YTickLabel');
set(gca,'YTickLabel',yy,'fontsize',11)
ylim([0 1])

legend({'SR', 'AE'},'FontSize',12, 'location','northeast')
ylabel('FPR','fontsize',12)
xlabel('number of training instances','fontsize',12)
set(gcf, 'Color', 'w');

% print(gcf, '-dpdf', 'tcp_FPR.pdf');
% print(gcf, 'tcp_FPR.pdf', '-dpdf', '-fillpage')
export_fig tcp_FPR.pdf



