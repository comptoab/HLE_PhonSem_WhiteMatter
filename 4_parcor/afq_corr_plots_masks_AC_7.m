% Display Correlation coefficients on tract profiles
% Originally written by Avantika Mathur 07/10/2024
% Edited for Home Literacy Environment Analyses - Alisha B. Compton 
% 11 IFOF, 13 ILF, 15 SLF, 19 AF

%% Make Tract Profiles 
sub_dirs = '/gpfs51/dors2/gpc/JamesBooth/JBooth-Lab/BDL/Alisha/ELP_DTI/FullParticipants/sub-5091/ses-7/dwi_analysis/dtitrilin';
% Load the cleaned segmented fibers for the first control subject
fg = dtiReadFibers(fullfile(sub_dirs,'fibers','MoriGroups_clean_D5_L4.mat'));
% Load the subject's dt6 file
dt = dtiLoadDt6(fullfile(sub_dirs,'dt6.mat'));
% Compute Tract Profiles with 100 nodes
numNodes = 100;
[fa, md, rd, ad, cl, volume, TractProfile] = AFQ_ComputeTractProperties(fg,dt,numNodes);

% add AFQ and script paths
addpath(genpath('/gpfs51/dors2/gpc/JamesBooth/JBooth-Lab/BDL/DTI_Tools/AFQ-1.2'));
addpath(genpath('/gpfs51/dors2/gpc/JamesBooth/JBooth-Lab/BDL/DTI_Tools/vistasoft-master'));
addpath('/gpfs51/dors2/gpc/JamesBooth/JBooth-Lab/BDL/LabCode/typical_data_analysis/spm12');   
addpath '/gpfs51/dors2/gpc/JamesBooth/JBooth-Lab/BDL/Alisha/ELP_DTI/FullParticipants/afq_ses7' % add AFQ path select ses-5/ses-7
addpath '/gpfs51/dors2/gpc/JamesBooth/JBooth-Lab/BDL/Alisha/ELP_DTI/Scripts' %add Scripts

% Load the variables from AFQ_100.mat to matlab workspace - from the relevant session path
% selected above
load('All_afq_100.mat')

% Get FA values of 100 nodes of tracts of interest - 11 IFOF, 13 ILF, 15 SLF, 19 AF.
data_AF_100 = AFQ_get(afq,'left Arcuate', 'fa');
data_IFOF_100 = AFQ_get(afq,'left IFOF', 'fa');
data_ILF_100 = AFQ_get(afq,'left ILF', 'fa');
data_SLF_100 = AFQ_get(afq,'left SLF', 'fa');

%%Extract 30 from each
% Specify the column numbers you want to extract (e.g., columns 2, 4, and 6)
columnsToExtractAF = [13:16, 21:24, 49:52, 66:79, 94:100];
columnsToExtractSLF = [9:15, 35:54, 63:65];
columnsToExtractIFOF = [15:31, 51:57, 92:97];
columnsToExtractILF = [1:5, 51:64, 71:75, 82:84, 95:97];
% Create a new double array using the specified column numbers
data_AF_Isolated = data_AF_100(:, columnsToExtractAF);
data_SLF_Isolated = data_SLF_100(:, columnsToExtractSLF);
data_IFOF_Isolated = data_IFOF_100(:, columnsToExtractIFOF);
data_ILF_Isolated = data_ILF_100(:, columnsToExtractILF);

%% Left IFOF
% Chosen IFOF nodes
mask = zeros(1,100);
mask(:,columnsToExtractIFOF) = 1;

% add these values to the tract profile
TractProfile(11) = AFQ_TractProfileSet(TractProfile(11),'vals','mask',mask(1,:));
%TractProfile(11) = AFQ_TractProfileSet(TractProfile(11),'vals','p',p_IFOF5_100(1,:));

% Render
cmap = [0.9 0.9 0.9; colormap('cool')];
colormap(cmap);
crange = [0 1]; % r - value
numfibers = 200;
AFQ_RenderFibers(fg(11),'color',[.8 .8 1],'tractprofile',TractProfile(11),...
    'val','mask','numfibers',numfibers,'cmap',cmap,'crange',crange,...
    'radius',[1 6]);
grid off

%% Left ILF
%looks odd -can consider choosing different participant
% Chosen ILF nodes
mask = zeros(1,100);
mask(:,columnsToExtractILF) = 1;

% add these values to the tract profile
TractProfile(13) = AFQ_TractProfileSet(TractProfile(13),'vals','mask',mask(1,:));

% Render
cmap = [0.9 0.9 0.9; colormap('cool')];
colormap(cmap);
crange = [0 1]; % r - value
numfibers = 200;
AFQ_RenderFibers(fg(13),'color',[.8 .8 1],'tractprofile',TractProfile(13),...
    'val','mask','numfibers',numfibers,'cmap',cmap,'crange',crange,...
    'radius',[1 6]);
grid off

%% Left SLF
% Chosen SLF nodes
mask = zeros(1,100);
mask(:,columnsToExtractSLF) = 1;

% add these values to the tract profile
TractProfile(15) = AFQ_TractProfileSet(TractProfile(15),'vals','mask',mask(1,:));

% Render
cmap = [0.9 0.9 0.9; colormap('cool')];
colormap(cmap);
crange = [0 1]; % r - value
numfibers = 200;
AFQ_RenderFibers(fg(15),'color',[.8 .8 1],'tractprofile',TractProfile(15),...
    'val','mask','numfibers',numfibers,'cmap',cmap,'crange',crange,...
    'radius',[1 6]);
grid off

%% Left AF
% Chosen AF nodes
mask = zeros(1,100);
mask(:,columnsToExtractAF) = 1;

% add these values to the tract profile
TractProfile(19) = AFQ_TractProfileSet(TractProfile(19),'vals','mask',mask(1,:));

% Render
cmap = [0.9 0.9 0.9; colormap('cool')];
colormap(cmap);
crange = [0 1]; % r - value
numfibers = 200;
AFQ_RenderFibers(fg(19),'color',[.8 .8 1],'tractprofile',TractProfile(19),...
    'val','mask','numfibers',numfibers,'cmap',cmap,'crange',crange,...
    'radius',[1 6]);
grid off


