function [h1] = blockLPQ(I,blocksize,R)
I= im2double(I);

I = imresize(I,[128 128]);
% I = rect2polarimage(I);
W1=blocksize;
W2=blocksize;
winSize= 3*(R)+(R-1);
% I = imageenhancement(I);
corr = 0;
f = 3;
I = lpq(I,winSize,corr,f,'im'); 
% figure
% imagesc(I)
% colormap(gray)
%   [I A B C] = dwt2(I,'db1');
s = size(I);
s1 =fix(s(1)/W1);
 s2 = fix(s(2)/W2);
 x1 = mod(s(1),W1);
 x2 = mod(s(2),W2);
 i1 = 0;
 h1=[];
for i =1:s1:s(1)-x1-1
    i1 = i1+1;
    j1 = 0;
    for j = 1:s2:s(2)-x2-1
        j1 = j1+1;       
        X = I(i:1:i+s1-1,j:1:j+s2-1);
        if j ==1&i==2
            X(i:1:i+s1-1,j:1:j+s2-1) = 0;
        end
        LPQdesc=hist(reshape(X,1,size(X,1)*size(X,2)),0:20);
        LPQdesc=LPQdesc/sum(LPQdesc);
        h1 = [LPQdesc h1];
    end
end
