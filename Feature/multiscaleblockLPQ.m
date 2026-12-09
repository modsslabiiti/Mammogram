function [h1] = multiscaleblockLPQ(I,Blocksize)
 I= im2double(I);

 I = adapthisteq(I,'NumTiles',[8,8]);
 I = adapthisteq(I,'NumTiles',[4,4]);
 I = rect2polarimage(I);
% figure 
% imshow(I);
% I = imageenhancement(I);
W1=Blocksize;
W2=Blocksize;
% [I A B C] = dwt2(I,'db1');
%   winSize =13;
corr=0;
i = 0;
h1=[];
for f=1:3;

for winsize = [3 5 7 9]
i = i+1;
    h1 = [h1 blockLPQ56(I,winsize,f,corr,W1,W2)];
end
end
end

function [h1] = blockLPQ56(I,winSize,f,corr,W1,W2)
I = lpq(I,winSize,corr,f,'im'); 
% figure
% imshow(I)
 % [I A B C] = dwt2(I,'db1');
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
        LPQdesc=hist(reshape(X,1,size(X,1)*size(X,2)),0:63);
        LPQdesc=LPQdesc/sum(LPQdesc);
        h1 = [h1 LPQdesc];
    end
end
end
