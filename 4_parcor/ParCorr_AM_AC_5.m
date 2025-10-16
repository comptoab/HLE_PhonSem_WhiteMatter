% Get Tract FA and compute partial correlation with Behavioral scores
% Originally written by Avantika Mathur 07/10/2024
% Edited for Home Literacy Environment Analyses - Alisha B. Compton 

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

% % Read Behavioral Data
data_info=['/gpfs51/dors2/gpc/JamesBooth/JBooth-Lab/BDL/Alisha/ELP_DTI/Scripts/idfile_afq_ses5_AC.xlsx']; %final_sample sheet, the subject column should have sub plus subject number.(e.g. sub-5003)
M = readtable(data_info, 'Sheet','SIDS_ses5_Parcorr');


%% Normality check
y = [M.CTOPP_2_EL_ScS]; % Predictor vector
a = [M.Age]; % Control
b = [M.daily_activities_1];% Predictor vector
c = [M.CELF_WC_ScS]; % Predictor vector
d = [M.SES_MotherEducation]; % Control
matrices = {data_AF_100,data_IFOF_100, data_ILF_100, data_SLF_100,y,a,b,c,d};
% Assume you have multiple matrices stored in a cell array 'matrices'
for i = 1:length(matrices)
    x = matrices{i};
    [h, p] = jbtest(x(:)); % Jarque-Bera test for normality
    if h == 0
        disp(['Matrix ', num2str(i), ' is normally distributed']);
    else
        disp(['Matrix ', num2str(i), ' is not normally distributed']);
    end
    % Alternatively, you can display the p-value
    disp(['p-value: ', num2str(p)]);
end

% The results indicate that only CTOPP Elision and CELF Word Classes are normally distributed, all the
% other variables are not normally distributed, thus we decide to use
% Spearman Correlations


%% Left AF
% The following codes runs partial correlation analysis of FA-AF (100
% nodes) with scaled Scores Elision
x100 = data_AF_100; % 

y = [M.CTOPP_2_EL_ScS]; % Predictor vector

% Correlation with AF and Phon
r = zeros(1,100);
p = zeros(1,100);
for i = 1:100
[r(i),p(i)] = corr(x100(:,i),y, 'rows','pairwise','Type','spearman');
end
% Compute a new vector that converts non-significant values in the 'r' vector to 0 and displays only significant values
significant_r = r;
significant_r(p > 0.050) = 0;
% Display significant_r if there are any values greater than 0
if any(significant_r > 0)
    [~, cols] = find(significant_r);
    disp(cols);
else
    disp('No significant values at uncorrected p <0.05');
end

%% Left SLF
% The following codes runs partial correlation analysis of FA-SLF (100
% nodes) with scaled scores Elision
x100 = data_SLF_100; % FA of arcuate at 100 nodes

y = [M.CTOPP_2_EL_ScS]; % Predictor vector

% Correlation with SLF and Phon
r = zeros(1,100);
p = zeros(1,100);
for i = 1:100
[r(i),p(i)] = corr(x100(:,i),y, 'rows','pairwise','Type','spearman');
end
% Compute a new vector that converts non-significant values in the 'r' vector to 0 and displays only significant values
significant_r = r;
significant_r(p > 0.050) = 0;
% Display significant_r if there are any values greater than 0
if any(significant_r > 0)
    [~, cols] = find(significant_r);
    disp(cols);
else
    disp('No significant values at uncorrected p <0.05');
end

%% Left IFOF
% The following codes runs partial correlation analysis of FA-IFOF (100
% nodes) with scaled scores Word Classes
x100 = data_IFOF_100; % FA of arcuate at 100 nodes

y = [M.CELF_WC_ScS]; % Predictor vector

% Correlation with AF and Phon
r = zeros(1,100);
p = zeros(1,100);
for i = 1:100
[r(i),p(i)] = corr(x100(:,i),y, 'rows','pairwise','Type','spearman');
end
% Compute a new vector that converts non-significant values in the 'r' vector to 0 and displays only significant values
significant_r = r;
significant_r(p > 0.050) = 0;
% Display significant_r if there are any values greater than 0
if any(significant_r > 0)
    [~, cols] = find(significant_r);
    disp(cols);
else
    disp('No significant values at uncorrected p <0.05');
end

%% Left ILF
% The following codes runs partial correlation analysis of FA-ILF (100
% nodes) with scaled scores Word Classes
x100 = data_ILF_100;

y = [M.CELF_WC_ScS]; % Predictor vector

% Correlation with AF and Phon
r = zeros(1,100);
p = zeros(1,100);
for i = 1:100
[r(i),p(i)] = corr(x100(:,i),y, 'rows','pairwise','Type','spearman');
end
% Compute a new vector that converts non-significant values in the 'r' vector to 0 and displays only significant values
significant_r = r;
significant_r(p > 0.050) = 0;
% Display significant_r if there are any values greater than 0
if any(significant_r > 0)
    [~, cols] = find(significant_r);
    disp(cols);
