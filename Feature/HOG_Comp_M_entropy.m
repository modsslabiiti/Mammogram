function [feature1] = HOG_Comp_M_entropy(im)
%   im = imresize(im,[128 128],'bicubic');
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

rows=size(im,1);
cols=size(im,2);
Ix=im; %Basic Matrix assignment
Iy=im; %Basic Matrix assignment

% Gradients in X and Y direction. Iy is the gradient in X direction and Iy
% is the gradient in Y direction
for i=1:rows-2
    Iy(i,:)=(im(i,:)-im(i+2,:));
end
for i=1:cols-2
    Ix(:,i)=(im(:,i)-im(:,i+2));
end

feature1 = [];
% angle=atand(Ix./Iy); % Matrix containing the angles of each edge gradient
% for sigma = 2:5
[Fv] = HOLM(im);
angle = (Fv.index);
magnitude = Fv.m;
size(angle);
% size(magnit)

% angle=imadd(angle,90); %Angles in range (0,180)
% magnitude=sqrt(Ix.^2 + Iy.^2);

% figure,imshow(uint8(angle));
% figure,imshow(uint8(magnitude));

% Remove redundant pixels in an image. 
angle(isnan(angle))=0;
magnitude(isnan(magnitude))=0;

feature=[]; %initialized the feature vector
s= size(angle);
feature=[];
W1 = 8;
W2 =8;
s1 =fix(s(1)/W1);
 s2 = fix(s(2)/W2);
 x1 = mod(s(1),W1);
 x2 = mod(s(2),W2);
 i1 = 0;
 block_static =[];
for i =1:s1:s(1)-x1-1
    i1 = i1+1;
    j1 = 0;
    for j = 1:s2:s(2)-x2-1
        j1 = j1+1;       
        ang_patch = angle(i:1:i+s1-1,j:1:j+s2-1);
        mag_patch = magnitude(i:1:i+s1-1,j:1:j+s2-1);
        if j ==1&i==2
            mag_patch(i:1:i+s1-1,j:1:j+s2-1) = 0;
            ang_patch(i:1:i+s1-1,j:1:j+s2-1) = 0;
        end
        histr  =zeros(1,8);
        
          for p=1:size(ang_patch,1)
                    for q=1:size(ang_patch,2)
%                       
                        alpha= ang_patch(p,q);
                        histr(ang_patch(p,q)+1)=histr(ang_patch(p,q)+1)+mag_patch(p,q);  
                        
                    end
          end
          histr(find(histr==0))=.02;
         block_feature =  sum(histr.*log2(histr));
%        block_static = [block_static statisticalfeature(mag_patch)];
%        block_feature=histr/sqrt(norm(histr)^2+.01);
       feature=[feature block_feature ];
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
feature1= [feature1 feature];
end
% feature = [feature block_static]; 
% toc;       