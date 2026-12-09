function FV = statisticalfeature(I2);
I2 = im2double(I2);
 %mean
AVE = sum(I2(:))/length(I2(:));
%standard
ST = std(I2(:));
%smoothness
% R = 1-1/(1+ST^2);
% ent = entropy(I);
% eneg =sum(I(:)^2)/length(I2);
%skewness
SK = sum((I2(:)-AVE).^3)/(length(I2)*ST^2);
Kurtosis = sum((I2(:)-AVE).^4)/((length(I2)-1)*ST^4);

DEV = sqrt(sum((I2(:)-AVE).^2))/length(I2);
% ENE = sqrt(sum(I2.^2))/length(I2);
% h=imhist(I);
% Uni = sum(h(:).^2);
% AVH = mean(h);
% y = skewness(h);
 ENT = entropy(I2);
FV = [AVE DEV Kurtosis SK ENT ST];
 