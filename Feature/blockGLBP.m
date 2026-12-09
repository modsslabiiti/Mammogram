function [I1] = blockGFLBP(I,P,R,Blocksize,sigma)
W1 =Blocksize;
W2 = Blocksize;
% I = imresize(I,[128 128]);
%   figure
%     subplot(1,2,1)
%     imagesc(I)
%     colormap(gray)
%       axis off
% %     subplot(1,2,2)
%     imagesc(LBPim(I,R,P))
%     colormap(gray)
%     axis off
sigma = 2.5;
mapping=getmapping(P,'u2');
s = size(I);
s1 =fix(s(1)/W1);
 s2 = fix(s(2)/W2);
 x1 = mod(s(1),W1);
 x2 = mod(s(2),W2);
 i1 = 0;
 z = 0;
 no=1;
sigma =3.5;
sz= 2*round(2.575*sigma) + 1;
f = 0.09;
theta = [0:no-1]*pi/no;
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
         [H, smask] = gabormask(sz, sigma, 1/f, theta(1));
       J = imfilter(X,H,'same','replicate');
       v(i1,j1) = entropy(X);
       y = [LBP(J,R,P)] ;
       I1(i1,j1,:)= y;
    end
end
