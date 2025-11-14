function result=loopCheck(A)
index=size(A);
tmp=A;
for i=1:index(1)
    tmp(i,i)=0;
end
result=removeDegreeOne(A);
end