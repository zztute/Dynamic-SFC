list_sub = textread('subname.txt','%s');
forder = ('/home/ZZ/Desktop/dwi_connectome');
for i=1:length(list_sub)
    cd (fullfile(forder,list_sub{i}));
	load('SC_bi.mat');
	sp = distance_bin(SC_bi);
	save('pathlength.mat','sp');
	cd (fullfile(forder,list_sub{i}));
end
