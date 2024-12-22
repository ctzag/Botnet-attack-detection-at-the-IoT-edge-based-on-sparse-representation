

clc;
clear;
close all;

addpath(genpath('E:\Christos_files\XRHSTOS\PhD\CS reconstruction codes\ompbox'))
addpath(genpath('E:\Christos_files\XRHSTOS\PhD\CS reconstruction codes\spams-matlab'))
addpath(genpath('E:\Christos_files\XRHSTOS\PhD\CS reconstruction codes\smallbox_2.0')) % added for normcols.m function

%%
L5_indices = [1:3 16:18 31:37 66:68 81:87];
L3_indices = [4:6 19:21 38:44 69:71 88:94];  % indices that corresponds to features exctracted during a window of 10 sec (see BaIoT paper for details)
L1_indices = [7:9 22:24 45:51 72:74 95:101];
L01_indices = [10:12 25:27 52:58 75:77 102:108];
L001_indices = [13:15 28:30 59:65 78:80 109:115];
L_indices = [L5_indices; L3_indices; L1_indices; L01_indices; L001_indices];

for NumberOfBenignInstancesPerDevice = [100 300 500 700]

    %-% set parameters
    HalfDataSet = 1;                               % if 1, then split benign set into two parts, otherwise split into three equal size sets
    % % NumberOfBenignInstancesPerDevice = 500;        % number of training instances used per IoT device to build the dictionary matrix

    % number of malicious training instances used per IoT device to build the dictionary matrix
