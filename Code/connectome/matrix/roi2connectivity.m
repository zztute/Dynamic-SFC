function [Rmatrix,Pmatrix]=roi2connectivity(roimatrix)
length=size(roimatrix,2);
number=size(roimatrix,3);
Rmatrix(1:length,1:length,1:number)=1;
Pmatrix(1:length,1:length,1:number)=0;
for k=1:number
    for i=1:(length-1)
        for j=(i+1):length
            [R,P]=corrcoef(roimatrix(:,i,k),roimatrix(:,j,k));
            Rmatrix(i,j,k)=R(1,2);
            Rmatrix(j,i,k)=R(2,1);
            Pmatrix(i,j,k)=P(1,2);
            Pmatrix(j,i,k)=P(2,1);
        end
    end
end
end