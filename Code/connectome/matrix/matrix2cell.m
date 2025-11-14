function cells=matrix2cell(varargin)
num=numel(varargin);
length=size(varargin{1},3);
if(num==1)
    for i=1:length
        eval(['sub' num2str(i) '=varargin{1}(:,:,i);']);
        eval(['cells{' num2str(i) ',1}=sub' num2str(i) ';']);
    end
else
    if(num==2)
        for i=1:length
            eval(['tmp=varargin{1}(' num2str(i) ');']);
            eval([tmp '=varargin{1}(:,:,i);']);
            eval(['cells{' num2str(i) ',1}=' tmp ';']);
        end
    end
end
end