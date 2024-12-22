% % function load_maliciousIoTtrafficData
% load malicious IoT traffic data
% BASHLITE
% -- combo
% -- junk
% -- scan
% -- tcp
% -- udp
%


% In the current script file, we load the malicious instances corresponding
% to each IoT device. According to the paper "N-BaIoT: Network-based Detection
% of IoT Botnet Attacks Using Deep Autoencoders", there are two types of
% attacks (Mirai and BASHLITE), and for each attack there are five subcategories
% of attacks (more details could be found in the paper).

% below we assume BASHLITE attack, COMBO sub-category

%% load IoT device 1 malicious instances
% dataTbl = importfile('E:\Christos_files\XRHSTOS\post-doc Crete\SEMIoTICS\DataSets\detection_of_IoT_botnet_attacks_N_BaIoT Data Set\Danmini_Doorbell\gafgyt_attacks\udp.csv', true, '', ',');
% dataTbl = table2array(dataTbl);

% to avoid loading malicious traffic data instances during each run, we can save offline the matrix and simply load it when necessary
load(['..\Danmini_Doorbell_gafgyt_attacks_' attack_type])
[rows, ~] = size(dataTbl);
if RandomTestingMaliciousSamples == 1
    rpr = randperm(rows);
else
    rpr = round(rows/2):rows;
end
if AllTestingMaliciousData == 0
    MalDataTest_IoT_1_mal = dataTbl(rpr(1:TestingSize_MaliciousInstancesPerDevice),:).';
else
    MalDataTest_IoT_1_mal = dataTbl.';
end
clear dataTbl rpr

%% load IoT device 2 malicious instances
% dataTbl = importfile('E:\Christos_files\XRHSTOS\post-doc Crete\SEMIoTICS\DataSets\detection_of_IoT_botnet_attacks_N_BaIoT Data Set\Ecobee_Thermostat\gafgyt_attacks\udp.csv', true, '', ',');
% dataTbl = table2array(dataTbl);

% to avoid loading malicious traffic data instances during each run, we can save offline the matrix and simply load it when necessary
load(['..\Ecobee_Thermostat_gafgyt_attacks_' attack_type])
[rows, ~] = size(dataTbl);
if RandomTestingMaliciousSamples == 1
    rpr = randperm(rows);
else
    rpr = round(rows/2):rows;
end
if AllTestingMaliciousData == 0
    MalDataTest_IoT_2_mal = dataTbl(rpr(1:TestingSize_MaliciousInstancesPerDevice),:).';
else
    MalDataTest_IoT_2_mal = dataTbl.';
end
clear dataTbl rpr

%% load IoT device 3 malicious instances
% dataTbl = importfile('E:\Christos_files\XRHSTOS\post-doc Crete\SEMIoTICS\DataSets\detection_of_IoT_botnet_attacks_N_BaIoT Data Set\Ennio_Doorbell\gafgyt_attacks\udp.csv', true, '', ',');
% dataTbl = table2array(dataTbl);

% to avoid loading malicious traffic data instances during each run, we can save offline the matrix and simply load it when necessary
load(['..\Ennio_Doorbell_gafgyt_attacks_' attack_type])
[rows, ~] = size(dataTbl);
if RandomTestingMaliciousSamples == 1
    rpr = randperm(rows);
else
    rpr = round(rows/2):rows;
end
if AllTestingMaliciousData == 0
    MalDataTest_IoT_3_mal = dataTbl(rpr(1:TestingSize_MaliciousInstancesPerDevice),:).';
else
    MalDataTest_IoT_3_mal = dataTbl.';
end
clear dataTbl rpr

%% load IoT device 4 malicious instances
% dataTbl = importfile('E:\Christos_files\XRHSTOS\post-doc Crete\SEMIoTICS\DataSets\detection_of_IoT_botnet_attacks_N_BaIoT Data Set\Philips_B120N10_Baby_Monitor\gafgyt_attacks\udp.csv', true, '', ',');
% dataTbl = table2array(dataTbl);

% to avoid loading malicious traffic data instances during each run, we can save offline the matrix and simply load it when necessary
load(['..\Philips_B120N10_Baby_Monitor_gafgyt_attacks_' attack_type])
[rows, ~] = size(dataTbl);
if RandomTestingMaliciousSamples == 1
    rpr = randperm(rows);
else
    rpr = round(rows/2):rows;
end
if AllTestingMaliciousData == 0
    MalDataTest_IoT_4_mal = dataTbl(rpr(1:TestingSize_MaliciousInstancesPerDevice),:).';
else
    MalDataTest_IoT_4_mal = dataTbl.';
end
clear dataTbl rpr

%% load IoT device 5 malicious instances
% dataTbl = importfile('E:\Christos_files\XRHSTOS\post-doc Crete\SEMIoTICS\DataSets\detection_of_IoT_botnet_attacks_N_BaIoT Data Set\Provision_PT_737E_Security_Camera\gafgyt_attacks\udp.csv', true, '', ',');
% dataTbl = table2array(dataTbl);

