function [Fv] = gabor_feature(I) 
I = imresize(I,[128 128],'bicubic');
sigma = [1:5];
% sz = 31;
% f = 0.0961;
no=8;
Fv = [];
theta = (0:no-1)*(pi/no);
for j = 1:length(sigma)
    f= sigma(j)*2*sqrt(2);
  sz =2*round(2.575*sigma(j)) + 1;
for i =1:length(theta)
    clear H
%     gabormask(sz, sigma(j), 1/f, theta(i));
H = gabormask(sz, sigma(j), 1/f, theta(i));
clear J
J = abs(complex(imfilter(I,real(H),'same','replicate'),imfilter(I,imag(H),'same','replicate')));
Fv = [Fv gaborfe(J)];
end
end

end

function Feature = gaborfe(I)
s = size(I);
Feature =[];
for W = [1 4 8 16]
    W1 = W;
    W2 =W;
s1 =fix(s(1)/W1);
 s2 = fix(s(2)/W2);
 x1 = mod(s(1),W1);
 x2 = mod(s(2),W2);
 i1 = 0;
%  block_static =[];
for i =1:s1:s(1)-x1
    i1 = i1+1;
    j1 = 0;
    for j = 1:s2:s(2)-x2
        j1 = j1+1;   
        J = I(i:1:i+s1-1,j:1:j+s2-1);
        Feature = [Feature mean(J(:).^2) std(J(:))];   
    end
end

% feature=[feature Blockhistogram];
Feature(isnan(Feature))=0; 
Feature=Feature/sqrt(norm(Feature)^2+.001);  
% Feature1 = [feature1 feature];
end
end