else
    disp('No significant values at uncorrected p <0.05');
end

%% Extract 30 from each
%% Manually examine the correlation outputs above and select the ~30 most related nodes for further analysis, for which 3 or more nodes hang together.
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

%%HLE Correlations
%% The following codes runs partial correlation analysis of FA-AF with HLE, controlling for age and SES
x30 = data_AF_Isolated; 
x100 = data_AF_100; 
y = [M.daily_activities_1];% Predictor vector
a = [M.Age]; % Control
b = [M.SES_MotherEducation]; % Control
covariates = [a,b]; % Combine control covariates

% Top ~30 most phonologically associated nodes
r_AF5 = zeros(1,30);
p_AF5 = zeros(1,30);
for i = 1:30
[r_AF5(i),p_AF5(i)] = partialcorr(x30(:,i),y, covariates,'rows','pairwise','Type','spearman');
end
% Compute a new vector that converts non-significant values in the 'r' vector to 0 and displays only significant values
significant_r_AF5 = r_AF5;
significant_r_AF5(p_AF5 > 0.05) = 0;
% Display significant_r if there are any values greater than 0
if any(significant_r_AF5 > 0)
    [~, cols] = find(significant_r_AF5);
    disp(cols);
else
    disp('No significant values at uncorrected p <0.05');
end

% All 100 nodes
r_AF5_100 = zeros(1,100);
p_AF5_100 = zeros(1,100);
for i = 1:100
[r_AF5_100(i),p_AF5_100(i)] = partialcorr(x100(:,i),y, covariates,'rows','pairwise','Type','spearman');
end
% Compute a new vector that converts non-significant values in the 'r' vector to 0 and displays only significant values
significant_r_AF5_100 = r_AF5_100;
significant_r_AF5_100(p_AF5_100 > 0.05) = 0;
% Display significant_r if there are any values greater than 0
if any(significant_r_AF5_100 > 0)
    [~, cols] = find(significant_r_AF5_100);
    disp(cols);
else
    disp('No significant values at uncorrected p <0.05');
end

%% The following codes runs partial correlation analysis of FA-SLF with HLE, controlling for age and SES
x30 = data_SLF_Isolated; 
x100 = data_SLF_100; 
y = [M.daily_activities_1];% Predictor vector
a = [M.Age]; % Control
b = [M.SES_MotherEducation]; % Control
covariates = [a,b]; % Combine control covariates

% Top ~30 most phonologically associated nodes
r_SLF5 = zeros(1,30);
p_SLF5 = zeros(1,30);
for i = 1:30
[r_SLF5(i),p_SLF5(i)] = partialcorr(x30(:,i),y, covariates,'rows','pairwise','Type','spearman');
end
% Compute a new vector that converts non-significant values in the 'r' vector to 0 and displays only significant values
significant_r_SLF5 = r_SLF5;
significant_r_SLF5(p_SLF5 > 0.05) = 0;
% Display significant_r if there are any values greater than 0
if any(significant_r_SLF5 > 0)
    [~, cols] = find(significant_r_SLF5);
    disp(cols);
else
    disp('No significant values at uncorrected p <0.05');
end

% All 100 nodes
r_SLF5_100 = zeros(1,100);
p_SLF5_100 = zeros(1,100);
for i = 1:100
[r_SLF5_100(i),p_SLF5_100(i)] = partialcorr(x100(:,i),y, covariates,'rows','pairwise','Type','spearman');
end
% Compute a new vector that converts non-significant values in the 'r' vector to 0 and displays only significant values
significant_r_SLF5_100 = r_SLF5_100;
significant_r_SLF5_100(p_SLF5_100 > 0.05) = 0;
% Display significant_r if there are any values greater than 0
if any(significant_r_SLF5_100 > 0)
    [~, cols] = find(significant_r_SLF5_100);
    disp(cols);
else
    disp('No significant values at uncorrected p <0.05');
end

%% The following codes runs partial correlation analysis of FA-IFOF with HLE, controlling for age and SES
x32 = data_IFOF_Isolated; 
x100 = data_IFOF_100; 
y = [M.daily_activities_1];% Predictor vector
a = [M.Age]; % Control
b = [M.SES_MotherEducation]; % Control
covariates = [a,b]; % Combine control covariates

