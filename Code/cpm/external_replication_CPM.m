%% External Replication CPM
%% ==========================================================

%   term_all_vsfc   : [nTermSub x 210 x 210]   
%   pre_all_vsfc    : [nPreSub  x 210 x 210]   
%   vs_Final_Pos_Edge_Id, vs_Final_Neg_Edge_Id 
%   ScanAge_term    : [nTermSub x 1]        
%   Gender_term     : [nTermSub x 1]
%   meanFDJenk_term : [nTermSub x 1]
%   Age_pre         : [nPreSub  x 1]         
%   Gender_pre      : [nPreSub  x 1]
%   meanFDJenk_pre  : [nPreSub  x 1]
%

%

term_All_Edge_Value = build_edge_cell_from_vsfc(term_all_vsfc);
pre_All_Edge_Value  = build_edge_cell_from_vsfc(pre_all_vsfc);

[Positive_all_term, Negative_all_term] = ...
    compute_network_strength(term_All_Edge_Value, vs_Final_Pos_Edge_Id, vs_Final_Neg_Edge_Id);

[Positive_all_pre,  Negative_all_pre ] = ...
    compute_network_strength(pre_All_Edge_Value,  vs_Final_Pos_Edge_Id, vs_Final_Neg_Edge_Id);

[ScanAge_term_z, conf_term_z] = build_behavior_and_confounds( ...
    ScanAge_term, Gender_term, meanFDJenk_term);

[Age_pre_z,      conf_pre_z ] = build_behavior_and_confounds( ...
    Age_pre,      Gender_pre,  meanFDJenk_pre);

[mdl_regress_term_Age, Age_term_res, Age_pre_res] = ...
    regress_out_confounds(ScanAge_term_z, conf_term_z, conf_pre_z, Age_pre_z);

[mdl_regress_term_pos_bcs, pos_term_res, pos_pre_res] = ...
    regress_out_confounds(Positive_all_term, conf_term_z, conf_pre_z, Positive_all_pre);

[mdl_regress_term_neg_bcs, neg_term_res, neg_pre_res] = ...
    regress_out_confounds(Negative_all_term, conf_term_z, conf_pre_z, Negative_all_pre);


X_term_all = [pos_term_res, neg_term_res];
mdl_pos_neg_bcs_term = fitlm(X_term_all, Age_term_res);


X_term_pos = pos_term_res;
mdl_pos_bcs_term = fitlm(X_term_pos, Age_term_res);

X_term_neg = neg_term_res;
mdl_neg_bcs_term = fitlm(X_term_neg, Age_term_res);

X_pre_all = [pos_pre_res, neg_pre_res];
ypred     = predict(mdl_pos_neg_bcs_term, X_pre_all);

Pos_ypred = predict(mdl_pos_bcs_term, pos_pre_res);
Neg_ypred = predict(mdl_neg_bcs_term, neg_pre_res);


[r_all,  p_all ] = corr(ypred,     Age_pre_res);
[r_pos,  p_pos ] = corr(Pos_ypred, Age_pre_res);
[r_neg,  p_neg ] = corr(Neg_ypred, Age_pre_res);

fprintf('All-network: r = %.3f, p = %.3g\n', r_all, p_all);
fprintf('Pos-network: r = %.3f, p = %.3g\n', r_pos, p_pos);
fprintf('Neg-network: r = %.3f, p = %.3g\n', r_neg, p_neg);

figure; hold on;
sz = 25;
scatter(Age_pre_res, ypred, sz, 'filled');
xlabel('Observed Age (residuals)');
ylabel('Predicted Age (residuals)');
title('External replication: HCP-term model in pre sample');
lsline;
grid on;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


function all_vsfc = load_all_vsfc(filePathPrefix, nSub)
    all_vsfc = NaN(nSub, 210, 210);
    for i = 1:nSub
        fileId  = sprintf('%03d', i);
        fileAll = [filePathPrefix, fileId, '.mat'];
        S       = load(fileAll);  
        A       = S.A;
        all_vsfc(i,:,:) = A;
    end
end

function EdgeCell = build_edge_cell_from_vsfc(all_vsfc)
    nSub   = size(all_vsfc, 1);
    nNode  = size(all_vsfc, 2);
    nEdges = nNode * (nNode - 1) / 2;

    EdgeCell = cell(1, nEdges);
    t = 1;
    for i = 1:nNode
        for j = 1:(i-1)
            edge_value = squeeze(all_vsfc(:, i, j));  % [nSub x 1]
            EdgeCell{t} = edge_value(:);
            t = t + 1;
        end
    end
end

function [PosStrength, NegStrength] = compute_network_strength(EdgeCell, pos_id, neg_id)
    nSub = numel(EdgeCell{1});
    nPos = numel(pos_id);
    nNeg = numel(neg_id);

    Edge_values_pos = NaN(nSub, nPos);
    Edge_values_neg = NaN(nSub, nNeg);

    for k = 1:nPos
        idx = pos_id(k);
        Edge_values_pos(:, k) = EdgeCell{idx};
    end

    for k = 1:nNeg
        idx = neg_id(k);
        Edge_values_neg(:, k) = EdgeCell{idx};
    end

    PosStrength = nanmean(Edge_values_pos, 2);
    NegStrength = nanmean(Edge_values_neg, 2);
end

function [y_z, conf_z] = build_behavior_and_confounds(y, gender, motion)
    y_z      = normalize(y);
    gender_z = normalize(gender);
    motion_z = normalize(motion);

    conf_z   = [gender_z, motion_z];
end

function [mdl, y_train_res, y_test_res] = regress_out_confounds(y_train, conf_train, conf_test, y_test)
    mdl          = fitlm(conf_train, y_train);
    y_train_res  = mdl.Residuals.Raw;

    if nargin < 4 || isempty(y_test)
        y_test_res = [];
    else
        y_test_pred = predict(mdl, conf_test);
        y_test_res  = y_test - y_test_pred;
    end
end
