function results=matrixfdr(matrix,alpha)
height=size(matrix,1);
length=size(matrix,2);
for i=1:length
    results{i,1}=fdr(matrix(:,i),alpha);
end
end