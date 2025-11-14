function efficency=effload(subjectName)
length=size(subjectName,1);
efficency(1:length,1:36)=0;
for i=1:length
    eval(['eff=load(''E:/ADHD/DMN/GretnaNetworkResults/MAT_ROICorrelation_' subjectName{i,1} '_VAR_ROICorrelation/EFFMat.mat'',''Eloc'');']);
    efficency(i,:)=eff.Eloc;
end
end