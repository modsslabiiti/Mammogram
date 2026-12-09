function [Fv] = Gabor_zernike(I) 
% I = imresize(I,[128 128],'bicubic');
% figure
% imagesc(I)
% sigma =2.5;
% sz =11;
sigma = 5.6971/2;
% f = 0.0961;
  f= sigma*2*sqrt(2);
  sz =2*round(2.575*sigma) + 1;
% f = 0.1*2;
no= 8;
Fv=[];
theta = (0:no-1)*(180/no);
for i =1:length(theta)
[H] = gabormask(sz, sigma,f,theta(i));
J = imfilter(I,real(H),'same','replicate');
Fv = [Fv blockzernike(J,1,1,20)];
end
