function vectormatrix=matrix2vectors(matrix)
depth=size(matrix,3);
for i=1:depth
    vectormatrix(:,i)=matrix2vector(matrix(:,:,i));
end
end