function [R,P]=matrixttest(variable,matrix)
length=size(matrix,2);
R(1:length)=0;
P(1:length)=0;
for i=1:length
    [r,p]=corrcoef(variable,matrix(:,i));
    R(i)=r(1,2);
    P(i)=p(1,2);
end
end