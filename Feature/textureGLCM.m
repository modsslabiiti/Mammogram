function  feature = textureGLCM(I)
% I = imread(Image);
if size(I,3) == 3
 I = rgb2gray(I);
end
mI = mean(I(:));
sT=std(I(:));
I = int8(256*((I -mI)./sT));
s = size(I);
quant = [0:16]*256/16;

of = [0 1; -1 1; -1 0; -1 -1];
of1 = [0 -1; 1 -1; 1 0; 1 1];
glcm0 = (graycomatrix(I,'Offset',of(1,:),'NumLevels',8)+ graycomatrix(I,'Offset',of1(1,:),'NumLevels',8));

glcm10 = glcm0./sum(sum(glcm0));
glcm1 = (graycomatrix(I,'Offset',of(2,:),'NumLevels',8)+ graycomatrix(I,'Offset',of1(2,:),'NumLevels',8));
glcm11 = glcm1./sum(sum(glcm1));

glcm2 = (graycomatrix(I,'Offset',of(3,:),'NumLevels',8)+ graycomatrix(I,'Offset',of1(3,:),'NumLevels',8));
glcm12 = glcm2./sum(sum(glcm2));

glcm3 = (graycomatrix(I,'Offset',of(4,:),'NumLevels',8)+ graycomatrix(I,'Offset',of1(4,:),'NumLevels',8));
glcm13 = glcm3./sum(sum(glcm3));

state0 = graycoprops(glcm0,{'contrast','homogeneity','Energy','Correlation'});
state1 = graycoprops(glcm1,{'contrast','homogeneity','Energy','Correlation'});
state2 = graycoprops(glcm2,{'contrast','homogeneity','Energy','Correlation'});
state3 = graycoprops(glcm3,{'contrast','homogeneity','Energy','Correlation'});

contr = [state0.Contrast  state1.Contrast state2.Contrast state3.Contrast];
homo = [state0.Homogeneity state1.Homogeneity state2.Homogeneity state3.Homogeneity];
Ener = [state0.Energy state1.Energy state2.Energy state3.Energy];
Cor = [state0.Correlation state1.Correlation state2.Correlation state3.Correlation]; 
feature = [contr homo Ener Cor];