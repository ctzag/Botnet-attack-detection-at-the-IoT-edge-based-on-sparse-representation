
clear;
clc;
close all

for MCruns = 1:6
    %% combo
    load(['E:\Christos_files\XRHSTOS\P U B L I C A T I O N S\CAMAD 2018\MATLAB code\SEMIoTICS UoC code\global_IoT_summit_2019 MATLAB code paper_AFTER acceptance\combo_FINAL_100_MCrun_' num2str(MCruns) '.mat'])

    % %     est_decision_OMP;  % [TruePositive_thres FalseNegative_thres TrueNegative_thres FalsePositive_thres]
    PPV_omp_100 = [];
    Sensitivity_omp_100 = [];
    Fscore_omp_100 = [];
    ACC_omp_100 = [];
    for pp = 1:8
        TruePositive_thres = est_decision_OMP(pp, 1);
        FalseNegative_thres = est_decision_OMP(pp, 2);
        TrueNegative_thres = est_decision_OMP(pp, 3);
        FalsePositive_thres = est_decision_OMP(pp, 4);
        
        PPV_omp_100 = [PPV_omp_100  TrueNegative_thres/(TrueNegative_thres + FalseNegative_thres)];
        Sensitivity_omp_100 = [Sensitivity_omp_100  TrueNegative_thres/(TrueNegative_thres + FalsePositive_thres)];
        Fscore_omp_100 = [Fscore_omp_100  ((2*TrueNegative_thres)/(2*TrueNegative_thres + FalseNegative_thres + FalsePositive_thres))];
        ACC_omp_100 = [ACC_omp_100  ((TrueNegative_thres + TruePositive_thres)/(TrueNegative_thres + FalsePositive_thres + FalseNegative_thres + TruePositive_thres))];
    end
    mean_PPV_omp_100 = mean(PPV_omp_100);
    mean_Sensitivity_omp_100 = mean(Sensitivity_omp_100);
    mean_Fscore_omp_100 = mean(Fscore_omp_100);
    mean_ACC_omp_100 = mean(ACC_omp_100);
    std_PPV_omp_100 = std(PPV_omp_100);
    std_Sensitivity_omp_100 = std(Sensitivity_omp_100);
    std_Fscore_omp_100 = std(Fscore_omp_100);
    std_ACC_omp_100 = std(ACC_omp_100);
    
    
    % %     est_decision_AE;  % [TruePositive_thres_AE FalseNegative_thres_AE TrueNegative_thres_AE FalsePositive_thres_AE]
    PPV_AE_100 = [];
    Sensitivity_AE_100 = [];
    Fscore_AE_100 = [];
    ACC_AE_100 = [];
    for pp = 1:8
        TruePositive_thres_AE = est_decision_AE(pp, 1);
        FalseNegative_thres_AE = est_decision_AE(pp, 2);
        TrueNegative_thres_AE = est_decision_AE(pp, 3);
        FalsePositive_thres_AE = est_decision_AE(pp, 4);
        
        PPV_AE_100 = [PPV_AE_100  TrueNegative_thres_AE/(TrueNegative_thres_AE + FalseNegative_thres_AE)];
        Sensitivity_AE_100 = [Sensitivity_AE_100  TrueNegative_thres_AE/(TrueNegative_thres_AE + FalsePositive_thres_AE)];
        Fscore_AE_100 = [Fscore_AE_100  ((2*TrueNegative_thres_AE)/(2*TrueNegative_thres_AE + FalseNegative_thres_AE + FalsePositive_thres_AE))];
        ACC_AE_100 = [ACC_AE_100  ((TrueNegative_thres_AE + TruePositive_thres_AE)/(TrueNegative_thres_AE + FalsePositive_thres_AE + FalseNegative_thres_AE + TruePositive_thres_AE))];
    end
    mean_PPV_AE_100 = mean(PPV_AE_100);
    mean_Sensitivity_AE_100 = mean(Sensitivity_AE_100);
    mean_Fscore_AE_100 = mean(Fscore_AE_100);
    mean_ACC_AE_100 = mean(ACC_AE_100);
    std_PPV_AE_100 = std(PPV_AE_100);
    std_Sensitivity_AE_100 = std(Sensitivity_AE_100);
    std_Fscore_AE_100 = std(Fscore_AE_100);
    std_ACC_AE_100 = std(ACC_AE_100);
    
    
    
    
