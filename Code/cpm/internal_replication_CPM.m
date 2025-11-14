%% Internal Cross Validation of CPM
%% ================== 
nFolds      = 5;      
nCV         = 100;    
nPerm       = 10;     
rThresh     = 0.2;    


%   - All_dSFC_Value: 1 x nEdges cell
%   - Age           : [nSub x 1]
%   - Gender        : [nSub x 1]
%   - meanFDJenk    : [nSub x 1]

%% ================== 
results = struct();
results.y_true      = cell(nCV, nPerm, nFolds);
results.y_pred      = cell(nCV, nPerm, nFolds);   
results.pos_edge_ID = cell(nCV, nPerm, nFolds);  
results.neg_edge_ID = cell(nCV, nPerm, nFolds);  
results.beta        = cell(nCV, nPerm, nFolds);   

%% ================== 
for cv = 1:nCV
    fprintf('===== CV round %d / %d =====\n', cv, nCV);

    [trainIdxFolds, testIdxFolds] = create_family_cv_indices(family_group_number, nFolds);

    edgeTrainFolds = cell(1, nFolds);
    edgeTestFolds  = cell(1, nFolds);
    for f = 1:nFolds
        [edgeTrainFolds{f}, edgeTestFolds{f}] = ...
            split_edges_by_index(All_Edge_Value, trainIdxFolds{f}, testIdxFolds{f});
    end


    behavTrainFolds   = cell(1, nFolds);
    behavTestFolds    = cell(1, nFolds);
    covTrainFolds     = cell(1, nFolds);
    covTestFolds      = cell(1, nFolds);

    for f = 1:nFolds
        trainIdx = trainIdxFolds{f};
        testIdx  = testIdxFolds{f};

        behavTrainFolds{f} = Intelligence(trainIdx);
        behavTestFolds{f}  = Intelligence(testIdx);


        covTrainFolds{f} = [Age(trainIdx) Gender(trainIdx) meanFDJenk(trainIdx) LQ(trainIdx)];
        covTestFolds{f}  = [Age(testIdx)  Gender(testIdx)  meanFDJenk(testIdx)  LQ(testIdx)];
    end

    %% ==================
    for perm = 1:nPerm
        fprintf('\tPermutation %d / %d\n', perm, nPerm);

        behavTrainPerm = behavTrainFolds;
        for f = 1:nFolds
            % behavTrainPerm{f} = behavTrainPerm{f}(randperm(numel(behavTrainPerm{f})));
        end

        %% =========== 
        for f = 1:nFolds
            fprintf('\t\tFold %d / %d\n', f, nFolds);

            X_train_edges  = edgeTrainFolds{f};    % [nTrain x nEdges]
            X_test_edges   = edgeTestFolds{f};     % [nTest  x nEdges]
            y_train        = behavTrainPerm{f};    % [nTrain x 1]
            y_test         = behavTestFolds{f};    % [nTest  x 1]
            cov_train      = covTrainFolds{f};     % [nTrain x nCov]
            cov_test       = covTestFolds{f};      % [nTest  x nCov]

         
            [modelFold, posID, negID] = cbpm_train_one_fold( ...
                X_train_edges, y_train, cov_train, rThresh);


            [y_hat, beta] = cbpm_test_one_fold( ...
                X_test_edges, y_test, cov_test, modelFold, posID, negID);

     
            results.y_true{cv, perm, f}      = y_test;
            results.y_pred{cv, perm, f}      = y_hat;
            results.pos_edge_ID{cv, perm, f} = posID;
            results.neg_edge_ID{cv, perm, f} = negID;
            results.beta{cv, perm, f}        = beta;
        end
    end
end

function [trainIdxFolds, testIdxFolds] = create_family_cv_indices(family_id, nFolds)

%   trainIdxFolds / testIdxFolds : 1 x nFolds cell

    famList = unique(family_id);
    nFam    = numel(famList);

    randFamOrder = famList(randperm(nFam));
    foldFam = cell(1, nFolds);
    for f = 1:nFolds
        foldFam{f} = randFamOrder(f:nFolds:end);
    end

    trainIdxFolds = cell(1, nFolds);
    testIdxFolds  = cell(1, nFolds);

    for f = 1:nFolds
        testFam  = foldFam{f};
        trainFam = vertcat(foldFam{setdiff(1:nFolds, f)});

        testIdx  = find(ismember(family_id, testFam));
        trainIdx = find(ismember(family_id, trainFam));

        testIdxFolds{f}  = testIdx(:);
        trainIdxFolds{f} = trainIdx(:);
    end
end

function [X_train, X_test] = split_edges_by_index(All_Edge_Value, idxTrain, idxTest)
% All_Edge_Value: 1 x nEdges cell 

    nEdges  = numel(All_Edge_Value);
    nTrain  = numel(idxTrain);
    nTest   = numel(idxTest);

    X_train = nan(nTrain, nEdges);
    X_test  = nan(nTest, nEdges);

    for e = 1:nEdges
        data_edge = All_Edge_Value{1, e};  
        X_train(:, e) = data_edge(idxTrain, 1);
        X_test(:, e)  = data_edge(idxTest, 1);
    end
end


function [modelFold, posEdgeID, negEdgeID] = cbpm_train_one_fold( ...
            X_edges, y, covariates, rThresh)

    cov_z = normalize(covariates);  
    y_z   = normalize(y);


    mdl_y = fitlm(cov_z, y_z);
    y_res = mdl_y.Residuals.Raw;

    nEdges = size(X_edges, 2);
    rVals  = nan(nEdges, 1);

    for e = 1:nEdges
        x_e = X_edges(:, e);

      
        rVals(e) = corr(x_e, y_res, 'rows','complete');
        % rVals(e) = partialcorr(x_e, y_res, cov_z, 'rows','complete');
    end

    posEdgeID = find(rVals >  rThresh);
    negEdgeID = find(rVals < -rThresh);

    posStrength = mean(X_edges(:, posEdgeID), 2, 'omitnan');
    negStrength = mean(X_edges(:, negEdgeID), 2, 'omitnan');

    mdl_pos = fitlm(cov_z, posStrength);
    mdl_neg = fitlm(cov_z, negStrength);

    pos_res = mdl_pos.Residuals.Raw;
    neg_res = mdl_neg.Residuals.Raw;

    Model_Matrix = [pos_res, neg_res, y_res]; 
    Model_Tab    = array2table(Model_Matrix, ...
        'VariableNames', {'resPos','resNeg','yRes'});

    modelFold = fitlm(Model_Tab);  

end
