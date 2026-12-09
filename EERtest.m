function EERtest(foldername,GDist,impDist)
sg = size(GDist);
simp = size(impDist);
 mindist = min(min(GDist));
 maxdist = max(max(impDist));
k = 0;
range = 10000;
Mindist= [mindist:(maxdist-mindist)/range:maxdist];
S = length(Mindist) 
for k = 1:S(1)
mindis=Mindist(k);
[r1,c1,FR] = find(GDist>=mindis);
[r2,c2,GA] = find(GDist<=mindis);
[r3,c3,TR] = find(impDist>=mindis);
[r4,c4,FA] = find(impDist<=mindis);
FAR(k) = (sum(FA)/(simp(1)))*100;
GAR1(k) = (sum(GA)/(sg(1)))*100;
FRR(k) = (sum(FR)/(sg(1)))*100;
TRR(k) = (sum(TR)/(simp(1)))*100;
ERR(k) = max(FAR(k),FRR(k));
ACC1(k) = 100-((FAR(k)+FRR(k))/2);
TSR(k) = (1- ((sum(FA)+sum(FR))/(simp(1)+sg(1))))*100;
end
dis = [mindist:(maxdist-mindist)/100:maxdist];
[v, i] = min(ERR);
 EER = v
 GAR = 100-FRR(i);
 ACC = ACC1(i)
 TSR = TSR(i);
 Threshold = Mindist(i)
 save(strcat(foldername,'\','EER'),'EER','Threshold','GAR1','ACC1','ACC','TSR','ERR','FAR','FRR','GAR');