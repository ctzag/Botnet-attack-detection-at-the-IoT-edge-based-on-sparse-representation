


All_Predicted_final_AutoEncoder = [];
for win = 1:5
    Dict_win = Dict(L_indices(win,:),:);
% %     Dict_win = normcols(Dict_win);
    Dict_win = zscore(Dict_win);
    Test_d = AllTestInstances(L_indices(win,:),:);
    Test_d = zscore(Test_d);

    autoenc_win = trainAutoencoder(Dict_win, 'hiddensize',Best_NumOfAEnodes(win), 'MaxEpochs',NumberOfEpochs);
    XReconstructed = predict(autoenc_win, Test_d);  % check if the input here should be unit L2-normalized

    Pred_final_RRE_thres_win_AutoEncoder = [];
    for c = 1:size(Test_d,2)
        tmp_error_win = sqrt(mean((Test_d(:,c) - XReconstructed(:,c)).^2));
        if tmp_error_win < Best_RRE_thres_AutoEncoder(win)
            Pred_final_RRE_thres_win_AutoEncoder = [Pred_final_RRE_thres_win_AutoEncoder  1];
        else
            Pred_final_RRE_thres_win_AutoEncoder = [Pred_final_RRE_thres_win_AutoEncoder  0];
        end
    end
    All_Predicted_final_AutoEncoder = [All_Predicted_final_AutoEncoder ; Pred_final_RRE_thres_win_AutoEncoder];
end
Predicted_thres_AE = mode(All_Predicted_final_AutoEncoder);

TruePositive_thres_AE = length(find(Predicted_thres_AE(1:size(BenignData_subject_L,2)) == Actual(1:size(BenignData_subject_L,2))));  % true positives--> predicted as normal when actual is normal
FalseNegative_thres_AE = size(BenignData_subject_L,2) - TruePositive_thres_AE;  % false negatives--> predicted as malicious when actual is normal
TrueNegative_thres_AE = length(find(Predicted_thres_AE(size(BenignData_subject_L,2)+1:end) == Actual(size(BenignData_subject_L,2)+1:end)));  % true negatives--> predicted as malicious when actual is malicious
FalsePositive_thres_AE = size(Test_MaliciousInstances,2) - TrueNegative_thres_AE;  % false positives--> predicted as normal when actual is malicious
TPR_thres_AE = TruePositive_thres_AE/(TruePositive_thres_AE + FalseNegative_thres_AE);
FPR_thres_AE = FalsePositive_thres_AE/(FalsePositive_thres_AE + TrueNegative_thres_AE);

Precision_thres_AE = TruePositive_thres_AE/(TruePositive_thres_AE + FalsePositive_thres_AE);
Recall_thres_AE = TruePositive_thres_AE/(TruePositive_thres_AE + FalseNegative_thres_AE);
Fscore_thres_AE = 2*((Precision_thres_AE * Recall_thres_AE)/(Precision_thres_AE + Recall_thres_AE));

k = 1111;

