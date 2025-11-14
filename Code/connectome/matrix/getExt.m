function extension=getExt(fileName)
%%
%The function gets the extension of the file.
%%
index=strfind(fileName,'.');
if(~isempty(index))
    extension=fileName(index(end)+1:end);
else
    extension=index;
end
end