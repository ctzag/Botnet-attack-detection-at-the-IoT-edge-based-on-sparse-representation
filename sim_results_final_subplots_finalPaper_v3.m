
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
    

    load(['E:\Christos_files\XRHSTOS\P U B L I C A T I O N S\CAMAD 2018\MATLAB code\SEMIoTICS UoC code\global_IoT_summit_2019 MATLAB code paper_AFTER acceptance\combo_FINAL_300_MCrun_' num2str(MCruns) '.mat'])
    % %     est_decision_OMP;  % [TruePositive_thres FalseNegative_thres TrueNegative_thres FalsePositive_thres]
    PPV_omp_300 = [];
    Sensitivity_omp_300 = [];
    Fscore_omp_300 = [];
    ACC_omp_300 = [];
    for pp = 1:8
        TruePositive_thres = est_decision_OMP(pp, 1);
        FalseNegative_thres = est_decision_OMP(pp, 2);
        TrueNegative_thres = est_decision_OMP(pp, 3);
        FalsePositive_thres = est_decision_OMP(pp, 4);
        
        PPV_omp_300 = [PPV_omp_300  TrueNegative_thres/(TrueNegative_thres + FalseNegative_thres)];
        Sensitivity_omp_300 = [Sensitivity_omp_300  TrueNegative_thres/(TrueNegative_thres + FalsePositive_thres)];
        Fscore_omp_300 = [Fscore_omp_300  ((2*TrueNegative_thres)/(2*TrueNegative_thres + FalseNegative_thres + FalsePositive_thres))];
        ACC_omp_300 = [ACC_omp_300  ((TrueNegative_thres + TruePositive_thres)/(TrueNegative_thres + FalsePositive_thres + FalseNegative_thres + TruePositive_thres))];
    end
    mean_PPV_omp_300 = mean(PPV_omp_300);
    mean_Sensitivity_omp_300 = mean(Sensitivity_omp_300);
    mean_Fscore_omp_300 = mean(Fscore_omp_300);
    mean_ACC_omp_300 = mean(ACC_omp_300);
    std_PPV_omp_300 = std(PPV_omp_300);
    std_Sensitivity_omp_300 = std(Sensitivity_omp_300);
    std_Fscore_omp_300 = std(Fscore_omp_300);
    std_ACC_omp_300 = std(ACC_omp_300);
    
    
    % %     est_decision_AE;  % [TruePositive_thres_AE FalseNegative_thres_AE TrueNegative_thres_AE FalsePositive_thres_AE]
    PPV_AE_300 = [];
    Sensitivity_AE_300 = [];
    Fscore_AE_300 = [];
    ACC_AE_300 = [];
    for pp = 1:8
        TruePositive_thres_AE = est_decision_AE(pp, 1);
        FalseNegative_thres_AE = est_decision_AE(pp, 2);
        TrueNegative_thres_AE = est_decision_AE(pp, 3);
        FalsePositive_thres_AE = est_decision_AE(pp, 4);
        
        PPV_AE_300 = [PPV_AE_300  TrueNegative_thres_AE/(TrueNegative_thres_AE + FalseNegative_thres_AE)];
        Sensitivity_AE_300 = [Sensitivity_AE_300  TrueNegative_thres_AE/(TrueNegative_thres_AE + FalsePositive_thres_AE)];
        Fscore_AE_300 = [Fscore_AE_300  ((2*TrueNegative_thres_AE)/(2*TrueNegative_thres_AE + FalseNegative_thres_AE + FalsePositive_thres_AE))];
        ACC_AE_300 = [ACC_AE_300  ((TrueNegative_thres_AE + TruePositive_thres_AE)/(TrueNegative_thres_AE + FalsePositive_thres_AE + FalseNegative_thres_AE + TruePositive_thres_AE))];
    end
    mean_PPV_AE_300 = mean(PPV_AE_300);
    mean_Sensitivity_AE_300 = mean(Sensitivity_AE_300);
    mean_Fscore_AE_300 = mean(Fscore_AE_300);
    mean_ACC_AE_300 = mean(ACC_AE_300);
    std_PPV_AE_300 = std(PPV_AE_300);
    std_Sensitivity_AE_300 = std(Sensitivity_AE_300);
    std_Fscore_AE_300 = std(Fscore_AE_300);
    std_ACC_AE_300 = std(ACC_AE_300);
    

    load(['E:\Christos_files\XRHSTOS\P U B L I C A T I O N S\CAMAD 2018\MATLAB code\SEMIoTICS UoC code\global_IoT_summit_2019 MATLAB code paper_AFTER acceptance\combo_FINAL_500_MCrun_' num2str(MCruns) '.mat'])
    % %     est_decision_OMP;  % [TruePositive_thres FalseNegative_thres TrueNegative_thres FalsePositive_thres]
    PPV_omp_500 = [];
    Sensitivity_omp_500 = [];
    Fscore_omp_500 = [];
    ACC_omp_500 = [];
    for pp = 1:8
        TruePositive_thres = est_decision_OMP(pp, 1);
        FalseNegative_thres = est_decision_OMP(pp, 2);
        TrueNegative_thres = est_decision_OMP(pp, 3);
        FalsePositive_thres = est_decision_OMP(pp, 4);
        
        PPV_omp_500 = [PPV_omp_500  TrueNegative_thres/(TrueNegative_thres + FalseNegative_thres)];
        Sensitivity_omp_500 = [Sensitivity_omp_500  TrueNegative_thres/(TrueNegative_thres + FalsePositive_thres)];
        Fscore_omp_500 = [Fscore_omp_500  ((2*TrueNegative_thres)/(2*TrueNegative_thres + FalseNegative_thres + FalsePositive_thres))];
        ACC_omp_500 = [ACC_omp_500  ((TrueNegative_thres + TruePositive_thres)/(TrueNegative_thres + FalsePositive_thres + FalseNegative_thres + TruePositive_thres))];
    end
    mean_PPV_omp_500 = mean(PPV_omp_500);
    mean_Sensitivity_omp_500 = mean(Sensitivity_omp_500);
    mean_Fscore_omp_500 = mean(Fscore_omp_500);
    mean_ACC_omp_500 = mean(ACC_omp_500);
    std_PPV_omp_500 = std(PPV_omp_500);
    std_Sensitivity_omp_500 = std(Sensitivity_omp_500);
    std_Fscore_omp_500 = std(Fscore_omp_500);
    std_ACC_omp_500 = std(ACC_omp_500);
    
    
    % %     est_decision_AE;  % [TruePositive_thres_AE FalseNegative_thres_AE TrueNegative_thres_AE FalsePositive_thres_AE]
    PPV_AE_500 = [];
    Sensitivity_AE_500 = [];
    Fscore_AE_500 = [];
    ACC_AE_500 = [];
    for pp = 1:8
        TruePositive_thres_AE = est_decision_AE(pp, 1);
        FalseNegative_thres_AE = est_decision_AE(pp, 2);
        TrueNegative_thres_AE = est_decision_AE(pp, 3);
        FalsePositive_thres_AE = est_decision_AE(pp, 4);
        
        PPV_AE_500 = [PPV_AE_500  TrueNegative_thres_AE/(TrueNegative_thres_AE + FalseNegative_thres_AE)];
        Sensitivity_AE_500 = [Sensitivity_AE_500  TrueNegative_thres_AE/(TrueNegative_thres_AE + FalsePositive_thres_AE)];
        Fscore_AE_500 = [Fscore_AE_500  ((2*TrueNegative_thres_AE)/(2*TrueNegative_thres_AE + FalseNegative_thres_AE + FalsePositive_thres_AE))];
        ACC_AE_500 = [ACC_AE_500  ((TrueNegative_thres_AE + TruePositive_thres_AE)/(TrueNegative_thres_AE + FalsePositive_thres_AE + FalseNegative_thres_AE + TruePositive_thres_AE))];
    end
    mean_PPV_AE_500 = mean(PPV_AE_500);
    mean_Sensitivity_AE_500 = mean(Sensitivity_AE_500);
    mean_Fscore_AE_500 = mean(Fscore_AE_500);
    mean_ACC_AE_500 = mean(ACC_AE_500);
    std_PPV_AE_500 = std(PPV_AE_500);
    std_Sensitivity_AE_500 = std(Sensitivity_AE_500);
    std_Fscore_AE_500 = std(Fscore_AE_500);
    std_ACC_AE_500 = std(ACC_AE_500);

    
    
    %%-------------------------------------------------------------------------
    a = [mean_PPV_omp_100, mean_PPV_AE_100, mean_PPV_omp_300, mean_PPV_AE_300, mean_PPV_omp_500, mean_PPV_AE_500;
        mean_Sensitivity_omp_100, mean_Sensitivity_AE_100, mean_Sensitivity_omp_300, mean_Sensitivity_AE_300, mean_Sensitivity_omp_500, mean_Sensitivity_AE_500;
        mean_Fscore_omp_100, mean_Fscore_AE_100, mean_Fscore_omp_300, mean_Fscore_AE_300, mean_Fscore_omp_500, mean_Fscore_AE_500;
        mean_ACC_omp_100, mean_ACC_AE_100, mean_ACC_omp_300, mean_ACC_AE_300, mean_ACC_omp_500, mean_ACC_AE_500];

    b = [std_PPV_omp_100, std_PPV_AE_100, std_PPV_omp_300, std_PPV_AE_300, std_PPV_omp_500, std_PPV_AE_500;
        std_Sensitivity_omp_100, std_Sensitivity_AE_100, std_Sensitivity_omp_300, std_Sensitivity_AE_300, std_Sensitivity_omp_500, std_Sensitivity_AE_500;
        std_Fscore_omp_100, std_Fscore_AE_100, std_Fscore_omp_300, std_Fscore_AE_300, std_Fscore_omp_500, std_Fscore_AE_500;
        std_ACC_omp_100, std_ACC_AE_100, std_ACC_omp_300, std_ACC_AE_300, std_ACC_omp_500, std_ACC_AE_500];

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
    xticks([1 2 3 4])
    xticklabels({'PPV','Sensitivity','F1-score','ACC'})
    xx = get(gca,'XTickLabel');
    set(gca,'XTickLabel',xx,'fontsize',11)
    ylim([0 1.05])
    yticks([0 0.2 0.4 0.6 0.8 1 1.05])
    yticklabels({'0','0.2','0.4','0.6','0.8','1',''})
    yy = get(gca,'YTickLabel');
    set(gca,'YTickLabel',yy,'fontsize',11)
    legend({'SR_{100}', 'AE_{100}', 'SR_{300}', 'AE_{300}', 'SR_{500}', 'AE_{500}'},'FontSize',12, 'location','northeastoutside')
    ylabel('Value','fontsize',12)
