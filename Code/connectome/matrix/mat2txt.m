function mat2txt(filePath,matrix)
FileNum=size(matrix,3);
if(FileNum>1)
    for i=1:FileNum
        eval(['dlmwrite(''' filePath '/' num2str(i) '.txt'',matrix(:,:,' num2str(i) '),'' '');']);
    end
else
    eval(['dlmwrite(''' filePath '/01.txt'',matrix,'' '');']);
end
end