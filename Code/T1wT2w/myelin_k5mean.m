list_sub = textread('finalselected.txt','%s');
for k=1:length(list_sub)
forder = ('/home/ZZ/Desktop/data/lost_data/anat');

cd (fullfile(forder,list_sub{k}));

load('left_mean_myelin.mat');
load('right_mean_myelin.mat');
roi_210_myelin = [roi_data,roi_r_data];
save ('roi_210_myelin.mat','roi_210_myelin');

mean_k5_myelin = [mean(roi_210_myelin(1:44)),mean(roi_210_myelin(45:658)),mean(roi_210_myelin(59:100)),mean(roi_210_myelin(101:170)),mean(roi_210_myelin(171:210))];
save ('mean_k5_myelin.mat','mean_k5_myelin');
end