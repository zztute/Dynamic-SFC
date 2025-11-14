list_sub = textread('finalselectedsub.txt','%s');
forder = ('/home/ZZ/Desktop/data/dHCP_workspace/fmri/bold');
for i=1:1:length(list_sub)
    cd (fullfile(forder,list_sub{i}));
    %% right + left = whole
    [dat1,~] = y_Read('label_name_native_left.nii');
    [dat2,header] = y_Read('label_name_native_right.nii');
    a1 = unique(dat1);
    a2 = unique(dat2);
%     if length(setdiff(a1,a2)) >= abs(length(a1) - length(a2)) 
        mask2 = zeros(size(dat2));
        mask2(dat2>0)=1;
        dat2 = dat2 + length(a1)-1;
        dat2 = dat2.*mask2;
%     end
    mask1 = zeros(size(dat1));
    mask1(dat1>0)=1;
    mask = mask1.*mask2;
    dat = dat1 + dat2;
    dat_bn = 0;
    for x = 1 : size(mask,1)
        for y = 1 : size(mask,2)
            for z = 1 : size(mask,3)
                if mask(x,y,z)~=0
                    switch sign(x)
                        case 1
                            dat(x,y,z) = dat1(x,y,z);
                        case -1
                            dat(x,y,z) = dat2(x,y,z);
                        case 0
                            dat(x,y,z) = dat1(x,y,z);
                            dat_bn = dat_bn + 1;
                    end
                end
            end
        end
    end
    y_Write(dat,header,'LI210_native.nii');
	end
