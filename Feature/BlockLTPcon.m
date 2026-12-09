function [I2] = BlockLTPcon(I3,T,Blocksize)
I3 = rect2polarimage(I3);
W1 =Blocksize;
W2 = Blocksize;
%   I = imresize(I,[128 128]); 
I2 =[];

for P = [8 16 24]
for R =3:7
% figure
% subplot(1,3,1)
% imshow(I3)
    [I I1]=LTP(I3,R,P,T);

% subplot(1,3,2)
% imagesc(I)
% colormap(gray)
% subplot(1,3,3)
% imagesc(I1)
% colormap(gray)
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
        X1 = I1(i:1:i+s1-1,j:1:j+s2-1);
        if j ==1&i==2
            X(i:1:i+s1-1,j:1:j+s2-1) = 0;
             X1(i:1:i+s1-1,j:1:j+s2-1) = 0;
        end
        s3= size(X1);
        y= [statisticalfeature(X) statisticalfeature(X1)];
%         y=y/sum(y);
        I2= [I2 y];
    end
end
I2(isnan(I2))=0;
end
end