% Top ~30 most semantically associated nodes
r_IFOF5 = zeros(1,32);
p_IFOF5 = zeros(1,32);
for i = 1:32
[r_IFOF5(i),p_IFOF5(i)] = partialcorr(x32(:,i),y, covariates,'rows','pairwise','Type','spearman');
end
% Compute a new vector that converts non-significant values in the 'r' vector to 0 and displays only significant values
significant_r_IFOF5 = r_IFOF5;
significant_r_IFOF5(p_IFOF5 > 0.05) = 0;
% Display significant_r if there are any values greater than 0
if any(significant_r_IFOF5 > 0)
    [~, cols] = find(significant_r_IFOF5);
    disp(cols);
else
    disp('No significant values at uncorrected p <0.05');
end

% All 100 nodes
r_IFOF5_100 = zeros(1,100);
p_IFOF5_100 = zeros(1,100);
for i = 1:100
[r_IFOF5_100(i),p_IFOF5_100(i)] = partialcorr(x100(:,i),y, covariates,'rows','pairwise','Type','spearman');
end
% Compute a new vector that converts non-significant values in the 'r' vector to 0 and displays only significant values
significant_r_IFOF5_100 = r_IFOF5_100;
significant_r_IFOF5_100(p_IFOF5_100 > 0.05) = 0;
% Display significant_r if there are any values greater than 0
if any(significant_r_IFOF5_100 > 0)
    [~, cols] = find(significant_r_IFOF5_100);
    disp(cols);
else
    disp('No significant values at uncorrected p <0.05');
end

%% The following codes runs partial correlation analysis of FA-ILF with HLE, controlling for age and SES
x30 = data_ILF_Isolated; 
x100 = data_ILF_100; 
y = [M.daily_activities_1];% Predictor vector
a = [M.Age]; % Control
b = [M.SES_MotherEducation]; % Control
covariates = [a,b]; % Combine control covariates

% Top ~30 most semantically associated nodes
r_ILF5 = zeros(1,30);
p_ILF5 = zeros(1,30);
for i = 1:30
[r_ILF5(i),p_ILF5(i)] = partialcorr(x30(:,i),y, covariates,'rows','pairwise','Type','spearman');
end
% Compute a new vector that converts non-significant values in the 'r' vector to 0 and displays only significant values
significant_r_ILF5 = r_ILF5;
significant_r_ILF5(p_ILF5 > 0.05) = 0;
% Display significant_r if there are any values greater than 0
if any(significant_r_ILF5 > 0)
    [~, cols] = find(significant_r_ILF5);
    disp(cols);
else
    disp('No significant values at uncorrected p <0.05');
end

% All 100 nodes
r_ILF5_100 = zeros(1,100);
p_ILF5_100 = zeros(1,100);
for i = 1:100
[r_ILF5_100(i),p_ILF5_100(i)] = partialcorr(x100(:,i),y, covariates,'rows','pairwise','Type','spearman');
end
% Compute a new vector that converts non-significant values in the 'r' vector to 0 and displays only significant values
significant_r_ILF5_100 = r_ILF5_100;
significant_r_ILF5_100(p_ILF5_100 > 0.05) = 0;
% Display significant_r if there are any values greater than 0
if any(significant_r_ILF5_100 > 0)
    [~, cols] = find(significant_r_ILF5_100);
    disp(cols);
else
    disp('No significant values at uncorrected p <0.05');
end



% Multiple Comparison correction
% the AFQ_multicomcorrection does not account for partial correlation - the code has been edited to account for control vectors
% The code below generates the FWE corrected p value and cluster threshold.
% These values are used to check the significance of partial correlation
% results.

x32 = data_IFOF_Isolated;
x100 = data_IFOF_100; 
y = [M.daily_activities_1];% Predictor vector
a = [M.Age]; % Control
b = [M.SES_MotherEducation]; % Control
covariates = [a,b]; % Combine control covariates

[alphaFWE_100, statFWE_100, clusterFWE_100, stats_100] = AFQ_MultiCompCorrection_parcorr(x100,y,covariates);
output_100 = struct('alphaFWE', alphaFWE_100, 'statFWE', statFWE_100, 'clusterFWE', clusterFWE_100, 'stats', stats_100);
disp(output_100) 

[alphaFWE_32, statFWE_32, clusterFWE_32, stats_32] = AFQ_MultiCompCorrection_parcorr(x32,y,covariates);
output_32 = struct('alphaFWE', alphaFWE_32, 'statFWE', statFWE_32, 'clusterFWE', clusterFWE_32, 'stats', stats_32);
disp(output_32)


% ses5 - Compute a new vector that converts non-significant values in the 'r' vector to 0 and displays only significant values
significant_r_IFOF5_stringent = r_IFOF5;
significant_r_IFOF5_stringent(p_IFOF5 > 0.0021) = 0;
% Display significant_r if there are any values greater than 0
if any(significant_r_IFOF5_stringent > 0)
    [~, cols] = find(significant_r_IFOF5_stringent);
    disp(cols);
else
    disp('No significant values at FWE corrected level');
end

