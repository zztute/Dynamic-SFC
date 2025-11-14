function [R,P]=matrixCorrelationVar(variable,matrix)
length=size(matrix,1);
width=size(matrix,2);
R(1:length,1:width)=0;
P(1:length,1:width)=0;
for i=1:length
    for j=1:width
        [r,p]=corrcoef(variable,matrix(i,j,:));
        R(i,j)=r(1,2);
        P(i,j)=p(1,2);
    end
end
end