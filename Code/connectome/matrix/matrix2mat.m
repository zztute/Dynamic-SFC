function matrix2mat(varargin)
num=numel(varargin);
if(num==1)
    length=size(varargin{1},3);
    for i=1:length
        eval(['save(sub' num2str(i) ',varargin{1}(:,:,' num2str '));']);
    end
else
    length=size(varargin{1},3);
    for i=1:length
        eval(['save(' varargin{2} '/sub' num2str(i) ',varargin{1}(:,:,' num2str '));']);
    end
end
end