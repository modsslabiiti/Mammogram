function [feature] = HOG_MRAFT(im)
% clear all
% close all
%  I = imread('D:\ROI_new\polyU\10\Sub2D_I_10_0.bmp');
% % k =11;
%  img = double(I);
 im = imresize(im,[128 128],'bicubic');
% The given code finds the HOG feature vector for any given image. HOG
% feature vector/descriptor can then be used for detection of any
% particular object. The Matlab code provides the exact implementation of
% the formation of HOG feature vector as detailed in the paper "Pedestrian
% detection using HOG" by Dalal and Triggs

% INPUT => im (input image)
% OUTPUT => HOG feature vector for that particular image

% Example: Running the code



% Convert RGB iamge to grayscale
if size(im,3)==3
    im=rgb2gray(im);
end
im=double(im);
[Fv] = HOLM(im);
angle = (Fv.index);
magnitude = Fv.m;
rows=size(magnitude,1);
cols=size(magnitude,2);
% size(magnitude)

% angle=imadd(angle,90); %Angles in range (0,180)
% magnitude=sqrt(Ix.^2 + Iy.^2);

% figure,imshow(uint8(angle));
% figure,imshow(uint8(magnitude));

% Remove redundant pixels in an image. 
angle(isnan(angle))=0;
magnitude(isnan(magnitude))=0;

feature=[]; %initialized the feature vector
HSIZE = rows/8
VSIZE = cols/8
% Iterations for Blocks
for i = 0: rows/8 - 2
    for j= 0:cols/8 -2
        %disp([i,j])
        
        mag_patch = magnitude(7*i+1 : 7*i+HSIZE , 7*j+1 : 7*j+VSIZE);
        %mag_patch = imfilter(mag_patch,gauss);
        ang_patch = angle(7*i+1 : 7*i+HSIZE , 7*j+1 : 7*j+VSIZE);
        
        block_feature=[];
        ROW1 = floor(size(ang_patch,1)/2);
        COL1 = floor(size(ang_patch,2)/2);
        %Iterations for cells in a block\
        for x= 0:1
            for y= 0:1
                  angleA =ang_patch(ROW1*x+1:ROW1*x+ROW1, COL1*y+1:COL1*y+COL1);
                magA   =mag_patch(ROW1*x+1:ROW1*x+ROW1, COL1*y+1:COL1*y+COL1); 
                histr  =zeros(1,12);
                size(magA);
                %Iterations for pixels in one cell
                for p=1:ROW1
                    for q=1:ROW1
%                       
                        alpha= angleA(p,q);
                        histr(angleA(p,q))=histr(angleA(p,q))+magA(p,q);                
                    end
                end
                block_feature= horzcat(block_feature, histr); % Concatenation of Four histograms to form one block feature
                                
            end
        end
        % Normalize the values in the block using L1-Norm
        block_feature=block_feature/sqrt(norm(block_feature)^2+.01);
        feature = horzcat(feature, block_feature); %Features concatenation
    end
end

feature(isnan(feature))=0; %Removing Infinitiy values

% Normalization of the feature vector using L2-Norm
feature=feature/sqrt(norm(feature)^2+.001);
for z=1:length(feature)
    if feature(z)>0.2
         feature(z)=0.2;
    end
end
feature=feature/sqrt(norm(feature)^2+.001);        

% toc;       