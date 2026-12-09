function [ROC]=perfcurve(score,testclasses)
clc
% testclasses
% score
%  if all(score<0)
%  score = score*(-1)
%  end
score = score'+10
testclasses12=testclasses;

 [mindist,mid] = min(min(score));
 [maxdist,maid] = max(max(score));
 if testclasses(mid) == 1
     testclasses(find(testclasses12==1)) = 0;
     testclasses(find(testclasses12==0)) = 1;
 end
 

clear testclasses12
range = 10000;
Mindist= [mindist:(maxdist-mindist)/range:maxdist];
S = length(Mindist);
AUC=0;
for k = 1:S(1)
mindis=Mindist(k);
[r1,c1,FR] = find(score<=mindis&testclasses==1);
[r2,c2,GA] = find((score>=mindis)&(testclasses==1));
[r3,c3,TR] = find(score<=mindis&testclasses==0);
[r4,c4,FA] = find(score>=mindis&testclasses==0);
FAR(k) = (sum(FA)/(sum(testclasses==0))); % 1- Specificity
GAR1(k) = (sum(GA)/(sum(testclasses==1))); % Senstitvity 
FRR(k) = (sum(FR)/(sum(testclasses==1)));
TRR(k) = (sum(TR)/(sum(testclasses==0)));
ERR(k) = max(FAR(k),FRR(k));
ACC1(k) = 1-((FAR(k)+FRR(k))/2);
TSR(k) = (1- ((sum(FA)+sum(FR))/(sum(testclasses))));
if k>1
AUC = (AUC+((TRR(k)-TRR(k-1))*(FRR(k-1)+FRR(k))));
else
end
end
[v, i] = min(ERR);
ROC.AUC=1-(AUC/2)
ROC.Threshold=Mindist(i);
 ROC.EER = v;
 ROC.Specificity = GAR1(i);
 ROC.Senstivity = TRR(i);
 ROC.ACC = ACC1(i);
 ROC.TSR = TSR(i);
 ROC.FAR =FAR; 
 ROC.GAR = GAR1;
 ROC.FRR = FRR;
 ROC.ERR = ERR;
 ROC.TRR=TRR;
