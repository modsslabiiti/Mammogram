function [h1] = Multiple_LPQ(I)
I= im2double(I);
 I = adapthisteq(I,'NumTiles',[8,8]);
 I = adapthisteq(I,'NumTiles',[4,4]);
%  I = rect2polarimage(I);
winSize=[3,5,7,9];
corr=1;
rho = [0.75, 0.95, 1.15,1.35, 1.55,1.75, 1.95];
f = [1 2 3];
a =[0.8, 1, 1.2, 1.4, 1.6];
h1=[];
for i = 1:length(winSize)
    for j = 1:length(corr)
        for k =1:length(f)
            X = lpq_rho(I,winSize(i),corr,f(k),rho(j),'im');
            h1= [h1 hist(reshape(X,1,size(X,1)*size(X,2)),0:255)];
         end
    end
end
 