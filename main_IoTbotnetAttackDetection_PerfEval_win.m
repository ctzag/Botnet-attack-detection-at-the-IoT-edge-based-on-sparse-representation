

All_Predicted_final = [];
for i = 1:size(AllTestInstances,2)
    if mod(i,100)==0
        disp(['current testing instance: ' num2str(i) ',  total number of testing instances: ' num2str(size(AllTestInstances,2))])
    end
    y = AllTestInstances(:,i);
       
    Pred_final_RRE_thres_win = [];
    for win = 1:5
        y_win = y(L_indices(win,:),:);
% %         y_win = zscore(y_win);
        
        Dict_win = Dict(L_indices(win,:),:);
        Dict_win = normcols(Dict_win);
% %         Dict_win = zscore(Dict_win);

        % ----- OMP
        clear param
        param.L = Best_NumOfAtoms(win); % not more than 10 non-zeros coefficients
        param.eps = OMPepsilon; % squared norm of the residual should be less than 0.1
        param.numThreads = -1; % number of processors/cores to use; the default choice is -1 and uses all the cores of the machine
        sc_win = full(mexOMP(y_win, Dict_win, param));
% %         tmp_error_win = norm(y_win - Dict_win*sc_win);
        tmp_error_win = sqrt(mean((y_win - Dict_win*sc_win).^2));
    
        if tmp_error_win < Best_RRE_thres(win)
            Pred_final_RRE_thres_win = [Pred_final_RRE_thres_win ; 1];
        else
            Pred_final_RRE_thres_win = [Pred_final_RRE_thres_win ; 0];
        end
    end
    All_Predicted_final = [All_Predicted_final  Pred_final_RRE_thres_win];
end
Predicted_thres = mode(All_Predicted_final);

TruePositive_thres = length(find(Predicted_thres(1:size(BenignData_subject_L,2)) == Actual(1:size(BenignData_subject_L,2))));  % true positives--> predicted as normal when actual is normal
FalseNegative_thres = size(BenignData_subject_L,2) - TruePositive_thres;  % false negatives--> predicted as malicious when actual is normal
TrueNegative_thres = length(find(Predicted_thres(size(BenignData_subject_L,2)+1:end) == Actual(size(BenignData_subject_L,2)+1:end)));  % true negatives--> predicted as malicious when actual is malicious
FalsePositive_thres = size(Test_MaliciousInstances,2) - TrueNegative_thres;  % false positives--> predicted as normal when actual is malicious
TPR_thres = TruePositive_thres/(TruePositive_thres + FalseNegative_thres);
FPR_thres = FalsePositive_thres/(FalsePositive_thres + TrueNegative_thres);

Precision_thres = TruePositive_thres/(TruePositive_thres + FalsePositive_thres);
Recall_thres = TruePositive_thres/(TruePositive_thres + FalseNegative_thres);
Fscore_thres = 2*((Precision_thres * Recall_thres)/(Precision_thres + Recall_thres));


k = 1111;