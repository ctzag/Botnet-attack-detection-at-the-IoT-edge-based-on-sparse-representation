
% In the current script file, we load the benign instances corresponding
% to each IoT device. The last device does contain any instances due to UCI
% repository problems, so we don't take into consideration the specific IoT
% device.


%% load IoT device 1 benign instances
% % dataTbl = importfile('E:\Christos_files\XRHSTOS\post-doc Crete\SEMIoTICS\DataSets\detection_of_IoT_botnet_attacks_N_BaIoT Data Set\Danmini_Doorbell\bengin_traffic.csv', true, '', ',');
% % dataTbl = table2array(dataTbl);

% to avoid loading benign traffic data instances during each run, we can save offline the matrix and simply load it when necessary
load('..\Danmini_Doorbell_benign')
[r, ~] = size(dataTbl);

if HalfDataSet == 0
    rows = round(r/3);  % isolate the first one-third part of the benign data matrix as "training data"
else
    rows = round(r/2);  % isolate the first half part of the benign data matrix as "training data"
end
if RandomTrainingSamples == 1
    rpr = randperm(rows);
    tmp = rpr(1:NumberOfBenignInstancesPerDevice);
    tmp = sort(tmp);
    BenignDataTrain_IoT_1 = dataTbl(tmp,:);  % use random NumberOfBenignInstancesPerDevice instances as "training data" (in chronological order)
else
    rpr = rows:-1:1;
    BenignDataTrain_IoT_1 = dataTbl(rpr(1:NumberOfBenignInstancesPerDevice),:);  % use the last NumberOfBenignInstancesPerDevice instances as "training data"
end
if AllTestingBenignData == 0
    if HalfDataSet == 0
        tmp = ((2*rows+1) : (2*rows)+TestingSize_BenignInstancesPerDevice);  % select the first "TestingSize_BenignInstancesPerDevice" instances of the last one-third part of benign data
        BenignDataTesting_IoT_1 = dataTbl(tmp,:);
    else
        if RandomTestingBenignSamples == 0
            tmp = ((rows+1) : (rows)+TestingSize_BenignInstancesPerDevice);  % select the first "TestingSize_BenignInstancesPerDevice" instances of the second half part of benign data
            BenignDataTesting_IoT_1 = dataTbl(tmp,:); 
        elseif RandomTestingBenignSamples == 1
            bb = rows+1:r;
            tmpTest = bb(randperm(length(bb)));
            tmpTest = tmpTest(1:TestingSize_BenignInstancesPerDevice);
            tmpTest = sort(tmpTest);
            BenignDataTesting_IoT_1 = dataTbl(tmpTest,:); 
        end
    end
else
    if HalfDataSet == 0
        BenignDataTesting_IoT_1 = dataTbl(2*rows+1:3*rows,:);  % select all the last one-third part of benign data instances
    else
        BenignDataTesting_IoT_1 = dataTbl(rows+1:end,:);  % select all the second half part of benign data instances
    end
end
clear dataTbl rpr

%% load IoT device 2 benign instances
% dataTbl = importfile('E:\Christos_files\XRHSTOS\post-doc Crete\SEMIoTICS\DataSets\detection_of_IoT_botnet_attacks_N_BaIoT Data Set\Ecobee_Thermostat\bengin_traffic.csv', true, '', ',');
% dataTbl = table2array(dataTbl);

% to avoid loading benign traffic data instances during each run, we can save offline the matrix and simply load it when necessary
load('..\Ecobee_Thermostat_benign')
[r, ~] = size(dataTbl);

if HalfDataSet == 0
    rows = round(r/3);  % isolate the first one-third part of the benign data matrix as "training data"
else
    rows = round(r/2);  % isolate the first half part of the benign data matrix as "training data"
end
if RandomTrainingSamples == 1
    rpr = randperm(rows);
    tmp = rpr(1:NumberOfBenignInstancesPerDevice);
    tmp = sort(tmp);
    BenignDataTrain_IoT_2 = dataTbl(tmp,:);  % use random NumberOfBenignInstancesPerDevice instances as "training data" (in chronological order)
else
    rpr = rows:-1:1;
    BenignDataTrain_IoT_2 = dataTbl(rpr(1:NumberOfBenignInstancesPerDevice),:);  % use the last NumberOfBenignInstancesPerDevice instances as "training data"
