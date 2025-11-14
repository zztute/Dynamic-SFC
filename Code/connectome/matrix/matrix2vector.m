function [vector]=matrix2vector(matrix)
%%
% The function converts the superior triangle of matrix to a vector.
% The matrix must be two-dimension.
%%
height=size(matrix,1);
length=size(matrix,2);
dim=size(size(matrix),2);
vector(1:(length*length-length)/2)=0;
if(dim==2)
    for i=1:(height-1)
        for j=(i+1):length
            vector(((length-1)+(length-i+1))/2*(i-1)+j-i)=matrix(i,j);
        end
    end
else
    disp('The matrix must be two-dimension.')
end
end