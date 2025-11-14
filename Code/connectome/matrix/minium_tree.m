function result=minium_tree(A)
%%%%%
%% A is correlation matrix, which is a weighted matrix.
%% This function is used to get the minium spanning tree in matrix A.
%%
%%
%%%%%
%% index is the size of matrix A;data_index is the matrix containing coordinate and value, which is reconstructed from the upper triangular matrix of A.
index = size(A);
data_number=index(1)*(index(1)-1)/2;
data(1:data_number,1:3)=0;
%% Reconstruction of upper triangular matrix and sorting it.
cnt=0;
for i=1:(index(1)-1)
    for j=(i+1):index(1)
        cnt=cnt+1;
        data(cnt,1)=A(i,j);
        data(cnt,2)=i;
        data(cnt,3)=j;
    end
end
%% Weights of repetitive detection
repeat_sign=0;
for i=1:data_number
    if(~isempty(find(data([1:i-1,i+1:data_number],1)==data(i,1))))
        repear_sign=1;
    end
end
%% Mimium spanning tree is gained.
sort_data=sortrows(data,1);
cnt=0;
total_node(1:90)=0;
total_size=0;
result(1:index(1),1:index(1))=0;
tmp(1:index(1),1:index(1))=0;
for i=1:data_number
    tmp(sort_data(i,2),sort_data(i,3))=sort_data(i,1);
    tmp(sort_data(i,3),sort_data(i,2))=sort_data(i,1);
    if(~loopCheck(tmp))
        result(sort_data(i,2),sort_data(i,3))=sort_data(i,1);
        result(sort_data(i,3),sort_data(i,2))=sort_data(i,1);
    end
    tmp=result;
end
end