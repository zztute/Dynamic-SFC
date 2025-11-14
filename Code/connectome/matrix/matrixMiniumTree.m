function tree=matrixMiniumTree(matrix)
%%
%
%
%%
length=size(matrix,3);
number=size(matrix,1);
tree(1,1:length)=0;
for i=1:length
    tmp=minium_tree(matrix(:,:,i));
    tree(i)=max(max(tmp));
end
end