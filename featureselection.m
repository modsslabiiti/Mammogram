% Feature_selc=[{'MI'},{'SD'},{'RSFS'},{'SFS'}]
function [F,W] = featureselection(Feature_selc,features,labels)
switch Feature_selc
    case 'NO'
        size(features,2)
        F = 1:size(features,2);
        W = ones(size(features,2));
    case 'DP'
[F,W] =rankfeatures(features', labels,'Criterion', 'ttest');
case'entropy'
[F,W] =rankfeatures(features', labels,'Criterion', 'entropy');
    case 'brattacharyya'
[F,W] =rankfeatures(features', labels,'Criterion', 'brattacharyya');
end