end
if AllTestingBenignData == 0
    if HalfDataSet == 0
        tmp = ((2*rows+1) : (2*rows)+TestingSize_BenignInstancesPerDevice);  % select the first "TestingSize_BenignInstancesPerDevice" instances of the last one-third part of benign data
        BenignDataTesting_IoT_2 = dataTbl(tmp,:);
    else
        if RandomTestingBenignSamples == 0
            tmp = ((rows+1) : (rows)+TestingSize_BenignInstancesPerDevice);  % select the first "TestingSize_BenignInstancesPerDevice" instances of the second half part of benign data
            BenignDataTesting_IoT_2 = dataTbl(tmp,:); 
        elseif RandomTestingBenignSamples == 1
            bb = rows+1:r;
            tmpTest = bb(randperm(length(bb)));
            tmpTest = tmpTest(1:TestingSize_BenignInstancesPerDevice);
            tmpTest = sort(tmpTest);
            BenignDataTesting_IoT_2 = dataTbl(tmpTest,:); 
        end
    end
else
    if HalfDataSet == 0
        BenignDataTesting_IoT_2 = dataTbl(2*rows+1:3*rows,:);  % select all the last one-third part of benign data instances
    else
        BenignDataTesting_IoT_2 = dataTbl(rows+1:end,:);  % select all the second half part of benign data instances
    end
end
clear dataTbl rpr

%% load IoT device 3 benign instances
% dataTbl = importfile('E:\Christos_files\XRHSTOS\post-doc Crete\SEMIoTICS\DataSets\detection_of_IoT_botnet_attacks_N_BaIoT Data Set\Ennio_Doorbell\bengin_traffic.csv', true, '', ',');
% dataTbl = table2array(dataTbl);

% to avoid loading benign traffic data instances during each run, we can save offline the matrix and simply load it when necessary
load('..\Ennio_Doorbell_benign')
[r, ~] = size(dataTbl);

if HalfDataSet == 0
    rows = round(r/3);  % isolate the first one-third part of the benign data matrix as "training data"
else
    rows = round(r/2);  % isolate the first half part of the benign data matrix as "training data"
end
if RandomTrainingSamples == 1
    rpr = randperm(rows);
    tmp = rpr(1:NumberOfBenignInstancesPerDevice);
    tmp = sort(tmp);
    BenignDataTrain_IoT_3 = dataTbl(tmp,:);  % use random NumberOfBenignInstancesPerDevice instances as "training data" (in chronological order)
else
    rpr = rows:-1:1;
    BenignDataTrain_IoT_3 = dataTbl(rpr(1:NumberOfBenignInstancesPerDevice),:);  % use the last NumberOfBenignInstancesPerDevice instances as "training data"
end
if AllTestingBenignData == 0
    if HalfDataSet == 0
        tmp = ((2*rows+1) : (2*rows)+TestingSize_BenignInstancesPerDevice);  % select the first "TestingSize_BenignInstancesPerDevice" instances of the last one-third part of benign data
        BenignDataTesting_IoT_3 = dataTbl(tmp,:);
    else
        if RandomTestingBenignSamples == 0
            tmp = ((rows+1) : (rows)+TestingSize_BenignInstancesPerDevice);  % select the first "TestingSize_BenignInstancesPerDevice" instances of the second half part of benign data
            BenignDataTesting_IoT_3 = dataTbl(tmp,:); 
        elseif RandomTestingBenignSamples == 1
            bb = rows+1:r;
            tmpTest = bb(randperm(length(bb)));
            tmpTest = tmpTest(1:TestingSize_BenignInstancesPerDevice);
            tmpTest = sort(tmpTest);
            BenignDataTesting_IoT_3 = dataTbl(tmpTest,:); 
        end
    end
else
    if HalfDataSet == 0
        BenignDataTesting_IoT_3 = dataTbl(2*rows+1:3*rows,:);  % select all the last one-third part of benign data instances
    else
        BenignDataTesting_IoT_3 = dataTbl(rows+1:end,:);  % select all the second half part of benign data instances
    end
end
clear dataTbl rpr

%% load IoT device 4 benign instances
% dataTbl = importfile('E:\Christos_files\XRHSTOS\post-doc Crete\SEMIoTICS\DataSets\detection_of_IoT_botnet_attacks_N_BaIoT Data Set\Philips_B120N10_Baby_Monitor\bengin_traffic.csv', true, '', ',');
% dataTbl = table2array(dataTbl);

