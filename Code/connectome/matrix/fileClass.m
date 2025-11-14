function fileClass(filePath)
%%
%The function classifies the files in the 'filePath' according to the
%extensions of the files.
%%
tmp=cellstr(ls(filePath));
if(size(tmp,1)>2)
    fileName=tmp(3:end);
    length=size(fileName,1);
    hwait=waitbar(0,'Reading Files, Please wait!');
    for i=1:length
        if(~isempty(getExt(fileName{i,1})))
            if(~exist([filePath '/' getExt(fileName{i,1})]))
                eval(['mkdir ' filePath '/' getExt(fileName{i,1}) ';']);
            end
            eval(['movefile(''' filePath '/' fileName{i,1} ''',''' filePath '/' getExt(fileName{i,1}) ''');']);
            waitbar(i/length,hwait,['Moving the file ' num2str(i) '/' num2str(length) ', please wait for a moment']);
        end
    end
else
    disp('There is no file existing under this path.');
end
close(hwait);
end