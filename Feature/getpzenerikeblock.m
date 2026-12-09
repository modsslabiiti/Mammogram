function [s] = getpzenerikeblock(rgbImage)
% rgbImage = imread(imageName);
if(size(rgbImage,3) ~= 1)
    % Compute hsv image 
    rgbImage = rgb2gray(rgbImage);
end
rgbImage = imresize(rgbImage,[128 128]);
% Convert to floating point so it does the calculations correctly. 
% Also needs to be normalized to 0-1.
rgbFloating = double(rgbImage) / 255.0;

s = size(rgbFloating);
blocknumber = 0;
for i = 1:16:s(1)
   for j = 1:16:s(1)
       blocknumber = blocknumber +1;
       Iblock = rgbFloating(i:i+7,j:j+7);
       k1 =0;

   end
   end
s =mean(feature);
minValue = min(s); 
maxValue = max(s); 
range = maxValue - minValue; 
s = (s - minValue) / range;