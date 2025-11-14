function vector=DimensionThree2One(threeDimension)
%%
%The funciton reduces the dimension of a matrix. Convert a 3-dimension
%matrix to a vector.
%%
if(size(size(threeDimension),2)==3)
    Num=size(threeDimension,1)*size(threeDimension,2)*size(threeDimension,3);
    X=size(threeDimension,1);
    Y=size(threeDimension,2);
    Z=size(threeDimension,3);
    vector(1,1:Num)=0;
    for i=1:Z
        for j=1:Y
            for k=1:X
                vector(1,(j-1)*X+(i-1)*X*Y+k)=threeDimension(k,j,i);
            end
        end
    end
else
    disp('The matrix must be 3-dimension.');
end
end