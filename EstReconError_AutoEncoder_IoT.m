function recon_error = EstReconError_AutoEncoder_IoT(NumOf_AE_nodes, Dict_trN, FlagPerWindow, L_indices, NumberOfEpochs)
% function used to compute the reconstructon error of instances based on a
% given dictionary using OMP recovery algorithm

% NumOf_AE_nodes: number of AE hidden layer nodes
%       Dict_trN: matrix containing all benign ("training") instances from all IoT devices
%  FlagPerWindow: if FlagPerWindow=1, then compute reconstruction error per IoT network 
%                 traffic data, if 0, then compute for the whole instance of size 115
%      L_indices: indices corresponding to features exctracted during several windows (see BaIoT paper for more details)
% NumberOfEpochs: number of epochs
%

if FlagPerWindow == 1
    recon_error = [];
    for win = 1:5
% %         Dict_win = normcols(Dict_trN(L_indices(win,:),:));  % isolate the current IoT traffic window with the 23-dimensional statistical feature vector
        Dict_win = (Dict_trN(L_indices(win,:),:));  % isolate the current IoT traffic window with the 23-dimensional statistical feature vector
        
        
         % Normalization
        mu = mean(Dict_win);
        st = std(Dict_win);
        Dict_win = zscore(Dict_win);

        autoenc_win = trainAutoencoder(Dict_win, 'hiddensize',NumOf_AE_nodes, 'MaxEpochs',NumberOfEpochs);
        XReconstructed = predict(autoenc_win, Dict_win);  % check if the input here should be unit L2-normalized
        
        tmp_err = [];
        for c = 1:size(Dict_win,2)
            RMSE = sqrt(mean((Dict_win(:,c) - XReconstructed(:,c)).^2));
            tmp_err = [tmp_err  RMSE];
        end
        recon_error = [recon_error ; tmp_err];
    end
    
else
    Dict = normcols(Dict_trN);  % normalize dictionary columns to unit L2-norm
    autoenc_win = trainAutoencoder(Dict, 'hiddensize',NumOf_AE_nodes, 'MaxEpochs',NumberOfEpochs);
    XReconstructed = predict(autoenc_win, Dict);

    recon_error = [];
    for c = 1:size(Dict,2)
        RMSE = sqrt(mean((Dict(:,c) - XReconstructed(:,c)).^2));
        recon_error = [recon_error  RMSE];
    end
end