%     xlabel('number of training instances','fontsize',12)
    set(gcf, 'Color', 'w');

    % print(gcf, '-dpdf', 'combo_TPR.pdf');
    % print(gcf, 'combo_TPR.pdf', '-dpdf', '-fillpage')
    % export_fig combo_TPR.pdf

    % print(gcf, '-dpdf', 'combo_FPR.pdf');
    % print(gcf, 'combo_FPR.pdf', '-dpdf', '-fillpage')
    export_fig combo_FINAL_all_Metrics.pdf


    clear;
    clc;
    close all
    %% junk
    load(['E:\Christos_files\XRHSTOS\P U B L I C A T I O N S\CAMAD 2018\MATLAB code\SEMIoTICS UoC code\global_IoT_summit_2019 MATLAB code paper_AFTER acceptance\junk_FINAL_100_MCrun_' num2str(MCruns) '.mat'])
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
    

    load(['E:\Christos_files\XRHSTOS\P U B L I C A T I O N S\CAMAD 2018\MATLAB code\SEMIoTICS UoC code\global_IoT_summit_2019 MATLAB code paper_AFTER acceptance\junk_FINAL_300_MCrun_' num2str(MCruns) '.mat'])
    % %     est_decision_OMP;  % [TruePositive_thres FalseNegative_thres TrueNegative_thres FalsePositive_thres]
    PPV_omp_300 = [];
    Sensitivity_omp_300 = [];
    Fscore_omp_300 = [];
    ACC_omp_300 = [];
    for pp = 1:8
        TruePositive_thres = est_decision_OMP(pp, 1);
        FalseNegative_thres = est_decision_OMP(pp, 2);
        TrueNegative_thres = est_decision_OMP(pp, 3);
        FalsePositive_thres = est_decision_OMP(pp, 4);
        
        PPV_omp_300 = [PPV_omp_300  TrueNegative_thres/(TrueNegative_thres + FalseNegative_thres)];
        Sensitivity_omp_300 = [Sensitivity_omp_300  TrueNegative_thres/(TrueNegative_thres + FalsePositive_thres)];
        Fscore_omp_300 = [Fscore_omp_300  ((2*TrueNegative_thres)/(2*TrueNegative_thres + FalseNegative_thres + FalsePositive_thres))];
        ACC_omp_300 = [ACC_omp_300  ((TrueNegative_thres + TruePositive_thres)/(TrueNegative_thres + FalsePositive_thres + FalseNegative_thres + TruePositive_thres))];
    end
    mean_PPV_omp_300 = mean(PPV_omp_300);
    mean_Sensitivity_omp_300 = mean(Sensitivity_omp_300);
    mean_Fscore_omp_300 = mean(Fscore_omp_300);
    mean_ACC_omp_300 = mean(ACC_omp_300);
    std_PPV_omp_300 = std(PPV_omp_300);
    std_Sensitivity_omp_300 = std(Sensitivity_omp_300);
    std_Fscore_omp_300 = std(Fscore_omp_300);
    std_ACC_omp_300 = std(ACC_omp_300);
    
    
    % %     est_decision_AE;  % [TruePositive_thres_AE FalseNegative_thres_AE TrueNegative_thres_AE FalsePositive_thres_AE]
    PPV_AE_300 = [];
    Sensitivity_AE_300 = [];
    Fscore_AE_300 = [];
    ACC_AE_300 = [];
    for pp = 1:8
        TruePositive_thres_AE = est_decision_AE(pp, 1);
        FalseNegative_thres_AE = est_decision_AE(pp, 2);
        TrueNegative_thres_AE = est_decision_AE(pp, 3);
        FalsePositive_thres_AE = est_decision_AE(pp, 4);
        
        PPV_AE_300 = [PPV_AE_300  TrueNegative_thres_AE/(TrueNegative_thres_AE + FalseNegative_thres_AE)];
        Sensitivity_AE_300 = [Sensitivity_AE_300  TrueNegative_thres_AE/(TrueNegative_thres_AE + FalsePositive_thres_AE)];
        Fscore_AE_300 = [Fscore_AE_300  ((2*TrueNegative_thres_AE)/(2*TrueNegative_thres_AE + FalseNegative_thres_AE + FalsePositive_thres_AE))];
        ACC_AE_300 = [ACC_AE_300  ((TrueNegative_thres_AE + TruePositive_thres_AE)/(TrueNegative_thres_AE + FalsePositive_thres_AE + FalseNegative_thres_AE + TruePositive_thres_AE))];
    end
    mean_PPV_AE_300 = mean(PPV_AE_300);
    mean_Sensitivity_AE_300 = mean(Sensitivity_AE_300);
    mean_Fscore_AE_300 = mean(Fscore_AE_300);
    mean_ACC_AE_300 = mean(ACC_AE_300);
    std_PPV_AE_300 = std(PPV_AE_300);
    std_Sensitivity_AE_300 = std(Sensitivity_AE_300);
    std_Fscore_AE_300 = std(Fscore_AE_300);
    std_ACC_AE_300 = std(ACC_AE_300);
    

    load(['E:\Christos_files\XRHSTOS\P U B L I C A T I O N S\CAMAD 2018\MATLAB code\SEMIoTICS UoC code\global_IoT_summit_2019 MATLAB code paper_AFTER acceptance\junk_FINAL_500_MCrun_' num2str(MCruns) '.mat'])
    % %     est_decision_OMP;  % [TruePositive_thres FalseNegative_thres TrueNegative_thres FalsePositive_thres]
    PPV_omp_500 = [];
    Sensitivity_omp_500 = [];
    Fscore_omp_500 = [];
    ACC_omp_500 = [];
    for pp = 1:8
        TruePositive_thres = est_decision_OMP(pp, 1);
        FalseNegative_thres = est_decision_OMP(pp, 2);
        TrueNegative_thres = est_decision_OMP(pp, 3);
        FalsePositive_thres = est_decision_OMP(pp, 4);
        
        PPV_omp_500 = [PPV_omp_500  TrueNegative_thres/(TrueNegative_thres + FalseNegative_thres)];
        Sensitivity_omp_500 = [Sensitivity_omp_500  TrueNegative_thres/(TrueNegative_thres + FalsePositive_thres)];
        Fscore_omp_500 = [Fscore_omp_500  ((2*TrueNegative_thres)/(2*TrueNegative_thres + FalseNegative_thres + FalsePositive_thres))];
        ACC_omp_500 = [ACC_omp_500  ((TrueNegative_thres + TruePositive_thres)/(TrueNegative_thres + FalsePositive_thres + FalseNegative_thres + TruePositive_thres))];
    end
    mean_PPV_omp_500 = mean(PPV_omp_500);
    mean_Sensitivity_omp_500 = mean(Sensitivity_omp_500);
    mean_Fscore_omp_500 = mean(Fscore_omp_500);
    mean_ACC_omp_500 = mean(ACC_omp_500);
    std_PPV_omp_500 = std(PPV_omp_500);
    std_Sensitivity_omp_500 = std(Sensitivity_omp_500);
    std_Fscore_omp_500 = std(Fscore_omp_500);
    std_ACC_omp_500 = std(ACC_omp_500);
    
    
    % %     est_decision_AE;  % [TruePositive_thres_AE FalseNegative_thres_AE TrueNegative_thres_AE FalsePositive_thres_AE]
    PPV_AE_500 = [];
    Sensitivity_AE_500 = [];
    Fscore_AE_500 = [];
    ACC_AE_500 = [];
    for pp = 1:8
        TruePositive_thres_AE = est_decision_AE(pp, 1);
        FalseNegative_thres_AE = est_decision_AE(pp, 2);
        TrueNegative_thres_AE = est_decision_AE(pp, 3);
        FalsePositive_thres_AE = est_decision_AE(pp, 4);
        
        PPV_AE_500 = [PPV_AE_500  TrueNegative_thres_AE/(TrueNegative_thres_AE + FalseNegative_thres_AE)];
        Sensitivity_AE_500 = [Sensitivity_AE_500  TrueNegative_thres_AE/(TrueNegative_thres_AE + FalsePositive_thres_AE)];
        Fscore_AE_500 = [Fscore_AE_500  ((2*TrueNegative_thres_AE)/(2*TrueNegative_thres_AE + FalseNegative_thres_AE + FalsePositive_thres_AE))];
        ACC_AE_500 = [ACC_AE_500  ((TrueNegative_thres_AE + TruePositive_thres_AE)/(TrueNegative_thres_AE + FalsePositive_thres_AE + FalseNegative_thres_AE + TruePositive_thres_AE))];
    end
    mean_PPV_AE_500 = mean(PPV_AE_500);
    mean_Sensitivity_AE_500 = mean(Sensitivity_AE_500);
    mean_Fscore_AE_500 = mean(Fscore_AE_500);
    mean_ACC_AE_500 = mean(ACC_AE_500);
    std_PPV_AE_500 = std(PPV_AE_500);
    std_Sensitivity_AE_500 = std(Sensitivity_AE_500);
    std_Fscore_AE_500 = std(Fscore_AE_500);
    std_ACC_AE_500 = std(ACC_AE_500);

    
    
    %%-------------------------------------------------------------------------
    a = [mean_PPV_omp_100, mean_PPV_AE_100, mean_PPV_omp_300, mean_PPV_AE_300, mean_PPV_omp_500, mean_PPV_AE_500;
        mean_Sensitivity_omp_100, mean_Sensitivity_AE_100, mean_Sensitivity_omp_300, mean_Sensitivity_AE_300, mean_Sensitivity_omp_500, mean_Sensitivity_AE_500;
        mean_Fscore_omp_100, mean_Fscore_AE_100, mean_Fscore_omp_300, mean_Fscore_AE_300, mean_Fscore_omp_500, mean_Fscore_AE_500;
        mean_ACC_omp_100, mean_ACC_AE_100, mean_ACC_omp_300, mean_ACC_AE_300, mean_ACC_omp_500, mean_ACC_AE_500];

    b = [std_PPV_omp_100, std_PPV_AE_100, std_PPV_omp_300, std_PPV_AE_300, std_PPV_omp_500, std_PPV_AE_500;
        std_Sensitivity_omp_100, std_Sensitivity_AE_100, std_Sensitivity_omp_300, std_Sensitivity_AE_300, std_Sensitivity_omp_500, std_Sensitivity_AE_500;
        std_Fscore_omp_100, std_Fscore_AE_100, std_Fscore_omp_300, std_Fscore_AE_300, std_Fscore_omp_500, std_Fscore_AE_500;
        std_ACC_omp_100, std_ACC_AE_100, std_ACC_omp_300, std_ACC_AE_300, std_ACC_omp_500, std_ACC_AE_500];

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
    xticks([1 2 3 4])
    xticklabels({'PPV','Sensitivity','F1-score','ACC'})
    xx = get(gca,'XTickLabel');
    set(gca,'XTickLabel',xx,'fontsize',11)
    ylim([0 1.05])
    yticks([0 0.2 0.4 0.6 0.8 1 1.05])
    yticklabels({'0','0.2','0.4','0.6','0.8','1',''})
    yy = get(gca,'YTickLabel');
    set(gca,'YTickLabel',yy,'fontsize',11)
    legend({'SR_{100}', 'AE_{100}', 'SR_{300}', 'AE_{300}', 'SR_{500}', 'AE_{500}'},'FontSize',12, 'location','northeastoutside')
    ylabel('Value','fontsize',12)
