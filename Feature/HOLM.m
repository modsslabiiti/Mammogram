% clear all
% close all
 function Fv = HOLM(I)
%  I = imresize(I,[128 128],'bicubic');
% I = imread('G:\D_Drive\ROI_new\polyU\10\Sub2D_I_10_0.bmp');
kernel =11;
I = double(I);
s = size(I);
k1 = floor(kernel/2);
theta = (0:7)*pi/8;
% k =3;
for i = k1:s(1)-k1-1
    for j=k1:s(2)-k1-1
     I1 = I(i-k1+1:i+k1+1,j-k1+1:j+k1+1);
%      size(I1)
     Ir1 = Radon(I1,theta);
     size(Ir1);
     L = Ir1(10,:);
     length(L);
     [t id]= max(L);
         
     m(i-k1+1,j-k1+1)=t;
    th(i-k1+1,j-k1+1)=(id-1);
%      size(Ir1)
    end
end
Fv.m =m;
Fv.index = th;
% mapping = getmappingk(12,k);
% 
%  for i = 1:size(freqResp,1)
%         for j = 1:size(freqResp,2)
%             freqResp(i,j) = mapping.table(freqResp(i,j)+1);
%         end
%  end
% mapping.num
% figure
% imagesc(freqResp)
% colormap(gray)