function [I1] = blockLCPcon(I) 
%   I = adapthisteq(I,'NumTiles',[8,8]);
%   I = adapthisteq(I,'NumTiles',[4,4]);
%      I = rect2polarimage(I);
Blocksize= 1;
W1 =Blocksize;
W2 = Blocksize;
%   I = imresize(I,[128 128]); 
I1 =[];

for R = 2
    for p = 12
mapping=getmapping(p,'u2');
s = size(I);
s1 =fix(s(1)/W1);
 s2 = fix(s(2)/W2);
 x1 = mod(s(1),W1);
 x2 = mod(s(2),W2);
 i1 = 0;
 z = 0;

%  figure
for i =1:s1:s(1)-x1-1
    i1 = i1+1;
    j1 = 0;
%         hold on l
%         line([i i],[0 s(2)],'Color','w','LineWidth',2)
    for j = 1:s2:s(2)-x2-1
        z = z+1;
%               hold on 
%     line([0 s(1)],[j j],'Color','w','LineWidth',2)
        j1 = j1+1;       
        X = I(i:1:i+s1-1,j:1:j+s2-1);
        if j ==1&i==2
            X(i:1:i+s1-1,j:1:j+s2-1) = 0;
        end
        FV= LCP(double(X),R,p,mapping,'i');
%         y= LBP(X,R,P);
%         FV = statisticalfeature(X);
%         y=y/sum(y);
        I1= [I1 FV'];
    end
end
    end
end
end
