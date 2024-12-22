function recon_error = EstReconError_IoT(NumOfAtoms, Dict_trN, FlagPerWindow, L_indices, OMPepsilon)
% function used to compute the reconstructon error of instances based on a
% given dictionary using OMP recovery algorithm

%    NumOfAtoms: number of atoms for sparsity representation
%      Dict_trN: dictionary matrix
% FlagPerWindow: if FlagPerWindow=1, then compute reconstruction error per IoT network 
%                traffic data, if 0, then compute for the whole instance of size 115
%     L_indices: indices corresponding to features exctracted during several windows (see BaIoT paper for more details)
%

if FlagPerWindow == 1
    recon_error = [];
    for i = 1:size(Dict_trN,2)
        indI = 1:size(Dict_trN,2);
        indI(i) = [];

        if mod(i,500)==0
            disp(['current benign instance: ' num2str(i) ',  total number of instances: ' num2str(size(Dict_trN,2))])
        end

        y = Dict_trN(:,i);
% %         Dict = Dict_trN;
        Dict = Dict_trN(:, indI);

        tmp_err = [];
        for win = 1:5
            y_win = y(L_indices(win,:),:);
% %             y_win = zscore(y_win);
            
            Dict_win = Dict(L_indices(win,:),:);
            Dict_win = normcols(Dict_win);
% %             Dict_win = zscore(Dict_win);

            clear param
            param.L = NumOfAtoms; % not more than 10 non-zeros coefficients
            param.eps = OMPepsilon; % squared norm of the residual should be less than 0.1
            param.numThreads = -1; % number of processors/cores to use; the default choice is -1 and uses all the cores of the machine
            sc_win = full(mexOMP(y_win, Dict_win, param));
            
% %             tmp_err = [tmp_err ; norm(y_win - Dict_win*sc_win)];
            tmp_err = [tmp_err ; sqrt(mean((y_win - Dict_win*sc_win).^2))];
        end
        recon_error = [recon_error  tmp_err];
    end
else
    recon_error = [];
    for i = 1:size(Dict_trN,2)
        indI = 1:size(Dict_trN,2);
        indI(i) = [];

        if mod(i,500)==0
            disp(['current benign instance: ' num2str(i) ',  total number of instances: ' num2str(size(Dict_trN,2))])
        end

        y = Dict_trN(:,i);
        Dict = Dict_trN(:, indI);
        Dict = normcols(Dict);  % normalize dictionary columns to unit L2-norm

        clear param
        param.L = NumOfAtoms; % not more than 10 non-zeros coefficients
        param.eps = OMPepsilon; % squared norm of the residual should be less than 0.1
        param.numThreads = -1; % number of processors/cores to use; the default choice is -1 and uses all the cores of the machine
        sc = full(mexOMP(y, Dict, param));

% %         recon_error = [recon_error  norm(y - Dict*sc)];
        recon_error = [recon_error  sqrt(mean((y - Dict*sc).^2))];
    end
end

