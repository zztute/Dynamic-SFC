function [eigen]=PCAA(values,k)
%% This function is completed according to http://www.cnblogs.com/jerrylead/archive/2011/04/18/2020209.html

%% normalise the average value.
length=size(values,2);
high=size(values,1);
normalvalues=values;
values_mean=mean(values(:,1:length));
vmean=repmat(values_mean,high,1);
normalvalues=values-vmean;
%valuestd=std(values(:,1:length));
%valuestd=repmat(valuestd,178,1);
%normalvalues=value./valuestd;
%% covariance
valuecov=cov(values);
%% eigenvalue(D) and eigenvector(V)
[V,D]=eig(valuecov);
Dv=D(find(D~=0));
Dvalue=sort(D(find(D~=0)),'descend');
index(1:length)=0;
for i=1:length
    index(i)=find(Dv==Dvalue(i));
end
Vreorg(1:length,1:length-1)=0;
for i=1:k
    Vreorg(:,i)=V(:,length-i+1);
end
eigen=normalvalues*Vreorg;
end