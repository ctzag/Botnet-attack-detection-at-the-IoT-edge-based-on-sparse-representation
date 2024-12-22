
RRE_all_thresholds = [];
Aver_geom_mean_total = [];
for parameter_rho = RHO_param  %%[0.001 0.01 0.1 0.5 1 1.5 2 2.5 3]
    disp(['*************** Current parameter rho: ' num2str(parameter_rho) ' ***************'])
    Aver_geometric_mean_CV = [];
    RRE_thres_total = [];
    for pp = NumOfAtoms  %[0.001 0.01 0.1]
        disp(['---------- Current number of atoms: ' num2str(pp) ' ----------'])
        recon_error_win = EstReconError_IoT(pp, BenignData, FlagPerWindow, L_indices, OMPepsilon);

        Aver_geometric_mean_win_CV = [];
        RRE_thres_tmp = [];
        for win = 1:5
            tmpWin = recon_error_win(win,:);
            ys = sort(tmpWin);
            Q1_val = median(ys(find(ys<median(ys))));  % compute 25th percentile (first quartile)
            Q3_val = median(ys(find(ys>median(ys))));  % compute 75th percentile (third quartile)
            IQR_val = Q3_val - Q1_val;  % compute Interquartile Range (IQR)

            normal_activ_index = [];
            for kk = 1:length(tmpWin)
                if (tmpWin(kk) > (Q3_val+parameter_rho*IQR_val)) || (tmpWin(kk) < (Q1_val-parameter_rho*IQR_val))
                    % given the reconstruction error on the training data comprising of only samples of normal instances, each 
                    % instance (training/normal) is qualified as outlier if rec_err>Q3+Ù*IQR || rec_err<Q1-Ù*IQR
                    normal_activ_index = [normal_activ_index ; 0];

                else % otherwise is qualified as normal
                    normal_activ_index = [normal_activ_index ; 1];
                end
            end
            tmp_recErr_win = recon_error_win(win,:);
            [index_normal_OnNormalTrainingData, ~] = find(normal_activ_index==1);  % find normal instances indices
            RRE_thres = max(tmp_recErr_win(index_normal_OnNormalTrainingData));
            RRE_thres_tmp = [RRE_thres_tmp RRE_thres];

            [index_outliers_OnNormalTrainingData, ~] = find(normal_activ_index==0);  % find proxy/outliers indices
            DataTestProxyOutliers = BenignData(L_indices(win,:), index_outliers_OnNormalTrainingData.');  % proxy outliers (from original normal instances)
            InlierDataTrain_reduced = BenignData(L_indices(win,:),:);
            InlierDataTrain_reduced(:, index_outliers_OnNormalTrainingData) = [];  % keep the rest normal instances
            Dict_trN = InlierDataTrain_reduced;  %zscore(Dict_tr,0);  % normalize, zero-mean and unit-st.deviation, per column (115xN matrix)

            %%%---- internal K-fold cross validation for parameter tuning
            N = size(Dict_trN, 2);  % this is the total number of normal instances, after extracting the proxy/outliers from the normal instances set
            indices = crossvalind('Kfold', N, CVfolds);  % divide test set into CVfolds random subsets
            geometric_mean_win_CV = 0;
            for cv = 1:CVfolds
                disp(['---------- Current CV fold: ' num2str(cv) ' ----------'])
                % segment data into folds
                test = (indices == cv);  % which points are in the test set
                train = ~test;  % all points that are NOT in the test set

                InlierDataTrain = BenignData(:, train.');
                InlierDataTrain = InlierDataTrain(L_indices(win,:),:);
                BenignData_test = BenignData(:, test.');
                BenignData_test = BenignData_test(L_indices(win,:),:);  % data instances from the K-th CV fold

                %%-------------- performance evaluation: reconstruction error of testing (proxy/outlier plus normal K-th fold) instances based on thresholding
                Dict_trN = InlierDataTrain;  %zscore(Dict_tr,0);  % normalize, zero-mean and unit-st.deviation, per column (115xN matrix)
                Dict = normcols(Dict_trN);  % normalize dictionary columns to unit L2-norm
% %                 Dict = zscore(Dict_trN);

                DataTest = [BenignData_test  DataTestProxyOutliers];  % overal testing data (proxy/outliers plus normal instances from the K-th fold
                Actual = [ones(1,size(BenignData_test,2))  zeros(1,size(DataTestProxyOutliers,2))];  % contains the type of the testing instances: 1->normal, 0->proxy/outlier

                Pred_RRE_thres_win_CV = [];  % contains the predicted index of each testing instance based on RRE thresholding rule during each CV fold
                for i = 1:size(DataTest,2)
                    if mod(i,500)==0
                        disp(['current benign instance: ' num2str(i) ',  total number of instances: ' num2str(size(DataTest,2))])
                    end
                    y = DataTest(:,i);
% %                     y = zscore(y);

                    param.L = pp; % not more than 10 non-zeros coefficients
                    param.eps = OMPepsilon; % squared norm of the residual should be less than 0.1
                    param.numThreads = -1; % number of processors/cores to use; the default choice is -1 and uses all the cores of the machine
                    sc = full(mexOMP(y, Dict, param));
% %                     tmp_err = norm(y - Dict*sc);
                    tmp_err = sqrt(mean((y - Dict*sc).^2));

                    if tmp_err < RRE_thres
                        Pred_RRE_thres_win_CV = [Pred_RRE_thres_win_CV  1];
                    else
                        Pred_RRE_thres_win_CV = [Pred_RRE_thres_win_CV  0];
                    end
                end  % end of "for i = 1:size(DataTest,2)
                TruePositive_RRE_win_CV = length(find(Pred_RRE_thres_win_CV(1:size(BenignData_test,2)) == Actual(1:size(BenignData_test,2))));  % true positives--> predicted as normal when actual is normal
                FalseNegative_RRE_win_CV = size(BenignData_test,2) - TruePositive_RRE_win_CV;  % false negatives--> predicted as malicious when actual is normal
                TrueNegative_RRE_win_CV = length(find(Pred_RRE_thres_win_CV(size(BenignData_test,2)+1:end) == Actual(size(BenignData_test,2)+1:end)));  % true negatives--> predicted as malicious when actual is malicious
                FalsePositive_RRE_win_CV = size(DataTestProxyOutliers,2) - TrueNegative_RRE_win_CV;  % false positives--> predicted as normal when actual is malicious
                TPR_win_CV = TruePositive_RRE_win_CV/(TruePositive_RRE_win_CV + FalseNegative_RRE_win_CV);
                TNR_win_CV = TrueNegative_RRE_win_CV/(TrueNegative_RRE_win_CV + FalsePositive_RRE_win_CV);
                geometric_mean_win_CV = geometric_mean_win_CV + sqrt(TPR_win_CV*TNR_win_CV);
            end  % end of "for cv = 1:CVfolds"
            Aver_geometric_mean_win_CV = [Aver_geometric_mean_win_CV  geometric_mean_win_CV/CVfolds];  % geometric mean averaged on all CV folds
        end  % end of "for win = 1:5"
        RRE_thres_total = [RRE_thres_total ; RRE_thres_tmp];
        Aver_geometric_mean_CV = [Aver_geometric_mean_CV ; Aver_geometric_mean_win_CV];  % averaged geoemtric means on all CV folds for all windows (per examined #atoms)
    end  % end of "for pp = NumOfAtoms"
    RRE_all_thresholds = [RRE_all_thresholds ; RRE_thres_total];
    Aver_geom_mean_total = [Aver_geom_mean_total ; Aver_geometric_mean_CV];
end  % end of "for parameter_rho = [0.001 0.01 0.1 0.5 1 1.5 2 2.5 3]"
NumOfAtoms_IndexVec = repmat(NumOfAtoms',length(RHO_param),1);

% find the combination of (atoms,rho) giving the best average geometric mean across all CVs
for win = 1:5
    [valM, posM] = max(Aver_geom_mean_total(:,win));
    Best_NumOfAtoms(win) = NumOfAtoms_IndexVec(posM);
    % %     Best_parameter_rho(win) = RHO_param(mod(posM,length(RHO_param)));
    tmp_A = reshape(repmat(RHO_param,length(NumOfAtoms),1), length(NumOfAtoms)*length(RHO_param),1);
    Best_parameter_rho(win) = tmp_A(posM);
    Best_RRE_thres(win) = RRE_all_thresholds(posM,win);
end