%     xlabel('number of training instances','fontsize',12)
    set(gcf, 'Color', 'w');

    % print(gcf, '-dpdf', 'combo_TPR.pdf');
    % print(gcf, 'combo_TPR.pdf', '-dpdf', '-fillpage')
    % export_fig combo_TPR.pdf

    % print(gcf, '-dpdf', 'combo_FPR.pdf');
    % print(gcf, 'combo_FPR.pdf', '-dpdf', '-fillpage')
    export_fig junk_FINAL_all_Metrics.pdf


    clear;
    clc;
    close all
    %% scan
    load(['E:\Christos_files\XRHSTOS\P U B L I C A T I O N S\CAMAD 2018\MATLAB code\SEMIoTICS UoC code\global_IoT_summit_2019 MATLAB code paper_AFTER acceptance\scan_FINAL_100_MCrun_' num2str(MCruns) '.mat'])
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
    

    load(['E:\Christos_files\XRHSTOS\P U B L I C A T I O N S\CAMAD 2018\MATLAB code\SEMIoTICS UoC code\global_IoT_summit_2019 MATLAB code paper_AFTER acceptance\scan_FINAL_300_MCrun_' num2str(MCruns) '.mat'])
    % %     est_decision_OMP;  % [TruePositive_thres FalseNegative_thres TrueNegative_thres FalsePositive_thres]
    PPV_omp_300 = [];
    Sensitivity_omp_300 = [];
    Fscore_omp_300 = [];
    ACC_omp_300 = [];
    for pp = 1:8
        TruePositive_thres = est_decision_OMP(pp, 1);
        FalseNegative_thres = est_decision_OMP(pp, 2);
        TrueNegative_thres = est_decision_OMP(pp, 3);
        FalsePositive_thres = est_decision_OMP(pp, 4);
        
        PPV_omp_300 = [PPV_omp_300  TrueNegative_thres/(TrueNegative_thres + FalseNegative_thres)];
        Sensitivity_omp_300 = [Sensitivity_omp_300  TrueNegative_thres/(TrueNegative_thres + FalsePositive_thres)];
        Fscore_omp_300 = [Fscore_omp_300  ((2*TrueNegative_thres)/(2*TrueNegative_thres + FalseNegative_thres + FalsePositive_thres))];
        ACC_omp_300 = [ACC_omp_300  ((TrueNegative_thres + TruePositive_thres)/(TrueNegative_thres + FalsePositive_thres + FalseNegative_thres + TruePositive_thres))];
    end
    mean_PPV_omp_300 = mean(PPV_omp_300);
    mean_Sensitivity_omp_300 = mean(Sensitivity_omp_300);
    mean_Fscore_omp_300 = mean(Fscore_omp_300);
    mean_ACC_omp_300 = mean(ACC_omp_300);
    std_PPV_omp_300 = std(PPV_omp_300);
    std_Sensitivity_omp_300 = std(Sensitivity_omp_300);
    std_Fscore_omp_300 = std(Fscore_omp_300);
    std_ACC_omp_300 = std(ACC_omp_300);
    
    
    % %     est_decision_AE;  % [TruePositive_thres_AE FalseNegative_thres_AE TrueNegative_thres_AE FalsePositive_thres_AE]
    PPV_AE_300 = [];
    Sensitivity_AE_300 = [];
    Fscore_AE_300 = [];
    ACC_AE_300 = [];
    for pp = 1:8
        TruePositive_thres_AE = est_decision_AE(pp, 1);
        FalseNegative_thres_AE = est_decision_AE(pp, 2);
        TrueNegative_thres_AE = est_decision_AE(pp, 3);
        FalsePositive_thres_AE = est_decision_AE(pp, 4);
        
        PPV_AE_300 = [PPV_AE_300  TrueNegative_thres_AE/(TrueNegative_thres_AE + FalseNegative_thres_AE)];
        Sensitivity_AE_300 = [Sensitivity_AE_300  TrueNegative_thres_AE/(TrueNegative_thres_AE + FalsePositive_thres_AE)];
        Fscore_AE_300 = [Fscore_AE_300  ((2*TrueNegative_thres_AE)/(2*TrueNegative_thres_AE + FalseNegative_thres_AE + FalsePositive_thres_AE))];
        ACC_AE_300 = [ACC_AE_300  ((TrueNegative_thres_AE + TruePositive_thres_AE)/(TrueNegative_thres_AE + FalsePositive_thres_AE + FalseNegative_thres_AE + TruePositive_thres_AE))];
    end
    mean_PPV_AE_300 = mean(PPV_AE_300);
    mean_Sensitivity_AE_300 = mean(Sensitivity_AE_300);
    mean_Fscore_AE_300 = mean(Fscore_AE_300);
    mean_ACC_AE_300 = mean(ACC_AE_300);
    std_PPV_AE_300 = std(PPV_AE_300);
    std_Sensitivity_AE_300 = std(Sensitivity_AE_300);
    std_Fscore_AE_300 = std(Fscore_AE_300);
    std_ACC_AE_300 = std(ACC_AE_300);
    

    load(['E:\Christos_files\XRHSTOS\P U B L I C A T I O N S\CAMAD 2018\MATLAB code\SEMIoTICS UoC code\global_IoT_summit_2019 MATLAB code paper_AFTER acceptance\scan_FINAL_500_MCrun_' num2str(MCruns) '.mat'])
    % %     est_decision_OMP;  % [TruePositive_thres FalseNegative_thres TrueNegative_thres FalsePositive_thres]
    PPV_omp_500 = [];
    Sensitivity_omp_500 = [];
    Fscore_omp_500 = [];
    ACC_omp_500 = [];
    for pp = 1:8
        TruePositive_thres = est_decision_OMP(pp, 1);
        FalseNegative_thres = est_decision_OMP(pp, 2);
        TrueNegative_thres = est_decision_OMP(pp, 3);
        FalsePositive_thres = est_decision_OMP(pp, 4);
        
        PPV_omp_500 = [PPV_omp_500  TrueNegative_thres/(TrueNegative_thres + FalseNegative_thres)];
        Sensitivity_omp_500 = [Sensitivity_omp_500  TrueNegative_thres/(TrueNegative_thres + FalsePositive_thres)];
        Fscore_omp_500 = [Fscore_omp_500  ((2*TrueNegative_thres)/(2*TrueNegative_thres + FalseNegative_thres + FalsePositive_thres))];
        ACC_omp_500 = [ACC_omp_500  ((TrueNegative_thres + TruePositive_thres)/(TrueNegative_thres + FalsePositive_thres + FalseNegative_thres + TruePositive_thres))];
    end
    mean_PPV_omp_500 = mean(PPV_omp_500);
    mean_Sensitivity_omp_500 = mean(Sensitivity_omp_500);
    mean_Fscore_omp_500 = mean(Fscore_omp_500);
    mean_ACC_omp_500 = mean(ACC_omp_500);
    std_PPV_omp_500 = std(PPV_omp_500);
    std_Sensitivity_omp_500 = std(Sensitivity_omp_500);
    std_Fscore_omp_500 = std(Fscore_omp_500);
    std_ACC_omp_500 = std(ACC_omp_500);
    
    
    % %     est_decision_AE;  % [TruePositive_thres_AE FalseNegative_thres_AE TrueNegative_thres_AE FalsePositive_thres_AE]
    PPV_AE_500 = [];
    Sensitivity_AE_500 = [];
    Fscore_AE_500 = [];
    ACC_AE_500 = [];
    for pp = 1:8
        TruePositive_thres_AE = est_decision_AE(pp, 1);
        FalseNegative_thres_AE = est_decision_AE(pp, 2);
        TrueNegative_thres_AE = est_decision_AE(pp, 3);
        FalsePositive_thres_AE = est_decision_AE(pp, 4);
        
        PPV_AE_500 = [PPV_AE_500  TrueNegative_thres_AE/(TrueNegative_thres_AE + FalseNegative_thres_AE)];
        Sensitivity_AE_500 = [Sensitivity_AE_500  TrueNegative_thres_AE/(TrueNegative_thres_AE + FalsePositive_thres_AE)];
        Fscore_AE_500 = [Fscore_AE_500  ((2*TrueNegative_thres_AE)/(2*TrueNegative_thres_AE + FalseNegative_thres_AE + FalsePositive_thres_AE))];
        ACC_AE_500 = [ACC_AE_500  ((TrueNegative_thres_AE + TruePositive_thres_AE)/(TrueNegative_thres_AE + FalsePositive_thres_AE + FalseNegative_thres_AE + TruePositive_thres_AE))];
    end
    mean_PPV_AE_500 = mean(PPV_AE_500);
    mean_Sensitivity_AE_500 = mean(Sensitivity_AE_500);
    mean_Fscore_AE_500 = mean(Fscore_AE_500);
    mean_ACC_AE_500 = mean(ACC_AE_500);
    std_PPV_AE_500 = std(PPV_AE_500);
    std_Sensitivity_AE_500 = std(Sensitivity_AE_500);
    std_Fscore_AE_500 = std(Fscore_AE_500);
    std_ACC_AE_500 = std(ACC_AE_500);


    
    %%-------------------------------------------------------------------------
    a = [mean_PPV_omp_100, mean_PPV_AE_100, mean_PPV_omp_300, mean_PPV_AE_300, mean_PPV_omp_500, mean_PPV_AE_500;
        mean_Sensitivity_omp_100, mean_Sensitivity_AE_100, mean_Sensitivity_omp_300, mean_Sensitivity_AE_300, mean_Sensitivity_omp_500, mean_Sensitivity_AE_500;
        mean_Fscore_omp_100, mean_Fscore_AE_100, mean_Fscore_omp_300, mean_Fscore_AE_300, mean_Fscore_omp_500, mean_Fscore_AE_500;
        mean_ACC_omp_100, mean_ACC_AE_100, mean_ACC_omp_300, mean_ACC_AE_300, mean_ACC_omp_500, mean_ACC_AE_500];

    b = [std_PPV_omp_100, std_PPV_AE_100, std_PPV_omp_300, std_PPV_AE_300, std_PPV_omp_500, std_PPV_AE_500;
        std_Sensitivity_omp_100, std_Sensitivity_AE_100, std_Sensitivity_omp_300, std_Sensitivity_AE_300, std_Sensitivity_omp_500, std_Sensitivity_AE_500;
        std_Fscore_omp_100, std_Fscore_AE_100, std_Fscore_omp_300, std_Fscore_AE_300, std_Fscore_omp_500, std_Fscore_AE_500;
        std_ACC_omp_100, std_ACC_AE_100, std_ACC_omp_300, std_ACC_AE_300, std_ACC_omp_500, std_ACC_AE_500];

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
    xticks([1 2 3 4])
    xticklabels({'PPV','Sensitivity','F1-score','ACC'})
    xx = get(gca,'XTickLabel');
    set(gca,'XTickLabel',xx,'fontsize',11)
    ylim([0 1.05])
    yticks([0 0.2 0.4 0.6 0.8 1 1.05])
    yticklabels({'0','0.2','0.4','0.6','0.8','1',''})
    yy = get(gca,'YTickLabel');
    set(gca,'YTickLabel',yy,'fontsize',11)
    legend({'SR_{100}', 'AE_{100}', 'SR_{300}', 'AE_{300}', 'SR_{500}', 'AE_{500}'},'FontSize',12, 'location','northeastoutside')
    ylabel('Value','fontsize',12)
%     xlabel('number of training instances','fontsize',12)
    set(gcf, 'Color', 'w');

    % print(gcf, '-dpdf', 'combo_TPR.pdf');
    % print(gcf, 'combo_TPR.pdf', '-dpdf', '-fillpage')
    % export_fig combo_TPR.pdf

    % print(gcf, '-dpdf', 'combo_FPR.pdf');
    % print(gcf, 'combo_FPR.pdf', '-dpdf', '-fillpage')
    export_fig scan_FINAL_all_Metrics.pdf
end




