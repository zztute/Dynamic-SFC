function [Rvalue,Pvalue]=matrixCorrelation(matrixA,matrixB)
NumA=size(matrixA);
NumB=size(matrixB);
if(NumA==NumB)
    length=size(matrixA,2);
    Rvalue(1:length)=0;
    Pvalue(1:length)=0;
    for i=1:length
        [R,P]=corrcoef(matrixA(:,i),matrixB(:,i));
        Rvalue(i)=R(1,2);
        Pvalue(i)=P(1,2);
    end
else
    disp('The dimensions must be same.')
end
end