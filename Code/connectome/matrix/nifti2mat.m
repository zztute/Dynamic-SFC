function matrix=nifti2mat(filePath)
%%
%The function reads NIFTI files and resizes the matrix.
%%
tmp=cellstr(ls(filePath));
if(size(tmp,1)>0)
    cnt=0;
    fileName=tmp(1);
    for i=1:size(fileName,1)
        if(strcmp(getExt(fileName{i,1}),'nii'))
            V=spm_vol([filePath,'/',fileName{i,1}]);
            [Values,XYZ]=spm_read_vols(V);
            cnt=cnt+1;
            matrix(cnt,:)=DimensionThree2One(Values);
        end
    end
else
    disp('There is no file existing in this path.');
end
end


%% 生成人数*voxel的矩阵后，拆成人数个mat，并存为mat文件；
%for i=1:30
%mat=ans(i,:); filepath=num2str(i);
%save(filepath,'mat');
%end
%%