% to avoid loading benign traffic data instances during each run, we can save offline the matrix and simply load it when necessary
load('..\Philips_B120N10_Baby_Monitor_benign')
[r, ~] = size(dataTbl);

if HalfDataSet == 0
    rows = round(r/3);  % isolate the first one-third part of the benign data matrix as "training data"
else
    rows = round(r/2);  % isolate the first half part of the benign data matrix as "training data"
end
if RandomTrainingSamples == 1
    rpr = randperm(rows);
    tmp = rpr(1:NumberOfBenignInstancesPerDevice);
    tmp = sort(tmp);
    BenignDataTrain_IoT_4 = dataTbl(tmp,:);  % use random NumberOfBenignInstancesPerDevice instances as "training data" (in chronological order)
else
    rpr = rows:-1:1;
    BenignDataTrain_IoT_4 = dataTbl(rpr(1:NumberOfBenignInstancesPerDevice),:);  % use the last NumberOfBenignInstancesPerDevice instances as "training data"
end
if AllTestingBenignData == 0
    if HalfDataSet == 0
        tmp = ((2*rows+1) : (2*rows)+TestingSize_BenignInstancesPerDevice);  % select the first "TestingSize_BenignInstancesPerDevice" instances of the last one-third part of benign data
        BenignDataTesting_IoT_4 = dataTbl(tmp,:);
    else
        if RandomTestingBenignSamples == 0
            tmp = ((rows+1) : (rows)+TestingSize_BenignInstancesPerDevice);  % select the first "TestingSize_BenignInstancesPerDevice" instances of the second half part of benign data
            BenignDataTesting_IoT_4 = dataTbl(tmp,:); 
        elseif RandomTestingBenignSamples == 1
            bb = rows+1:r;
            tmpTest = bb(randperm(length(bb)));
            tmpTest = tmpTest(1:TestingSize_BenignInstancesPerDevice);
            tmpTest = sort(tmpTest);
            BenignDataTesting_IoT_4 = dataTbl(tmpTest,:); 
        end
    end
else
    if HalfDataSet == 0
        BenignDataTesting_IoT_4 = dataTbl(2*rows+1:3*rows,:);  % select all the last one-third part of benign data instances
    else
        BenignDataTesting_IoT_4 = dataTbl(rows+1:end,:);  % select all the second half part of benign data instances
    end
end
clear dataTbl rpr

%% load IoT device 5 benign instances
% dataTbl = importfile('E:\Christos_files\XRHSTOS\post-doc Crete\SEMIoTICS\DataSets\detection_of_IoT_botnet_attacks_N_BaIoT Data Set\Provision_PT_737E_Security_Camera\bengin_traffic.csv', true, '', ',');
% dataTbl = table2array(dataTbl);

% to avoid loading benign traffic data instances during each run, we can save offline the matrix and simply load it when necessary
load('..\Provision_PT_737E_Security_Camera_benign')
[r, ~] = size(dataTbl);

if HalfDataSet == 0
    rows = round(r/3);  % isolate the first one-third part of the benign data matrix as "training data"
else
    rows = round(r/2);  % isolate the first half part of the benign data matrix as "training data"
end
if RandomTrainingSamples == 1
    rpr = randperm(rows);
    tmp = rpr(1:NumberOfBenignInstancesPerDevice);
    tmp = sort(tmp);
    BenignDataTrain_IoT_5 = dataTbl(tmp,:);  % use random NumberOfBenignInstancesPerDevice instances as "training data" (in chronological order)
else
    rpr = rows:-1:1;
    BenignDataTrain_IoT_5 = dataTbl(rpr(1:NumberOfBenignInstancesPerDevice),:);  % use the last NumberOfBenignInstancesPerDevice instances as "training data"
end
if AllTestingBenignData == 0
    if HalfDataSet == 0
        tmp = ((2*rows+1) : (2*rows)+TestingSize_BenignInstancesPerDevice);  % select the first "TestingSize_BenignInstancesPerDevice" instances of the last one-third part of benign data
        BenignDataTesting_IoT_5 = dataTbl(tmp,:);
    else
        if RandomTestingBenignSamples == 0
            tmp = ((rows+1) : (rows)+TestingSize_BenignInstancesPerDevice);  % select the first "TestingSize_BenignInstancesPerDevice" instances of the second half part of benign data
            BenignDataTesting_IoT_5 = dataTbl(tmp,:); 
        elseif RandomTestingBenignSamples == 1
            bb = rows+1:r;
            tmpTest = bb(randperm(length(bb)));
            tmpTest = tmpTest(1:TestingSize_BenignInstancesPerDevice);
            tmpTest = sort(tmpTest);
            BenignDataTesting_IoT_5 = dataTbl(tmpTest,:); 
        end
    end
