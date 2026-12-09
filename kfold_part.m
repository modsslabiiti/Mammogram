function [Training, Group,Sample,TestClass] =kfold_part(class, Feature,k)
x=[]; 
 indices = crossvalind('Kfold',class,k);
 for i3 = 1:k
 c=0;
 test= (indices == i3);
 train12 = ~test;
 Sample{i3}=Feature(test,:); 
 Training{i3}=Feature(train12,:);
 TestClass{i3} = class(test);
 Group{i3} = class(train12);
end