% %     m_ompT_100 = mean(TPR_omp);  % mean: LOOCV TPR (for 8 IoT devices) for OMP
% %     s_ompT_100 = std(TPR_omp);  % standard deviation: LOOCV TPR (for 8 IoT devices) for OMP
% %     m_ompF_100 = mean(FPR_omp);  % mean: LOOCV FPR (for 8 IoT devices) for OMP
% %     s_ompF_100 = std(FPR_omp);  % standard deviation: LOOCV FPR (for 8 IoT devices) for OMP
% %     m_aeT_100 = mean(TPR_AE);  % mean: LOOCV TPR (for 8 IoT devices) for AE
% %     s_aeT_100 = std(TPR_AE);  % standard deviation: LOOCV TPR (for 8 IoT devices) for AE
% %     m_aeF_100 = mean(FPR_AE);  % mean: LOOCV FPR (for 8 IoT devices) for AE
% %     s_aeF_100 = std(FPR_AE);  % standard deviation: LOOCV FPR (for 8 IoT devices) for AE
% %     
% %     m_omp_precision_100 = mean(Precision_omp);  % mean: LOOCV precision (for 8 IoT devices) for OMP
% %     s_omp_precision_100 = std(Precision_omp);  % standard deviation: LOOCV precision (for 8 IoT devices) for OMP
% %     m_omp_recall_100 = mean(Recall_omp);  % mean: LOOCV recall (for 8 IoT devices) for OMP
% %     s_omp_recall_100 = std(Recall_omp);  % standard deviation: LOOCV recall (for 8 IoT devices) for OMP
% %     m_omp_Fscore_100 = mean(Fscore_omp);  % mean: LOOCV F-score (for 8 IoT devices) for OMP
% %     s_omp_Fscore_100 = std(Fscore_omp);  % standard deviation: LOOCV F-score (for 8 IoT devices) for OMP
% %     
% %     m_AE_precision_100 = mean(Precision_AE);  % mean: LOOCV precision (for 8 IoT devices) for AE
% %     s_AE_precision_100 = std(Precision_AE);  % standard deviation: LOOCV precision (for 8 IoT devices) for AE
% %     m_AE_recall_100 = mean(Recall_AE);  % mean: LOOCV recall (for 8 IoT devices) for AE
% %     s_AE_recall_100 = std(Recall_AE);  % standard deviation: LOOCV recall (for 8 IoT devices) for AE
% %     m_AE_Fscore_100 = mean(Fscore_AE);  % mean: LOOCV F-score (for 8 IoT devices) for AE
% %     s_AE_Fscore_100 = std(Fscore_AE);  % standard deviation: LOOCV F-score (for 8 IoT devices) for AE

    load(['E:\Christos_files\XRHSTOS\P U B L I C A T I O N S\CAMAD 2018\MATLAB code\SEMIoTICS UoC code\global_IoT_summit_2019 MATLAB code paper_AFTER acceptance\combo_FINAL_300_MCrun_' num2str(MCruns) '.mat'])
    m_ompT_300 = mean(TPR_omp);
    s_ompT_300 = std(TPR_omp);
    m_ompF_300 = mean(FPR_omp);
    s_ompF_300 = std(FPR_omp);
    m_aeT_300 = mean(TPR_AE);
    s_aeT_300 = std(TPR_AE);
    m_aeF_300 = mean(FPR_AE);
    s_aeF_300 = std(FPR_AE);

    load(['E:\Christos_files\XRHSTOS\P U B L I C A T I O N S\CAMAD 2018\MATLAB code\SEMIoTICS UoC code\global_IoT_summit_2019 MATLAB code paper_AFTER acceptance\combo_FINAL_500_MCrun_' num2str(MCruns) '.mat'])
    m_ompT_500 = mean(TPR_omp);
    s_ompT_500 = std(TPR_omp);
    m_ompF_500 = mean(FPR_omp);
    s_ompF_500 = std(FPR_omp);
    m_aeT_500 = mean(TPR_AE);
    s_aeT_500 = std(TPR_AE);
    m_aeF_500 = mean(FPR_AE);
    s_aeF_500 = std(FPR_AE);

    %%-------------------------------------------------------------------------
    a = [m_ompT_100,m_aeT_100;
    m_ompT_300,m_aeT_300;
    m_ompT_500,m_aeT_500];

    b = [s_ompT_100,s_aeT_100;
    s_ompT_300,s_aeT_300;
    s_ompT_500,s_aeT_500];
    ctrs = 1:3;
    data = a;
    figure(1)
    subplot(1,2,1)
    hBar = bar(ctrs, data);
    for k1 = 1:size(a,2)
        ctr(k1,:) = bsxfun(@plus, hBar(1).XData, [hBar(k1).XOffset]');
        ydt(k1,:) = hBar(k1).YData;
    end
    hold on
    errorbar(ctr, ydt, b', '*k')
    hold off
    hBar(1).FaceColor = [0.5843    0.8157    0.9882];
    hBar(2).FaceColor = [0.4660, 0.6740, 0.1880];
    xticks([1 2 3])
    xticklabels({'100','300','500'})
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
    % export_fig combo_TPR.pdf

    %%-------------------------------------------------------------------------
    a = [m_ompF_100,m_aeF_100;
    m_ompF_300,m_aeF_300;
    m_ompF_500,m_aeF_500];

    b = [s_ompF_100,s_aeF_100;
    s_ompF_300,s_aeF_300;
    s_ompF_500,s_aeF_500];
    ctrs = 1:3;
    data = a;
    subplot(1,2,2)
    hBar = bar(ctrs, data);
    for k1 = 1:size(a,2)
        ctr(k1,:) = bsxfun(@plus, hBar(1).XData, [hBar(k1).XOffset]');
        ydt(k1,:) = hBar(k1).YData;
    end
    hold on
    errorbar(ctr, ydt, b', '*k')
    hold off
    hBar(1).FaceColor = [0.5843    0.8157    0.9882];
    hBar(2).FaceColor = [0.4660, 0.6740, 0.1880];
    xticks([1 2 3])
    xticklabels({'100','300','500'})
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
    hsp = suptitle('Results for COMBO botnet attack');
    set(hsp,'FontSize',12)

    % print(gcf, '-dpdf', 'combo_FPR.pdf');
    % print(gcf, 'combo_FPR.pdf', '-dpdf', '-fillpage')
    export_fig combo_FINAL.pdf


    clear;
    clc;
    close all
    %% junk
    load('C:\Users\ctzag\Dropbox\CAMAD 2018\MATLAB code\SEMIoTICS UoC code\global_IoT_summit_2019 MATLAB code paper\junk_FINAL_100.mat')
    m_ompT_100 = mean(TPR_omp);
    s_ompT_100 = std(TPR_omp);
    m_ompF_100 = mean(FPR_omp);
    s_ompF_100 = std(FPR_omp);
    m_aeT_100 = mean(TPR_AE);
    s_aeT_100 = std(TPR_AE);
    m_aeF_100 = mean(FPR_AE);
    s_aeF_100 = std(FPR_AE);

    load('C:\Users\ctzag\Dropbox\CAMAD 2018\MATLAB code\SEMIoTICS UoC code\global_IoT_summit_2019 MATLAB code paper\junk_FINAL_300.mat')
    m_ompT_300 = mean(TPR_omp);
    s_ompT_300 = std(TPR_omp);
    m_ompF_300 = mean(FPR_omp);
    s_ompF_300 = std(FPR_omp);
    m_aeT_300 = mean(TPR_AE);
    s_aeT_300 = std(TPR_AE);
    m_aeF_300 = mean(FPR_AE);
    s_aeF_300 = std(FPR_AE);

    load('C:\Users\ctzag\Dropbox\CAMAD 2018\MATLAB code\SEMIoTICS UoC code\global_IoT_summit_2019 MATLAB code paper\junk_FINAL_500.mat')
    m_ompT_500 = mean(TPR_omp);
    s_ompT_500 = std(TPR_omp);
    m_ompF_500 = mean(FPR_omp);
    s_ompF_500 = std(FPR_omp);
    m_aeT_500 = mean(TPR_AE);
    s_aeT_500 = std(TPR_AE);
    m_aeF_500 = mean(FPR_AE);
    s_aeF_500 = std(FPR_AE);

    %%-------------------------------------------------------------------------
    a = [m_ompT_100,m_aeT_100;
    m_ompT_300,m_aeT_300;
    m_ompT_500,m_aeT_500];

    b = [s_ompT_100,s_aeT_100;
    s_ompT_300,s_aeT_300;
    s_ompT_500,s_aeT_500];
    ctrs = 1:3;
    data = a;
    figure(1)
    subplot(1,2,1)
    hBar = bar(ctrs, data);
    for k1 = 1:size(a,2)
        ctr(k1,:) = bsxfun(@plus, hBar(1).XData, [hBar(k1).XOffset]');
        ydt(k1,:) = hBar(k1).YData;
    end
    hold on
    errorbar(ctr, ydt, b', '*k')
    hold off
    hBar(1).FaceColor = [0.5843    0.8157    0.9882];
    hBar(2).FaceColor = [0.4660, 0.6740, 0.1880];
    xticks([1 2 3])
    xticklabels({'100','300','500'})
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
    % export_fig junk_TPR.pdf


    %%-------------------------------------------------------------------------
    a = [m_ompF_100,m_aeF_100;
    m_ompF_300,m_aeF_300;
    m_ompF_500,m_aeF_500];

    b = [s_ompF_100,s_aeF_100;
    s_ompF_300,s_aeF_300;
    s_ompF_500,s_aeF_500];
    ctrs = 1:3;
    data = a;
    subplot(1,2,2)
    hBar = bar(ctrs, data);
    for k1 = 1:size(a,2)
        ctr(k1,:) = bsxfun(@plus, hBar(1).XData, [hBar(k1).XOffset]');
        ydt(k1,:) = hBar(k1).YData;
    end
    hold on
    errorbar(ctr, ydt, b', '*k')
    hold off
    hBar(1).FaceColor = [0.5843    0.8157    0.9882];
    hBar(2).FaceColor = [0.4660, 0.6740, 0.1880];
    xticks([1 2 3])
    xticklabels({'100','300','500'})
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
    hsp = suptitle('Results for Junk botnet attack');
    set(hsp,'FontSize',12)

    % print(gcf, '-dpdf', 'junk_FPR.pdf');
    % print(gcf, 'junk_FPR.pdf', '-dpdf', '-fillpage')
    export_fig junk_FINAL.pdf


    clear;
    clc;
    close all
    %% scan
    load('C:\Users\ctzag\Dropbox\CAMAD 2018\MATLAB code\SEMIoTICS UoC code\global_IoT_summit_2019 MATLAB code paper\scan_FINAL_100.mat')
    m_ompT_100 = mean(TPR_omp);
    s_ompT_100 = std(TPR_omp);
    m_ompF_100 = mean(FPR_omp);
    s_ompF_100 = std(FPR_omp);
    m_aeT_100 = mean(TPR_AE);
    s_aeT_100 = std(TPR_AE);
    m_aeF_100 = mean(FPR_AE);
    s_aeF_100 = std(FPR_AE);

    load('C:\Users\ctzag\Dropbox\CAMAD 2018\MATLAB code\SEMIoTICS UoC code\global_IoT_summit_2019 MATLAB code paper\scan_FINAL_300.mat')
    m_ompT_300 = mean(TPR_omp);
    s_ompT_300 = std(TPR_omp);
    m_ompF_300 = mean(FPR_omp);
    s_ompF_300 = std(FPR_omp);
    m_aeT_300 = mean(TPR_AE);
    s_aeT_300 = std(TPR_AE);
    m_aeF_300 = mean(FPR_AE);
    s_aeF_300 = std(FPR_AE);

    load('C:\Users\ctzag\Dropbox\CAMAD 2018\MATLAB code\SEMIoTICS UoC code\global_IoT_summit_2019 MATLAB code paper\scan_FINAL_500.mat')
    m_ompT_500 = mean(TPR_omp);
    s_ompT_500 = std(TPR_omp);
    m_ompF_500 = mean(FPR_omp);
    s_ompF_500 = std(FPR_omp);
    m_aeT_500 = mean(TPR_AE);
    s_aeT_500 = std(TPR_AE);
    m_aeF_500 = mean(FPR_AE);
    s_aeF_500 = std(FPR_AE);


    %%-------------------------------------------------------------------------
    a = [m_ompT_100,m_aeT_100;
    m_ompT_300,m_aeT_300;
    m_ompT_500,m_aeT_500];

    b = [s_ompT_100,s_aeT_100;
    s_ompT_300,s_aeT_300;
    s_ompT_500,s_aeT_500];
    ctrs = 1:3;
    data = a;
    figure(1)
    subplot(1,2,1)
    hBar = bar(ctrs, data);
    for k1 = 1:size(a,2)
        ctr(k1,:) = bsxfun(@plus, hBar(1).XData, [hBar(k1).XOffset]');
        ydt(k1,:) = hBar(k1).YData;
    end
    hold on
    errorbar(ctr, ydt, b', '*k')
    hold off
    hBar(1).FaceColor = [0.5843    0.8157    0.9882];
    hBar(2).FaceColor = [0.4660, 0.6740, 0.1880];
    xticks([1 2 3])
    xticklabels({'100','300','500'})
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
    % export_fig scan_TPR.pdf


    %%-------------------------------------------------------------------------
    a = [m_ompF_100,m_aeF_100;
    m_ompF_300,m_aeF_300;
    m_ompF_500,m_aeF_500];

    b = [s_ompF_100,s_aeF_100;
    s_ompF_300,s_aeF_300;
    s_ompF_500,s_aeF_500];
    ctrs = 1:3;
    data = a;
    subplot(1,2,2)
    hBar = bar(ctrs, data);
    for k1 = 1:size(a,2)
        ctr(k1,:) = bsxfun(@plus, hBar(1).XData, [hBar(k1).XOffset]');
        ydt(k1,:) = hBar(k1).YData;
    end
    hold on
    errorbar(ctr, ydt, b', '*k')
    hold off
    hBar(1).FaceColor = [0.5843    0.8157    0.9882];
    hBar(2).FaceColor = [0.4660, 0.6740, 0.1880];
    xticks([1 2 3])
    xticklabels({'100','300','500'})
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
    hsp = suptitle('Results for Scan botnet attack');
    set(hsp,'FontSize',12)

    % print(gcf, '-dpdf', 'scan_FPR.pdf');
    % print(gcf, 'scan_FPR.pdf', '-dpdf', '-fillpage')
    export_fig scan_FINAL_.pdf
end




