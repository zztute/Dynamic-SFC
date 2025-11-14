function result=removeDegreeOne(A)
index=size(A);
degree=sum(double(A~=0));
if(~isempty(find(degree==1)))
    for i=1:index
        if(degree(i)==1)
            A(i,:)=0;
            A(:,i)=0;
        end
    end
    result=removeDegreeOne(A);
else
    result=sum(sum(double(A~=0)));
end
end