% Display Correlation coefficients on tract profiles
% Originally written by Avantika Mathur 07/10/2024
% Edited for Home Literacy Environment Analyses - Alisha B. Compton 
% 11 IFOF, 13 ILF, 15 SLF, 19 AF

%% Make Tract Profiles 
sub_dirs = '/gpfs51/dors2/gpc/JamesBooth/JBooth-Lab/BDL/Alisha/ELP_DTI/FullParticipants/sub-5091/ses-5/dwi_analysis/dtitrilin';
% Load the cleaned segmented fibers for the first control subject
fg = dtiReadFibers(fullfile(sub_dirs,'fibers','MoriGroups_clean_D5_L4.mat'));
% Load the subject's dt6 file
dt = dtiLoadDt6(fullfile(sub_dirs,'dt6.mat'));

% Compute Tract Profiles with 100 nodes
numNodes = 100;
[fa, md, rd, ad, cl, volume, TractProfile] = AFQ_ComputeTractProperties(fg,dt,numNodes);

%% Display of partial correlation results IFOF-100
%r  is the correlation value and p in the significance of the partial
% add these values to the tract profile
TractProfile(11) = AFQ_TractProfileSet(TractProfile(11),'vals','significant_r',significant_r_IFOF5_100(1,:));
TractProfile(11) = AFQ_TractProfileSet(TractProfile(11),'vals','p',p_IFOF5_100(1,:));

% Render
cmap = 'hot';
crange = [0 0.05]; % p - value
numfibers = 200;
AFQ_RenderFibers(fg(11),'color',[.8 .8 1],'tractprofile',TractProfile(11),...
    'val','p','numfibers',numfibers,'cmap',cmap,'crange',crange,...
    'radius',[1 6]);

% Render sig correlation coeff
cmap = [0.9 0.9 0.9; colormap('autumn')];
colormap(cmap);
crange = [0 1]; % r - value
numfibers = 200;
AFQ_RenderFibers(fg(11),'color',[.8 .8 1],'tractprofile',TractProfile(11),...
    'val','significant_r','numfibers',numfibers,'cmap',cmap,'crange',crange,...
    'radius',[1 6]);
grid off

%% Reload relevant paths and data
% add AFQ and script paths
addpath(genpath('/gpfs51/dors2/gpc/JamesBooth/JBooth-Lab/BDL/DTI_Tools/AFQ-1.2'));
addpath(genpath('/gpfs51/dors2/gpc/JamesBooth/JBooth-Lab/BDL/DTI_Tools/vistasoft-master'));
addpath('/gpfs51/dors2/gpc/JamesBooth/JBooth-Lab/BDL/LabCode/typical_data_analysis/spm12');   
addpath '/gpfs51/dors2/gpc/JamesBooth/JBooth-Lab/BDL/Alisha/ELP_DTI/FullParticipants/afq_ses5' % add AFQ path select ses-5/ses-7
addpath '/gpfs51/dors2/gpc/JamesBooth/JBooth-Lab/BDL/Alisha/ELP_DTI/Scripts' %add Scripts

% Load the variables from AFQ_100.mat to matlab workspace - from the relevant session path
% selected above
load('All_afq_100.mat')

% Get FA values of 100 nodes of tracts of interest - 11 IFOF, 13 ILF, 15 SLF, 19 AF.
data_AF_100 = AFQ_get(afq,'left Arcuate', 'fa');
data_IFOF_100 = AFQ_get(afq,'left IFOF', 'fa');
data_ILF_100 = AFQ_get(afq,'left ILF', 'fa');
data_SLF_100 = AFQ_get(afq,'left SLF', 'fa');

% Load FA of Left IFOF
x100 = data_IFOF_100; % FA of arcuate at 100 nodes

%Extract 30 from each
% Specify the column numbers you want to extract (e.g., columns 2, 4, and 6)
columnsToExtractAF = [33:40,66:87];
columnsToExtractSLF = [58:84,98:100];
columnsToExtractIFOF = [3:5,10:12,21:24,32:34,69:72,81:84,88:91,93:99];
columnsToExtractILF = [1:11,33:40,52:56,92:97];
% Create a new double array using the specified column numbers
data_AF_Isolated = data_AF_100(:, columnsToExtractAF);
data_SLF_Isolated = data_SLF_100(:, columnsToExtractSLF);
data_IFOF_Isolated = data_IFOF_100(:, columnsToExtractIFOF);
data_ILF_Isolated = data_ILF_100(:, columnsToExtractILF);

%% Display mask of IFOF nodes
mask = zeros(1,100);
mask(:,columnsToExtractIFOF) = 1;

% add values to the tract profile
TractProfile(11) = AFQ_TractProfileSet(TractProfile(11),'vals','mask',mask(1,:));

% Render sig correlation coeff
cmap = [0.9 0.9 0.9; colormap('cool')];
colormap(cmap);
crange = [0 1]; % r - value
numfibers = 200;
AFQ_RenderFibers(fg(11),'color',[.8 .8 1],'tractprofile',TractProfile(11),...
    'val','mask','numfibers',numfibers,'cmap',cmap,'crange',crange,...
    'radius',[1 6]);
grid off

%%Display p and r values for partial correlation results within mask of ~30 nodes

IFOF5_isomapped_r = zeros(1,100);
IFOF5_isomapped_p = ones(1,100);

for i = 1:32
    col = columnsToExtractIFOF(i);
    value_p = p_IFOF5(i);
    value_r = significant_r_IFOF5(i);
    
    IFOF5_isomapped_p(:, col) = value_p;
    IFOF5_isomapped_r(:, col) = value_r;
end


TractProfile(11) = AFQ_TractProfileSet(TractProfile(11),'vals','significant_r',IFOF5_isomapped_r(1,:));
TractProfile(11) = AFQ_TractProfileSet(TractProfile(11),'vals','p',IFOF5_isomapped_p(1,:));

% Render
cmap = 'hot';
crange = [0 0.05]; % p - value
numfibers = 200;
AFQ_RenderFibers(fg(11),'color',[.8 .8 1],'tractprofile',TractProfile(11),...
    'val','p','numfibers',numfibers,'cmap',cmap,'crange',crange,...
    'radius',[1 6]);

% Render sig correlation coeff
cmap = [0.9 0.9 0.9; colormap('autumn')];
colormap(cmap);
crange = [0 0.5]; % r - value
numfibers = 200;
AFQ_RenderFibers(fg(11),'color',[.8 .8 1],'tractprofile',TractProfile(11),...
    'val','significant_r','numfibers',numfibers,'cmap',cmap,'crange',crange,...
    'radius',[1 6]);
grid off