% to avoid loading malicious traffic data instances during each run, we can save offline the matrix and simply load it when necessary
load(['..\Provision_PT_737E_Security_Camera_gafgyt_attacks_' attack_type])
[rows, ~] = size(dataTbl);
if RandomTestingMaliciousSamples == 1
    rpr = randperm(rows);
else
    rpr = round(rows/2):rows;
end
if AllTestingMaliciousData == 0
    MalDataTest_IoT_5_mal = dataTbl(rpr(1:TestingSize_MaliciousInstancesPerDevice),:).';
else
    MalDataTest_IoT_5_mal = dataTbl.';
end
clear dataTbl rpr

%% load IoT device 6 malicious instances
% dataTbl = importfile('E:\Christos_files\XRHSTOS\post-doc Crete\SEMIoTICS\DataSets\detection_of_IoT_botnet_attacks_N_BaIoT Data Set\Provision_PT_838_Security_Camera\gafgyt_attacks\udp.csv', true, '', ',');
% dataTbl = table2array(dataTbl);

% to avoid loading malicious traffic data instances during each run, we can save offline the matrix and simply load it when necessary
load(['..\Provision_PT_838_Security_Camera_gafgyt_attacks_' attack_type])
[rows, ~] = size(dataTbl);
if RandomTestingMaliciousSamples == 1
    rpr = randperm(rows);
else
    rpr = round(rows/2):rows;
end
if AllTestingMaliciousData == 0
    MalDataTest_IoT_6_mal = dataTbl(rpr(1:TestingSize_MaliciousInstancesPerDevice),:).';
else
    MalDataTest_IoT_6_mal = dataTbl.';
end
clear dataTbl rpr

%% load IoT device 7 malicious instances
% dataTbl = importfile('E:\Christos_files\XRHSTOS\post-doc Crete\SEMIoTICS\DataSets\detection_of_IoT_botnet_attacks_N_BaIoT Data Set\Samsung_SNH_1011_N_Webcam\gafgyt_attacks\udp.csv', true, '', ',');
% dataTbl = table2array(dataTbl);

% to avoid loading malicious traffic data instances during each run, we can save offline the matrix and simply load it when necessary
load(['..\Samsung_SNH_1011_N_Webcam_gafgyt_attacks_' attack_type])
[rows, ~] = size(dataTbl);
if RandomTestingMaliciousSamples == 1
    rpr = randperm(rows);
else
    rpr = round(rows/2):rows;
end
if AllTestingMaliciousData == 0
    MalDataTest_IoT_7_mal = dataTbl(rpr(1:TestingSize_MaliciousInstancesPerDevice),:).';
else
    MalDataTest_IoT_7_mal = dataTbl.';
end
clear dataTbl rpr

%% load IoT device 8 malicious instances
% dataTbl = importfile('E:\Christos_files\XRHSTOS\post-doc Crete\SEMIoTICS\DataSets\detection_of_IoT_botnet_attacks_N_BaIoT Data Set\SimpleHome_XCS7_1002_WHT_Security_Camera\gafgyt_attacks\udp.csv', true, '', ',');
% dataTbl = table2array(dataTbl);

% to avoid loading malicious traffic data instances during each run, we can save offline the matrix and simply load it when necessary
load(['..\SimpleHome_XCS7_1002_WHT_Security_Camera_gafgyt_attacks_' attack_type])
[rows, ~] = size(dataTbl);
if RandomTestingMaliciousSamples == 1
    rpr = randperm(rows);
else
    rpr = round(rows/2):rows;
end
if AllTestingMaliciousData == 0
    MalDataTest_IoT_8_mal = dataTbl(rpr(1:TestingSize_MaliciousInstancesPerDevice),:).';
else
    MalDataTest_IoT_8_mal = dataTbl.';
end
clear dataTbl rpr

% % %% load IoT device 9 malicious instances
% % dataTbl = importfile('E:\Christos_files\XRHSTOS\post-doc Crete\SEMIoTICS\DataSets\detection_of_IoT_botnet_attacks_N_BaIoT Data Set\SimpleHome_XCS7_1003_WHT_Security_Camera\gafgyt_attacks\combo.csv', true, '', ',');
% % dataTbl = table2array(dataTbl);
% % 
% % % to avoid loading malicious traffic data instances during each run, we can save offline the matrix and simply load it when necessary
% % % load('Provision_PT_838_Security_Camera_gafgyt_tcp')
% % [rows, ~] = size(dataTbl);
% % if RandomTestingMaliciousSamples == 1
% %     rpr = randperm(rows);
% % else
% %     rpr = round(rows/2):rows;
% % end
% % if AllTestingMaliciousData == 0
% %     MalDataTest_IoT_9_mal = dataTbl(rpr(1:TestingSize_MaliciousInstancesPerDevice),:).';
% % else
% %     MalDataTest_IoT_9_mal = dataTbl.';
% % end
% % clear dataTbl rpr

kkk = 11;

