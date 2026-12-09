function  H = texturewavelet(rgbImage)
% rgbImage = imresize(rgbImage,[128 128]);
% blocknumber = 0;

       [c,s] = wavedec2(rgbImage,3,'bior4.4');
        [Ea,Eh,Ev,Ed] = wenergy2(c,s);
        ca1 = appcoef2(c,s,'bior4.4',1);
        ca2 = appcoef2(c,s,'bior4.4',2);
        ca3 = appcoef2(c,s,'bior4.4',3);
        [chd1,cvd1,cdd1] = detcoef2('all',c,s,1);
        [chd2,cvd2,cdd2] = detcoef2('all',c,s,2);
        [chd3,cvd3,cdd3] = detcoef2('all',c,s,3);
        
        
        H =    [Ea,Eh,Ev,Ed, blockwise1_feature(ca1),blockwise1_feature(ca2),blockwise1_feature(ca3),...
                 blockwise1_feature(chd1), blockwise1_feature(chd2), blockwise1_feature(chd3),...
                 blockwise1_feature(cvd1),blockwise1_feature(cvd2),blockwise1_feature(cvd3),...
                 blockwise1_feature(cdd1), blockwise1_feature(cdd2), blockwise1_feature(cdd3) ];

% H1 = mean(Ener);
% minValue = min(H1); 
% maxValue = max(H1); 
% range = maxValue - minValue; 
% H = (H1 - minValue)/range
end

function I1 = blockwise1_feature(I);

W1=4;
W2=4;
s= size(I);
s1 =fix(s(1)/W1);
 s2 = fix(s(2)/W2);
 x1 = mod(s(1),W1);
 x2 = mod(s(2),W2);
 i1 = 0;
 z = 0;
 bins =20;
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
        s3= size(X);
        y= statisticalfeature(X);
%         y=y/sum(y);
        I1= [I1 y];
    end
end
end