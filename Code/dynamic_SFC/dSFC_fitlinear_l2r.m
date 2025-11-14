%% Computating the dynamic SC-FC coupling
%% Written by ZHANGZHE
%% 2023.12.20
tic
clear all; clc
allname_1=dir('/home/ZZ/Desktop/data/SC-FC/NEWORDER_ROI_DBC_PLUS/DBC_l2r/FCM');
allname_2=dir('/home/ZZ/Desktop/data/SC-FC/SC_pat');
allname_3=dir('/home/ZZ/Desktop/data/SC-FC/SC_com');
allname_4=dir('/home/ZZ/Desktop/data/SC-FC/SC_euc');
subj=length(allname_1)-2; % The number of subjects
N=210; % The number of nodes
T=151; % The number of windows/layers
all_matrixes=zeros(subj,N*(N-1)/2);
all_r_matrixes=zeros(subj,5);
all_vsfc=zeros(subj,N);
all_r_vsfc=zeros(subj,5);
for i=1:subj
    cd(['/home/ZZ/Desktop/data/SC-FC/NEWORDER_ROI_DBC_PLUS/DBC_l2r/FCM/' allname_1(i+2).name])
    name_subj=dir(['/home/ZZ/Desktop/data/SC-FC/NEWORDER_ROI_DBC_PLUS/DBC_l2r/FCM/' allname_1(i+2).name]);
    load(name_subj(3).name); % Only one variable named FCM in the .mat file
    dFC=makeSymmetric(FCM.Matrix);
    cd('/home/ZZ/Desktop/data/SC-FC/SC_pat')
    SC_path=load(allname_2(i+2).name);
    cd('/home/ZZ/Desktop/data/SC-FC/SC_com')
    SC_comm=load(allname_3(i+2).name);
    cd('/home/ZZ/Desktop/data/SC-FC/SC_euc')
    SC_eucl=load(allname_4(i+2).name); 
    dsfc=zeros(T,N);
    for j=1:T
        s_dFC=dFC{j,1}; 
        for t=1:N
            y = s_dFC(:, t);
            x1 = SC_path.sp(:, t);
            x2 = SC_comm.co(:, t);%use_oldco
            x3 = SC_eucl.eu_new(:, t);
            x = zscore([x1, x2, x3]);
            lm = fitlm(x, y, 'Exclude', t);
            dsfc(j,t)=lm.Rsquared.Adjusted;
        end
    end
    s_matrix=corr(dsfc);
    % z_s_matrix = 0.5 * log((1 + s_matrix) ./ (1 - s_matrix)); % Fisher Z
    all_matrixes(i,:)=nonzeros(triu(s_matrix, 1));
    vsfc=var(dsfc);
    all_vsfc(i,:)=vsfc;
    
    % The mean values of the two metrics in 5 resting-state networks
    r_s_matrix=[mean(mean(s_matrix(1:44,1:44))),mean(mean(s_matrix(45:58,45:58))),mean(mean(s_matrix(59:100,59:100))),mean(mean(s_matrix(101:170,101:170))),mean(mean(s_matrix(171:210,171:210)))];
    all_r_matrixes(i,:)=r_s_matrix;
    r_vsfc=[mean(vsfc(1:44),mean(vsfc(45:58)),mean(vsfc(59:100)),mean(vsfc(101:170)),mean(vsfc(171:210))];
    all_r_vsfc(i,:)=r_vsfc;
    disp(i);
end

cd('/home/ZZ/Desktop/data/SC-FC/result_l2r_oldcom')
C_1='all_matrixes';
C_2='all_r_matrixes';
C_3='all_vsfc';
C_4='all_r_vsfc';
save([C_1 '.mat'], 'all_matrixes')
save([C_2 '.mat'], 'all_r_matrixes')
save([C_3 '.mat'], 'all_vsfc')
save([C_4 '.mat'], 'all_r_vsfc')
%save ('dsfc.mat','dsfc')
toc

