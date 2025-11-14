function result=fdr(vector,alpha)
length=0;
if(size(vector,1)>size(vector,2))
    length=size(vector,1);
else
    length=size(vector,2);
end
D=0;
for i=1:length
    D=D+1/i;
end
svector=sort(vector);
cnt=0;
for i=1:length
    if(svector(i)<i*alpha/length/D)
        cnt=cnt+1;
        result(cnt,1)=find(vector==svector(i));
        result(cnt,2)=svector(i);
    end
end
end