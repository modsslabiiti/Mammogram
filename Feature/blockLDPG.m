function [h1] = blockLDPG(I,blocksize,k)  
% k =4;
% blocksize = 8;
%  I = imread('D:\ROI_new\polyU\11\Sub2D_II_11_1.bmp')
I= im2double(I);
I = imresize(I,[128 128]);
W1=blocksize;
W2=blocksize;
% [I A B C] = dwt2(I,'bior3.3');


I = LDPG(I,k);
mapping = getmappingk(12,k);

 for i = 1:size(I,1)
        for j = 1:size(I,2)
            I(i,j) = mapping.table(I(i,j)+1);
        end
 end
mapping.num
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
%         LPQdesc=histogram(X(:),220);
      
        LPQdesc=hist(X(:),10);
        LPQdesc=LPQdesc/sum(LPQdesc);
        h1 = [LPQdesc h1];
    end
end

