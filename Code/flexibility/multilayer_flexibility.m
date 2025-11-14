%% Computating the cohesion,disjoint,and flexibility in a multilayer network
%% Written by ZHANGZHE
%% 2023.12.13
tic
clear all; clc
allname_1=dir('/home/ZZ/Desktop/data/SC-FC/NEWORDER_ROI_DBC_PLUS/DBC_80/FCM');
subj=length(allname_1)-2; % The number of subjects
N=210; % The number of nodes
T=153; % The number of windows/layers
all_coh=zeros(subj,N);
all_dis=zeros(subj,N);
all_flex=zeros(subj,N);
all_prom=zeros(subj,N);
all_r_coh=zeros(subj,5);
all_r_dis=zeros(subj,5);
all_r_flex=zeros(subj,5);
all_r_prom=zeros(subj,5);

for i=1:subj
    cd(['/home/ZZ/Desktop/data/SC-FC/NEWORDER_ROI_DBC_PLUS/DBC_80/FCM/' allname_1(i+2).name])
    name_subj=dir(['/home/ZZ/Desktop/data/SC-FC/NEWORDER_ROI_DBC_PLUS/DBC_80/FCM/' allname_1(i+2).name]);
    load(name_subj(3).name); % Only one variable named FCM in the .mat file

    A=makeSymmetric(FCM.Matrix);
    [B,twom]=multiord(A,1,1);
    cohesion=zeros(N,50);
    disjoint=zeros(N,50);
    flexibility=zeros(N,50);
    promis=zeros(N,50);
    for j=1:50
        [S,Q]= iterated_genlouvain(B);
        S=postprocess_ordinal_multilayer(S,T);
        Q=Q/twom;
        S=reshape(S,N,T);
        [Cij,node_cohesion,node_disjoint,node_flexibility,strength_cohesion,commChanges,commCohesion,commDisjoint,commIndex] = calc_node_cohesion(S);
        cohesion(:,j)=node_cohesion;
        disjoint(:,j)=node_disjoint;
        flexibility(:,j)=node_flexibility;
        promis(:,j)=promiscuity(S');
    end
    coh=mean(cohesion,2);
    dis=mean(disjoint,2);
    flex=mean(flexibility,2);
    prom=mean(promis,2);
    all_coh(i,:)=coh';
    all_dis(i,:)=dis';
    all_flex(i,:)=flex';
    all_prom(i,:)=prom';
    
    % The mean values of the three metrics in 5 resting-state networks
    r_coh=[mean(coh(1:44)),mean(coh(45:58)),mean(coh(59:100)),mean(coh(101:170)),mean(coh(171:210))];
    r_dis=[mean(dis(1:44)),mean(dis(45:58)),mean(dis(59:100)),mean(dis(101:170)),mean(dis(171:210))];
    r_flex=[mean(flex(1:44)),mean(flex(45:58)),mean(flex(59:100)),mean(flex(101:170)),mean(flex(171:210))];
    r_prom=[mean(prom(1:44)),mean(prom(45:58)),mean(prom(59:100)),mean(prom(101:170)),mean(prom(171:210))];
    all_r_coh(i,:)=r_coh;
    all_r_dis(i,:)=r_dis;
    all_r_flex(i,:)=r_flex;
    all_r_prom(i,:)=r_prom;
    disp(i);
end

cd('/home/ZZ/Desktop/data/SC-FC/NEWORDER_ROI_DBC_PLUS/DBC_80_l2r')
C_1='all_coh';
C_2='all_dis';
C_3='all_flex';
C_4='all_prom';
C_5='all_r_coh';
C_6='all_r_dis';
C_7='all_r_flex';
C_8='all_r_prom';
save([C_1 '.mat'], 'all_coh')
save([C_2 '.mat'], 'all_dis')
save([C_3 '.mat'], 'all_flex')
save([C_4 '.mat'], 'all_prom')
save([C_5 '.mat'], 'all_r_coh')
save([C_6 '.mat'], 'all_r_dis')
save([C_7 '.mat'], 'all_r_flex')
save([C_8 '.mat'], 'all_r_prom')
toc
