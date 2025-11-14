list_sub = textread('subname.txt','%s');
forder = ('/home/ZZ/Desktop/data/mask_distance');
for i=1:length(list_sub)
    cd (fullfile(forder,list_sub{i}));
	
	load('min_points.mat');
	
	eu = squareform(pdist(min_points));
	
	save('euclidean_dis.mat','eu')

	cd (fullfile(forder,list_sub{i}))
end
