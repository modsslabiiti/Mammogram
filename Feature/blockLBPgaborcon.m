function [I1] = blockLBPgaborcon(I,P,R,Blocksize)
W1 =Blocksize;
W2 = Blocksize;
I = imresize(I,[128 128]);
I = gaborfiterimage(I);
I = LBPim(I,R,P);
s = size(I);
s1 =fix(s(1)/W1);
 s2 = fix(s(2)/W2);
 x1 = mod(s(1),W1);
 x2 = mod(s(2),W2);
 i1 = 0;
 z = 0;
 I1 =[];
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
        result=hist(X(:),0:(256-1));
        y=result/sum(result);
        I1= [I1 y];
    end
end
end


function IF = gaborfiterimage(I2) 
Size=31;
sigma= 5.671;
period = (1/0.0961);
orient =[0:5]./6*pi;
IF =0;
for i = 1:6
[smask cmask] = gabormask(Size, sigma, period, orient(i));
IF = IF + conv2(im2double(I2),smask,'valid');
end
IF = IF/.6;

end