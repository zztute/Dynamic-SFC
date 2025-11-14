function efficency=nodaleffload(subjectName)
efficency(1:112,1:36,1:75)=0;
for i=1:75
    eval(['eff=load(''E:/ADHD/DMN/GretnaNetworkResults/MAT_ROICorrelation_' subjectName{i,1} '_VAR_ROICorrelation/NodeDMat.mat'',''nodalDeg'');']);
    efficency(:,:,i)=eff.nodalDeg;
end
end