function [Fv v] = GLBP(I,P,R,Blocksize) 
close all
no=1;
sigma = 5.679;
f = 0.0961;
sz = 17;
I = imresize(I,[128 128]);
theta = [0:no-1]*pi/no;
[H, smask] = gabormask(sz, sigma, 1/f, theta(1));
J = imfilter(I,H,'same','replicate');    
[Fv v] = blockLBP12(I,J,P,R,Blocksize);
end