else
    if HalfDataSet == 0
        BenignDataTesting_IoT_5 = dataTbl(2*rows+1:3*rows,:);  % select all the last one-third part of benign data instances
    else
        BenignDataTesting_IoT_5 = dataTbl(rows+1:end,:);  % select all the second half part of benign data instances
    end
end
clear dataTbl rpr

%% load IoT device 6 benign instances
% dataTbl = importfile('E:\Christos_files\XRHSTOS\post-doc Crete\SEMIoTICS\DataSets\detection_of_IoT_botnet_attacks_N_BaIoT Data Set\Provision_PT_838_Security_Camera\bengin_traffic.csv', true, '', ',');
% dataTbl = table2array(dataTbl);

% to avoid loading benign traffic data instances during each run, we can save offline the matrix and simply load it when necessary
load('..\Provision_PT_838_Security_Camera_benign')
[r, ~] = size(dataTbl);

if HalfDataSet == 0
    rows = round(r/3);  % isolate the first one-third part of the benign data matrix as "training data"
else
    rows = round(r/2);  % isolate the first half part of the benign data matrix as "training data"
end
if RandomTrainingSamples == 1
    rpr = randperm(rows);
    tmp = rpr(1:NumberOfBenignInstancesPerDevice);
    tmp = sort(tmp);
    BenignDataTrain_IoT_6 = dataTbl(tmp,:);  % use random NumberOfBenignInstancesPerDevice instances as "training data" (in chronological order)
else
    rpr = rows:-1:1;
    BenignDataTrain_IoT_6 = dataTbl(rpr(1:NumberOfBenignInstancesPerDevice),:);  % use the last NumberOfBenignInstancesPerDevice instances as "training data"
end
if AllTestingBenignData == 0
    if HalfDataSet == 0
        tmp = ((2*rows+1) : (2*rows)+TestingSize_BenignInstancesPerDevice);  % select the first "TestingSize_BenignInstancesPerDevice" instances of the last one-third part of benign data
        BenignDataTesting_IoT_6 = dataTbl(tmp,:);
    else
        if RandomTestingBenignSamples == 0
            tmp = ((rows+1) : (rows)+TestingSize_BenignInstancesPerDevice);  % select the first "TestingSize_BenignInstancesPerDevice" instances of the second half part of benign data
            BenignDataTesting_IoT_6 = dataTbl(tmp,:); 
        elseif RandomTestingBenignSamples == 1
            bb = rows+1:r;
            tmpTest = bb(randperm(length(bb)));
            tmpTest = tmpTest(1:TestingSize_BenignInstancesPerDevice);
            tmpTest = sort(tmpTest);
            BenignDataTesting_IoT_6 = dataTbl(tmpTest,:); 
        end
    end
else
    if HalfDataSet == 0
        BenignDataTesting_IoT_6 = dataTbl(2*rows+1:3*rows,:);  % select all the last one-third part of benign data instances
    else
        BenignDataTesting_IoT_6 = dataTbl(rows+1:end,:);  % select all the second half part of benign data instances
    end
end
clear dataTbl rpr

%% load IoT device 7 benign instances
% dataTbl = importfile('E:\Christos_files\XRHSTOS\post-doc Crete\SEMIoTICS\DataSets\detection_of_IoT_botnet_attacks_N_BaIoT Data Set\Samsung_SNH_1011_N_Webcam\bengin_traffic.csv', true, '', ',');
% dataTbl = table2array(dataTbl);

% to avoid loading benign traffic data instances during each run, we can save offline the matrix and simply load it when necessary
load('..\Samsung_SNH_1011_N_Webcam_benign')
[r, ~] = size(dataTbl);

if HalfDataSet == 0
    rows = round(r/3);  % isolate the first one-third part of the benign data matrix as "training data"
else
    rows = round(r/2);  % isolate the first half part of the benign data matrix as "training data"
end
if RandomTrainingSamples == 1
    rpr = randperm(rows);
    tmp = rpr(1:NumberOfBenignInstancesPerDevice);
    tmp = sort(tmp);
    BenignDataTrain_IoT_7 = dataTbl(tmp,:);  % use random NumberOfBenignInstancesPerDevice instances as "training data" (in chronological order)
