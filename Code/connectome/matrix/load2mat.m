function ROISignal=load2mat(varargin)
%%
%The function loads files whose extensions are 'mat' as a matrix.
%%
argNum=numel(varargin);
if(argNum>1)
    subjectsName=varargin{2};
    length=size(subjectsName,1);
    for i=1:length
        index=strfind(subjectsName{i,1},'.');
        if(~isempty(index)&&strcmp('mat',subjectsName{i,1}(index(end)+1:end)))
            %eval(['ROISignals(:,:,i)=load(''' varargin{1} '/' subjectsName{i,1} ');']);
            eval(['tmp=struct2cell(load(''' varargin{1} '\' subjectsName{i,1} '''));']);
            eval(['ROISignal(:,:,' num2str(i) ')=tmp{1,1};']);
        else
            if(isempty(index))
                %eval(['ROISignals(:,:,i)=load(''' varargin{1} '/' subjectsName{i,1} '.mat'');']);
                eval(['tmp=struct2cell(load(''' varargin{1} '\' subjectsName{i,1} '.mat''));']);
                eval(['ROISignal(:,:,' num2str(i) ')=tmp{1,1};']);
            end
        end
    end
else
    tmp=cellstr(ls(varargin{1}));
    subjectsName=tmp(3:end);
    length=size(subjectsName,1);
    for i=1:length
        index=strfind(subjectsName{i,1},'.');
        if(~isempty(index)&&strcmp('mat',subjectsName{i,1}(index(end)+1:end)))
            eval(['tmp=struct2cell(load(''' varargin{1} '\' subjectsName{i,1} '''));']);
            eval(['ROISignal(:,:,' num2str(i) ')=tmp{1,1};']);
        else
            if(isempty(index))
                eval(['tmp=struct2cell(load(''' varargin{1} '\' subjectsName{i,1} '''));']);
                eval(['ROISignal(:,:,' num2str(i) ')=tmp{1,1};']);
            end
        end
    end
end