% %     NumberOfMaliciousInstancesPerDevice = NumberOfBenignInstancesPerDevice*15/100;

    RandomTrainingSamples = 1;                      % 1: if randomly chosen instances (benign) are used, 0: sorted (chronologically) chosen instances are used
    RandomTestingBenignSamples = 1;                 % 1: if randomly chosen instances (benign) are used for testing, 0: sorted (chronologically) chosen instances are used
    RandomTestingMaliciousSamples = 1;              % 1: if randomly chosen testing malicious instances are used, 0: sorted (chronologically) chosen instances are used

    AllTestingBenignData = 0;                       % 0: if using "TestingSize_BenignInstancesPerDevice" number of instances per IoT device, 1: use the rest of benign data
    AllTestingMaliciousData = 0;                    % 0: if using "TestingSize_BenignInstancesPerDevice" number of instances per IoT device, 1: use the rest of malicious data

    TestingSize_BenignInstancesPerDevice = 1000;      % number of benign testing instances used per IoT device
    TestingSize_MaliciousInstancesPerDevice = 1000;   % number of malicious testing instances used per IoT device

    %% load benign IoT traffic data instances
    load_benignIoTtrafficData_v2;

    %% load malicious IoT traffic data
    % BASHLITE attack type
    % -- combo
    % -- junk
    % -- scan
    % -- tcp
    % -- udp
    attack_type = 'combo';
    load_maliciousIoTtrafficData;

    % concatenate all IoT malicious testing instances of all IoT devices: size 115x(Number_of_IoT_devices x TestingSize_BenignInstancesPerDevice)
    Test_MaliciousInstances = [MalDataTest_IoT_1_mal  MalDataTest_IoT_2_mal  MalDataTest_IoT_3_mal  MalDataTest_IoT_4_mal  MalDataTest_IoT_5_mal...
        MalDataTest_IoT_6_mal  MalDataTest_IoT_7_mal  MalDataTest_IoT_8_mal];


    %%
    LOOCV_index_total = 1:8;
    RHO_param = [0.01 0.5 1 2 3];    %%[0.001 0.01 0.1 0.5 1 1.5 2 2.5 3]; %%%[0.01 0.1 1 2 3];  % range of values of the parameter rho
    NumOfAtoms = [5 10 15 20 30];  % range of values of the possible number of atoms
    OMPepsilon = 0.001;

    NumOfAEnodes = [20 30 40 50 60];  % range of values of the hidden layer nodes in the AE
    NumberOfEpochs = 50;  % number of epochs considered during autoencoder training (it's not considered as a hyperparameter)

    CVfolds = 3;  % number of cross validation folds
    FlagPerWindow = 1;  % windowing process flag variable

    geometric_mean_LOOCV_omp = 0;
    geometric_mean_LOOCV_autoencoder = 0;
    TPR_omp = [];
    FPR_omp = [];
    TPR_AE = [];
    FPR_AE = [];

    est_decision_OMP = [];
    est_decision_AE = [];
    for L = 1:8  % leave-one-subject-out CV approach (LOOCV)
        LOOCV_index_current = setdiff(LOOCV_index_total, L);

        % the matrix "BenignData_subject_L" contains the benign data of the current IoT device used later during testing (not during training)
        eval(['BenignData_subject_L = transpose(BenignDataTrain_IoT_' num2str(L) ');'])

        BenignData = [];  % the matrix "BenignData" contains the benign data of the rest IoT devices used for training (not during testing)
        for kL = LOOCV_index_current
            eval(['BenignData = [BenignData  transpose(BenignDataTrain_IoT_' num2str(kL) ')];'])
        end
        N = size(BenignData, 2);  % this is the total number of benign instances that we have (during model building)
        indices = crossvalind('Kfold', N, CVfolds);  % divide training set into CVfolds random subsets

        main_IoTbotnetAttackDetection_CV_tuning_AutoEncoder_win;  % CV tuning parameters, find best reconstruction thresholds for Auto-Encoder method
        main_IoTbotnetAttackDetection_CV_tuning_win;  % CV tuning parameters, find best reconstruction thresholds for sparse-OMP method

        %% real-data performance evaluation: test IoT botnet attack detection
        AllTestInstances = [BenignData_subject_L  Test_MaliciousInstances];  % contains all test instances used for evaluation
        Dict = normcols(BenignData);
        Actual = [ones(1,size(BenignData_subject_L,2))  zeros(1,size(Test_MaliciousInstances,2))];

        main_IoTbotnetAttackDetection_PerfEval_AutoEncoder_win;  % performance evaluation for Autoencoder method (find geometric mean, and TPR, FPR)
        main_IoTbotnetAttackDetection_PerfEval_win;  % performance evaluation for sparse-OMP method (find geometric mean, and TPR, FPR)

        geometric_mean_LOOCV_omp = geometric_mean_LOOCV_omp + sqrt(TPR_thres*(1-FPR_thres));
        TPR_omp = [TPR_omp  TPR_thres];
        FPR_omp = [FPR_omp  FPR_thres];
        est_decision_OMP = [est_decision_OMP ; [TruePositive_thres FalseNegative_thres TrueNegative_thres FalsePositive_thres]];

        geometric_mean_LOOCV_autoencoder = geometric_mean_LOOCV_autoencoder + sqrt(TPR_thres_AE*(1-FPR_thres_AE));
        TPR_AE = [TPR_AE  TPR_thres_AE];
        FPR_AE = [FPR_AE  FPR_thres_AE];
        est_decision_AE = [est_decision_AE ; [TruePositive_thres_AE FalseNegative_thres_AE TrueNegative_thres_AE FalsePositive_thres_AE]];
    end  % end of "for L = 1:8"
    Aver_geometric_mean_LOOCV_autoencoder = geometric_mean_LOOCV_autoencoder/length(LOOCV_index_total);
    Aver_geometric_mean_LOOCV_omp = geometric_mean_LOOCV_omp/length(LOOCV_index_total);

    save([attack_type '_' num2str(NumberOfBenignInstancesPerDevice)])
end


%% junk
for NumberOfBenignInstancesPerDevice = [100 300 500 700]

    %-% set parameters
    HalfDataSet = 1;                               % if 1, then split benign set into two parts, otherwise split into three equal size sets
    % % NumberOfBenignInstancesPerDevice = 500;        % number of training instances used per IoT device to build the dictionary matrix

    % number of malicious training instances used per IoT device to build the dictionary matrix
% %     NumberOfMaliciousInstancesPerDevice = NumberOfBenignInstancesPerDevice*15/100;

    RandomTrainingSamples = 1;                      % 1: if randomly chosen instances (benign) are used, 0: sorted (chronologically) chosen instances are used
    RandomTestingBenignSamples = 1;                 % 1: if randomly chosen instances (benign) are used for testing, 0: sorted (chronologically) chosen instances are used
    RandomTestingMaliciousSamples = 1;              % 1: if randomly chosen testing malicious instances are used, 0: sorted (chronologically) chosen instances are used

    AllTestingBenignData = 0;                       % 0: if using "TestingSize_BenignInstancesPerDevice" number of instances per IoT device, 1: use the rest of benign data
    AllTestingMaliciousData = 0;                    % 0: if using "TestingSize_BenignInstancesPerDevice" number of instances per IoT device, 1: use the rest of malicious data

    TestingSize_BenignInstancesPerDevice = 1000;      % number of benign testing instances used per IoT device
    TestingSize_MaliciousInstancesPerDevice = 1000;   % number of malicious testing instances used per IoT device

    %% load benign IoT traffic data instances
    load_benignIoTtrafficData_v2;

    %% load malicious IoT traffic data
    % BASHLITE attack type
    % -- combo
    % -- junk
    % -- scan
    % -- tcp
    % -- udp
    attack_type = 'junk';
    load_maliciousIoTtrafficData;

    % concatenate all IoT malicious testing instances of all IoT devices: size 115x(Number_of_IoT_devices x TestingSize_BenignInstancesPerDevice)
    Test_MaliciousInstances = [MalDataTest_IoT_1_mal  MalDataTest_IoT_2_mal  MalDataTest_IoT_3_mal  MalDataTest_IoT_4_mal  MalDataTest_IoT_5_mal...
        MalDataTest_IoT_6_mal  MalDataTest_IoT_7_mal  MalDataTest_IoT_8_mal];


    %%
    LOOCV_index_total = 1:8;
    RHO_param = [0.01 0.5 1 2 3];    %%[0.001 0.01 0.1 0.5 1 1.5 2 2.5 3]; %%%[0.01 0.1 1 2 3];  % range of values of the parameter rho
    NumOfAtoms = [5 10 15 20 30];  % range of values of the possible number of atoms
    OMPepsilon = 0.001;

    NumOfAEnodes = [20 30 40 50 60];  % range of values of the hidden layer nodes in the AE
    NumberOfEpochs = 50;  % number of epochs considered during autoencoder training (it's not considered as a hyperparameter)

    CVfolds = 3;  % number of cross validation folds
    FlagPerWindow = 1;  % windowing process flag variable

    geometric_mean_LOOCV_omp = 0;
    geometric_mean_LOOCV_autoencoder = 0;
    TPR_omp = [];
    FPR_omp = [];
    TPR_AE = [];
    FPR_AE = [];

    est_decision_OMP = [];
    est_decision_AE = [];
    for L = 1:8  % leave-one-subject-out CV approach (LOOCV)
        LOOCV_index_current = setdiff(LOOCV_index_total, L);

        % the matrix "BenignData_subject_L" contains the benign data of the current IoT device used later during testing (not during training)
        eval(['BenignData_subject_L = transpose(BenignDataTrain_IoT_' num2str(L) ');'])

        BenignData = [];  % the matrix "BenignData" contains the benign data of the rest IoT devices used for training (not during testing)
        for kL = LOOCV_index_current
            eval(['BenignData = [BenignData  transpose(BenignDataTrain_IoT_' num2str(kL) ')];'])
        end
        N = size(BenignData, 2);  % this is the total number of benign instances that we have (during model building)
        indices = crossvalind('Kfold', N, CVfolds);  % divide training set into CVfolds random subsets

        main_IoTbotnetAttackDetection_CV_tuning_AutoEncoder_win;  % CV tuning parameters, find best reconstruction thresholds for Auto-Encoder method
        main_IoTbotnetAttackDetection_CV_tuning_win;  % CV tuning parameters, find best reconstruction thresholds for sparse-OMP method

        %% real-data performance evaluation: test IoT botnet attack detection
        AllTestInstances = [BenignData_subject_L  Test_MaliciousInstances];  % contains all test instances used for evaluation
        Dict = normcols(BenignData);
        Actual = [ones(1,size(BenignData_subject_L,2))  zeros(1,size(Test_MaliciousInstances,2))];

        main_IoTbotnetAttackDetection_PerfEval_AutoEncoder_win;  % performance evaluation for Autoencoder method (find geometric mean, and TPR, FPR)
        main_IoTbotnetAttackDetection_PerfEval_win;  % performance evaluation for sparse-OMP method (find geometric mean, and TPR, FPR)

        geometric_mean_LOOCV_omp = geometric_mean_LOOCV_omp + sqrt(TPR_thres*(1-FPR_thres));
        TPR_omp = [TPR_omp  TPR_thres];
        FPR_omp = [FPR_omp  FPR_thres];
        est_decision_OMP = [est_decision_OMP ; [TruePositive_thres FalseNegative_thres TrueNegative_thres FalsePositive_thres]];

        geometric_mean_LOOCV_autoencoder = geometric_mean_LOOCV_autoencoder + sqrt(TPR_thres_AE*(1-FPR_thres_AE));
        TPR_AE = [TPR_AE  TPR_thres_AE];
        FPR_AE = [FPR_AE  FPR_thres_AE];
        est_decision_AE = [est_decision_AE ; [TruePositive_thres_AE FalseNegative_thres_AE TrueNegative_thres_AE FalsePositive_thres_AE]];
    end  % end of "for L = 1:8"
    Aver_geometric_mean_LOOCV_autoencoder = geometric_mean_LOOCV_autoencoder/length(LOOCV_index_total);
    Aver_geometric_mean_LOOCV_omp = geometric_mean_LOOCV_omp/length(LOOCV_index_total);

    save([attack_type '_' num2str(NumberOfBenignInstancesPerDevice)])
end


%% scan
for NumberOfBenignInstancesPerDevice = [100 300 500 700]

    %-% set parameters
    HalfDataSet = 1;                               % if 1, then split benign set into two parts, otherwise split into three equal size sets
    % % NumberOfBenignInstancesPerDevice = 500;        % number of training instances used per IoT device to build the dictionary matrix

    % number of malicious training instances used per IoT device to build the dictionary matrix
% %     NumberOfMaliciousInstancesPerDevice = NumberOfBenignInstancesPerDevice*15/100;

    RandomTrainingSamples = 1;                      % 1: if randomly chosen instances (benign) are used, 0: sorted (chronologically) chosen instances are used
    RandomTestingBenignSamples = 1;                 % 1: if randomly chosen instances (benign) are used for testing, 0: sorted (chronologically) chosen instances are used
    RandomTestingMaliciousSamples = 1;              % 1: if randomly chosen testing malicious instances are used, 0: sorted (chronologically) chosen instances are used

    AllTestingBenignData = 0;                       % 0: if using "TestingSize_BenignInstancesPerDevice" number of instances per IoT device, 1: use the rest of benign data
    AllTestingMaliciousData = 0;                    % 0: if using "TestingSize_BenignInstancesPerDevice" number of instances per IoT device, 1: use the rest of malicious data

    TestingSize_BenignInstancesPerDevice = 1000;      % number of benign testing instances used per IoT device
    TestingSize_MaliciousInstancesPerDevice = 1000;   % number of malicious testing instances used per IoT device

    %% load benign IoT traffic data instances
    load_benignIoTtrafficData_v2;

    %% load malicious IoT traffic data
    % BASHLITE attack type
    % -- combo
    % -- junk
    % -- scan
    % -- tcp
    % -- udp
    attack_type = 'scan';
    load_maliciousIoTtrafficData;

    % concatenate all IoT malicious testing instances of all IoT devices: size 115x(Number_of_IoT_devices x TestingSize_BenignInstancesPerDevice)
    Test_MaliciousInstances = [MalDataTest_IoT_1_mal  MalDataTest_IoT_2_mal  MalDataTest_IoT_3_mal  MalDataTest_IoT_4_mal  MalDataTest_IoT_5_mal...
        MalDataTest_IoT_6_mal  MalDataTest_IoT_7_mal  MalDataTest_IoT_8_mal];


    %%
    LOOCV_index_total = 1:8;
    RHO_param = [0.01 0.5 1 2 3];    %%[0.001 0.01 0.1 0.5 1 1.5 2 2.5 3]; %%%[0.01 0.1 1 2 3];  % range of values of the parameter rho
    NumOfAtoms = [5 10 15 20 30];  % range of values of the possible number of atoms
    OMPepsilon = 0.001;

    NumOfAEnodes = [20 30 40 50 60];  % range of values of the hidden layer nodes in the AE
    NumberOfEpochs = 50;  % number of epochs considered during autoencoder training (it's not considered as a hyperparameter)

    CVfolds = 3;  % number of cross validation folds
    FlagPerWindow = 1;  % windowing process flag variable

    geometric_mean_LOOCV_omp = 0;
    geometric_mean_LOOCV_autoencoder = 0;
    TPR_omp = [];
    FPR_omp = [];
    TPR_AE = [];
    FPR_AE = [];

    est_decision_OMP = [];
    est_decision_AE = [];
    for L = 1:8  % leave-one-subject-out CV approach (LOOCV)
        LOOCV_index_current = setdiff(LOOCV_index_total, L);

        % the matrix "BenignData_subject_L" contains the benign data of the current IoT device used later during testing (not during training)
        eval(['BenignData_subject_L = transpose(BenignDataTrain_IoT_' num2str(L) ');'])

        BenignData = [];  % the matrix "BenignData" contains the benign data of the rest IoT devices used for training (not during testing)
        for kL = LOOCV_index_current
            eval(['BenignData = [BenignData  transpose(BenignDataTrain_IoT_' num2str(kL) ')];'])
        end
        N = size(BenignData, 2);  % this is the total number of benign instances that we have (during model building)
        indices = crossvalind('Kfold', N, CVfolds);  % divide training set into CVfolds random subsets

        main_IoTbotnetAttackDetection_CV_tuning_AutoEncoder_win;  % CV tuning parameters, find best reconstruction thresholds for Auto-Encoder method
        main_IoTbotnetAttackDetection_CV_tuning_win;  % CV tuning parameters, find best reconstruction thresholds for sparse-OMP method

        %% real-data performance evaluation: test IoT botnet attack detection
        AllTestInstances = [BenignData_subject_L  Test_MaliciousInstances];  % contains all test instances used for evaluation
        Dict = normcols(BenignData);
        Actual = [ones(1,size(BenignData_subject_L,2))  zeros(1,size(Test_MaliciousInstances,2))];

        main_IoTbotnetAttackDetection_PerfEval_AutoEncoder_win;  % performance evaluation for Autoencoder method (find geometric mean, and TPR, FPR)
        main_IoTbotnetAttackDetection_PerfEval_win;  % performance evaluation for sparse-OMP method (find geometric mean, and TPR, FPR)

        geometric_mean_LOOCV_omp = geometric_mean_LOOCV_omp + sqrt(TPR_thres*(1-FPR_thres));
        TPR_omp = [TPR_omp  TPR_thres];
        FPR_omp = [FPR_omp  FPR_thres];
        est_decision_OMP = [est_decision_OMP ; [TruePositive_thres FalseNegative_thres TrueNegative_thres FalsePositive_thres]];

        geometric_mean_LOOCV_autoencoder = geometric_mean_LOOCV_autoencoder + sqrt(TPR_thres_AE*(1-FPR_thres_AE));
        TPR_AE = [TPR_AE  TPR_thres_AE];
        FPR_AE = [FPR_AE  FPR_thres_AE];
        est_decision_AE = [est_decision_AE ; [TruePositive_thres_AE FalseNegative_thres_AE TrueNegative_thres_AE FalsePositive_thres_AE]];
    end  % end of "for L = 1:8"
    Aver_geometric_mean_LOOCV_autoencoder = geometric_mean_LOOCV_autoencoder/length(LOOCV_index_total);
    Aver_geometric_mean_LOOCV_omp = geometric_mean_LOOCV_omp/length(LOOCV_index_total);

    save([attack_type '_' num2str(NumberOfBenignInstancesPerDevice)])
end



%% tcp
for NumberOfBenignInstancesPerDevice = [100 300 500 700]

    %-% set parameters
    HalfDataSet = 1;                               % if 1, then split benign set into two parts, otherwise split into three equal size sets
    % % NumberOfBenignInstancesPerDevice = 500;        % number of training instances used per IoT device to build the dictionary matrix

    % number of malicious training instances used per IoT device to build the dictionary matrix
% %     NumberOfMaliciousInstancesPerDevice = NumberOfBenignInstancesPerDevice*15/100;

    RandomTrainingSamples = 1;                      % 1: if randomly chosen instances (benign) are used, 0: sorted (chronologically) chosen instances are used
    RandomTestingBenignSamples = 1;                 % 1: if randomly chosen instances (benign) are used for testing, 0: sorted (chronologically) chosen instances are used
    RandomTestingMaliciousSamples = 1;              % 1: if randomly chosen testing malicious instances are used, 0: sorted (chronologically) chosen instances are used

    AllTestingBenignData = 0;                       % 0: if using "TestingSize_BenignInstancesPerDevice" number of instances per IoT device, 1: use the rest of benign data
    AllTestingMaliciousData = 0;                    % 0: if using "TestingSize_BenignInstancesPerDevice" number of instances per IoT device, 1: use the rest of malicious data

    TestingSize_BenignInstancesPerDevice = 1000;      % number of benign testing instances used per IoT device
    TestingSize_MaliciousInstancesPerDevice = 1000;   % number of malicious testing instances used per IoT device

    %% load benign IoT traffic data instances
    load_benignIoTtrafficData_v2;

    %% load malicious IoT traffic data
    % BASHLITE attack type
    % -- combo
    % -- junk
    % -- scan
    % -- tcp
    % -- udp
    attack_type = 'tcp';
    load_maliciousIoTtrafficData;

    % concatenate all IoT malicious testing instances of all IoT devices: size 115x(Number_of_IoT_devices x TestingSize_BenignInstancesPerDevice)
    Test_MaliciousInstances = [MalDataTest_IoT_1_mal  MalDataTest_IoT_2_mal  MalDataTest_IoT_3_mal  MalDataTest_IoT_4_mal  MalDataTest_IoT_5_mal...
        MalDataTest_IoT_6_mal  MalDataTest_IoT_7_mal  MalDataTest_IoT_8_mal];


    %%
    LOOCV_index_total = 1:8;
    RHO_param = [0.01 0.5 1 2 3];    %%[0.001 0.01 0.1 0.5 1 1.5 2 2.5 3]; %%%[0.01 0.1 1 2 3];  % range of values of the parameter rho
    NumOfAtoms = [5 10 15 20 30];  % range of values of the possible number of atoms
    OMPepsilon = 0.001;

    NumOfAEnodes = [20 30 40 50 60];  % range of values of the hidden layer nodes in the AE
    NumberOfEpochs = 50;  % number of epochs considered during autoencoder training (it's not considered as a hyperparameter)

    CVfolds = 3;  % number of cross validation folds
    FlagPerWindow = 1;  % windowing process flag variable

    geometric_mean_LOOCV_omp = 0;
    geometric_mean_LOOCV_autoencoder = 0;
    TPR_omp = [];
    FPR_omp = [];
    TPR_AE = [];
    FPR_AE = [];

    est_decision_OMP = [];
    est_decision_AE = [];
    for L = 1:8  % leave-one-subject-out CV approach (LOOCV)
        LOOCV_index_current = setdiff(LOOCV_index_total, L);

        % the matrix "BenignData_subject_L" contains the benign data of the current IoT device used later during testing (not during training)
        eval(['BenignData_subject_L = transpose(BenignDataTrain_IoT_' num2str(L) ');'])

        BenignData = [];  % the matrix "BenignData" contains the benign data of the rest IoT devices used for training (not during testing)
        for kL = LOOCV_index_current
            eval(['BenignData = [BenignData  transpose(BenignDataTrain_IoT_' num2str(kL) ')];'])
        end
        N = size(BenignData, 2);  % this is the total number of benign instances that we have (during model building)
        indices = crossvalind('Kfold', N, CVfolds);  % divide training set into CVfolds random subsets

        main_IoTbotnetAttackDetection_CV_tuning_AutoEncoder_win;  % CV tuning parameters, find best reconstruction thresholds for Auto-Encoder method
        main_IoTbotnetAttackDetection_CV_tuning_win;  % CV tuning parameters, find best reconstruction thresholds for sparse-OMP method

        %% real-data performance evaluation: test IoT botnet attack detection
        AllTestInstances = [BenignData_subject_L  Test_MaliciousInstances];  % contains all test instances used for evaluation
        Dict = normcols(BenignData);
        Actual = [ones(1,size(BenignData_subject_L,2))  zeros(1,size(Test_MaliciousInstances,2))];

        main_IoTbotnetAttackDetection_PerfEval_AutoEncoder_win;  % performance evaluation for Autoencoder method (find geometric mean, and TPR, FPR)
        main_IoTbotnetAttackDetection_PerfEval_win;  % performance evaluation for sparse-OMP method (find geometric mean, and TPR, FPR)

        geometric_mean_LOOCV_omp = geometric_mean_LOOCV_omp + sqrt(TPR_thres*(1-FPR_thres));
        TPR_omp = [TPR_omp  TPR_thres];
        FPR_omp = [FPR_omp  FPR_thres];
        est_decision_OMP = [est_decision_OMP ; [TruePositive_thres FalseNegative_thres TrueNegative_thres FalsePositive_thres]];

        geometric_mean_LOOCV_autoencoder = geometric_mean_LOOCV_autoencoder + sqrt(TPR_thres_AE*(1-FPR_thres_AE));
        TPR_AE = [TPR_AE  TPR_thres_AE];
        FPR_AE = [FPR_AE  FPR_thres_AE];
        est_decision_AE = [est_decision_AE ; [TruePositive_thres_AE FalseNegative_thres_AE TrueNegative_thres_AE FalsePositive_thres_AE]];
    end  % end of "for L = 1:8"
    Aver_geometric_mean_LOOCV_autoencoder = geometric_mean_LOOCV_autoencoder/length(LOOCV_index_total);
    Aver_geometric_mean_LOOCV_omp = geometric_mean_LOOCV_omp/length(LOOCV_index_total);

    save([attack_type '_' num2str(NumberOfBenignInstancesPerDevice)])
end


%% udp
for NumberOfBenignInstancesPerDevice = [100 300 500 700]

    %-% set parameters
    HalfDataSet = 1;                               % if 1, then split benign set into two parts, otherwise split into three equal size sets
    % % NumberOfBenignInstancesPerDevice = 500;        % number of training instances used per IoT device to build the dictionary matrix

    % number of malicious training instances used per IoT device to build the dictionary matrix
% %     NumberOfMaliciousInstancesPerDevice = NumberOfBenignInstancesPerDevice*15/100;

    RandomTrainingSamples = 1;                      % 1: if randomly chosen instances (benign) are used, 0: sorted (chronologically) chosen instances are used
    RandomTestingBenignSamples = 1;                 % 1: if randomly chosen instances (benign) are used for testing, 0: sorted (chronologically) chosen instances are used
    RandomTestingMaliciousSamples = 1;              % 1: if randomly chosen testing malicious instances are used, 0: sorted (chronologically) chosen instances are used

    AllTestingBenignData = 0;                       % 0: if using "TestingSize_BenignInstancesPerDevice" number of instances per IoT device, 1: use the rest of benign data
    AllTestingMaliciousData = 0;                    % 0: if using "TestingSize_BenignInstancesPerDevice" number of instances per IoT device, 1: use the rest of malicious data

    TestingSize_BenignInstancesPerDevice = 1000;      % number of benign testing instances used per IoT device
    TestingSize_MaliciousInstancesPerDevice = 1000;   % number of malicious testing instances used per IoT device

    %% load benign IoT traffic data instances
    load_benignIoTtrafficData_v2;

    %% load malicious IoT traffic data
    % BASHLITE attack type
    % -- combo
    % -- junk
    % -- scan
    % -- tcp
    % -- udp
    attack_type = 'udp';
    load_maliciousIoTtrafficData;

    % concatenate all IoT malicious testing instances of all IoT devices: size 115x(Number_of_IoT_devices x TestingSize_BenignInstancesPerDevice)
    Test_MaliciousInstances = [MalDataTest_IoT_1_mal  MalDataTest_IoT_2_mal  MalDataTest_IoT_3_mal  MalDataTest_IoT_4_mal  MalDataTest_IoT_5_mal...
        MalDataTest_IoT_6_mal  MalDataTest_IoT_7_mal  MalDataTest_IoT_8_mal];


    %%
    LOOCV_index_total = 1:8;
    RHO_param = [0.01 0.5 1 2 3];    %%[0.001 0.01 0.1 0.5 1 1.5 2 2.5 3]; %%%[0.01 0.1 1 2 3];  % range of values of the parameter rho
    NumOfAtoms = [5 10 15 20 30];  % range of values of the possible number of atoms
    OMPepsilon = 0.001;

    NumOfAEnodes = [20 30 40 50 60];  % range of values of the hidden layer nodes in the AE
    NumberOfEpochs = 50;  % number of epochs considered during autoencoder training (it's not considered as a hyperparameter)

    CVfolds = 3;  % number of cross validation folds
    FlagPerWindow = 1;  % windowing process flag variable

    geometric_mean_LOOCV_omp = 0;
    geometric_mean_LOOCV_autoencoder = 0;
    TPR_omp = [];
    FPR_omp = [];
    TPR_AE = [];
    FPR_AE = [];

    est_decision_OMP = [];
    est_decision_AE = [];
    for L = 1:8  % leave-one-subject-out CV approach (LOOCV)
        LOOCV_index_current = setdiff(LOOCV_index_total, L);

        % the matrix "BenignData_subject_L" contains the benign data of the current IoT device used later during testing (not during training)
        eval(['BenignData_subject_L = transpose(BenignDataTrain_IoT_' num2str(L) ');'])

        BenignData = [];  % the matrix "BenignData" contains the benign data of the rest IoT devices used for training (not during testing)
        for kL = LOOCV_index_current
            eval(['BenignData = [BenignData  transpose(BenignDataTrain_IoT_' num2str(kL) ')];'])
        end
        N = size(BenignData, 2);  % this is the total number of benign instances that we have (during model building)
        indices = crossvalind('Kfold', N, CVfolds);  % divide training set into CVfolds random subsets

        main_IoTbotnetAttackDetection_CV_tuning_AutoEncoder_win;  % CV tuning parameters, find best reconstruction thresholds for Auto-Encoder method
        main_IoTbotnetAttackDetection_CV_tuning_win;  % CV tuning parameters, find best reconstruction thresholds for sparse-OMP method

        %% real-data performance evaluation: test IoT botnet attack detection
        AllTestInstances = [BenignData_subject_L  Test_MaliciousInstances];  % contains all test instances used for evaluation
        Dict = normcols(BenignData);
        Actual = [ones(1,size(BenignData_subject_L,2))  zeros(1,size(Test_MaliciousInstances,2))];

        main_IoTbotnetAttackDetection_PerfEval_AutoEncoder_win;  % performance evaluation for Autoencoder method (find geometric mean, and TPR, FPR)
        main_IoTbotnetAttackDetection_PerfEval_win;  % performance evaluation for sparse-OMP method (find geometric mean, and TPR, FPR)

        geometric_mean_LOOCV_omp = geometric_mean_LOOCV_omp + sqrt(TPR_thres*(1-FPR_thres));
        TPR_omp = [TPR_omp  TPR_thres];
        FPR_omp = [FPR_omp  FPR_thres];
        est_decision_OMP = [est_decision_OMP ; [TruePositive_thres FalseNegative_thres TrueNegative_thres FalsePositive_thres]];

        geometric_mean_LOOCV_autoencoder = geometric_mean_LOOCV_autoencoder + sqrt(TPR_thres_AE*(1-FPR_thres_AE));
        TPR_AE = [TPR_AE  TPR_thres_AE];
        FPR_AE = [FPR_AE  FPR_thres_AE];
        est_decision_AE = [est_decision_AE ; [TruePositive_thres_AE FalseNegative_thres_AE TrueNegative_thres_AE FalsePositive_thres_AE]];
    end  % end of "for L = 1:8"
    Aver_geometric_mean_LOOCV_autoencoder = geometric_mean_LOOCV_autoencoder/length(LOOCV_index_total);
    Aver_geometric_mean_LOOCV_omp = geometric_mean_LOOCV_omp/length(LOOCV_index_total);

    save([attack_type '_' num2str(NumberOfBenignInstancesPerDevice)])
end


rmpath(genpath('E:\Christos_files\XRHSTOS\PhD\CS reconstruction codes\ompbox'))
rmpath(genpath('E:\Christos_files\XRHSTOS\PhD\CS reconstruction codes\spams-matlab'))
rmpath(genpath('E:\Christos_files\XRHSTOS\PhD\CS reconstruction codes\smallbox_2.0')) % added for normcols.m function

kk = 111;