else
    rpr = rows:-1:1;
    BenignDataTrain_IoT_7 = dataTbl(rpr(1:NumberOfBenignInstancesPerDevice),:);  % use the last NumberOfBenignInstancesPerDevice instances as "training data"
end
if AllTestingBenignData == 0
    if HalfDataSet == 0
        tmp = ((2*rows+1) : (2*rows)+TestingSize_BenignInstancesPerDevice);  % select the first "TestingSize_BenignInstancesPerDevice" instances of the last one-third part of benign data
        BenignDataTesting_IoT_7 = dataTbl(tmp,:);
    else
        if RandomTestingBenignSamples == 0
            tmp = ((rows+1) : (rows)+TestingSize_BenignInstancesPerDevice);  % select the first "TestingSize_BenignInstancesPerDevice" instances of the second half part of benign data
            BenignDataTesting_IoT_7 = dataTbl(tmp,:); 
        elseif RandomTestingBenignSamples == 1
            bb = rows+1:r;
            tmpTest = bb(randperm(length(bb)));
            tmpTest = tmpTest(1:TestingSize_BenignInstancesPerDevice);
            tmpTest = sort(tmpTest);
            BenignDataTesting_IoT_7 = dataTbl(tmpTest,:); 
        end
    end
else
    if HalfDataSet == 0
        BenignDataTesting_IoT_7 = dataTbl(2*rows+1:3*rows,:);  % select all the last one-third part of benign data instances
    else
        BenignDataTesting_IoT_7 = dataTbl(rows+1:end,:);  % select all the second half part of benign data instances
    end
end
clear dataTbl rpr

%% load IoT device 8 benign instances
% dataTbl = importfile('E:\Christos_files\XRHSTOS\post-doc Crete\SEMIoTICS\DataSets\detection_of_IoT_botnet_attacks_N_BaIoT Data Set\SimpleHome_XCS7_1002_WHT_Security_Camera\bengin_traffic.csv', true, '', ',');
% dataTbl = table2array(dataTbl);

% to avoid loading benign traffic data instances during each run, we can save offline the matrix and simply load it when necessary
load('..\SimpleHome_XCS7_1002_WHT_Security_Camera_benign')
[r, ~] = size(dataTbl);

if HalfDataSet == 0
    rows = round(r/3);  % isolate the first one-third part of the benign data matrix as "training data"
else
    rows = round(r/2);  % isolate the first half part of the benign data matrix as "training data"
end
if RandomTrainingSamples == 1
    rpr = randperm(rows);
    tmp = rpr(1:NumberOfBenignInstancesPerDevice);
    tmp = sort(tmp);
    BenignDataTrain_IoT_8 = dataTbl(tmp,:);  % use random NumberOfBenignInstancesPerDevice instances as "training data" (in chronological order)
else
    rpr = rows:-1:1;
    BenignDataTrain_IoT_8 = dataTbl(rpr(1:NumberOfBenignInstancesPerDevice),:);  % use the last NumberOfBenignInstancesPerDevice instances as "training data"
end
if AllTestingBenignData == 0
    if HalfDataSet == 0
        tmp = ((2*rows+1) : (2*rows)+TestingSize_BenignInstancesPerDevice);  % select the first "TestingSize_BenignInstancesPerDevice" instances of the last one-third part of benign data
        BenignDataTesting_IoT_8 = dataTbl(tmp,:);
    else
        if RandomTestingBenignSamples == 0
            tmp = ((rows+1) : (rows)+TestingSize_BenignInstancesPerDevice);  % select the first "TestingSize_BenignInstancesPerDevice" instances of the second half part of benign data
            BenignDataTesting_IoT_8 = dataTbl(tmp,:); 
        elseif RandomTestingBenignSamples == 1
            bb = rows+1:r;
            tmpTest = bb(randperm(length(bb)));
            tmpTest = tmpTest(1:TestingSize_BenignInstancesPerDevice);
            tmpTest = sort(tmpTest);
            BenignDataTesting_IoT_8 = dataTbl(tmpTest,:); 
        end
    end
else
    if HalfDataSet == 0
        BenignDataTesting_IoT_8 = dataTbl(2*rows+1:3*rows,:);  % select all the last one-third part of benign data instances
    else
        BenignDataTesting_IoT_8 = dataTbl(rows+1:end,:);  % select all the second half part of benign data instances
    end
end
clear dataTbl rpr

