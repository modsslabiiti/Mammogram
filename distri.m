function distr(Dis_train_test,TrainClass,TestClass)
s1 = size(Dis_train_test)
Distr = zeros(s1(1),s1(2));
for i = 1:s1(1)  
for j = 1:s1(2)
    if isequal(TrainClass(i),TestClass(j))
%         kg = kg+1;
        Distr(i,j) = 1;
%         GDist(kg) = ND(i,j);
    else
%         kimp = kimp+1;
        Distr(i,j) = 2;
%         impDist(kimp) = ND(i,j);
end
end
end
mindist = min(min(Dis_train_test));
maxdist = max(max(Dis_train_test));
Dis_train_test = (Dis_train_test-mindist)/(maxdist-mindist);
GDist = Dis_train_test(find(Distr == 1));
impDist = Dis_train_test(find(Distr == 2)); 
meanG1 = mean(GDist); 
meanim1 = mean(impDist);
varG1 = std(GDist);
varim1 = std(impDist);
DI = abs((meanG1-meanim1)/sqrt((varG1^2+varim1^2)/2))
% set(handles.edit_DI,'String',DI);
namefile=strcat(foldername,'\','DI');
save(namefile,'DI','GDist','impDist','Distr');
end