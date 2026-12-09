function [train12,test12] =kfold_part_classes(class,k)
x=[]; 
 indices = crossvalind('Kfold',class,k);
 for i3 = 1:k
     test = (indices == i3);
 test12{i3}= (indices == i3);
 train12{i3} = ~test;
end

