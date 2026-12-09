function [Fv] =  featureblock(feature12,I1)
  I1 = im2double(I1);
if size(I1,3)~=1
    I1 = rgb2gray(I1);
end
I=imresize(I1,[128 128]);
 I = (I-min(I(:)))/(max(I(:))-min(I(:)));
% ClipLimit = (16/256)+(.015*(16-(16/256)))
% I = adapthisteq(I,'ClipLimit',ClipLimit, 'NumTiles',[4 4]);

 
 switch feature12
     
     case 'DCT_feature'
      Fv = DCT_feature(I);
      case 'LCP'
      mapping=getmapping(8,'riu2');
      [Fv] = LCP(double(I),2,8,mapping,'i');
      case 'wavelet_GLCM'
      Fv = wavelet_GLCM(I);
     case 'Zernike'
     [Fv] =blockzernike(I,1,1,17);
     case 'LPQ'
     [Fv] = blockLPQ(I,3,4);
     case 'HOG_Comp'
     [Fv] =HOG_Comp(I);
     case 'HOT'
     [Fv] =HOG_Comp_cell_sigma(I,2.5);
     case 'HOG'
     [Fv] =HOG_Cell(I);
     case 'LDP'  
     [Fv] = blockLDP(I,4,3);
     case 'LBP'  
     [Fv] = blockLBPcon(I);
     case 'LTP'
     [Fv] = BlockLTPcon(I,16,3,0.0002,1);
     case 'Multiple_LPQ'
     [Fv] = Multiple_LPQ(I);
     case 'GLCM'  
     [Fv] = textureGLCM(I); 
     case 'MLPQ'
     [Fv] = multiscaleblockLPQ(I,2);
     case 'wavelet'
     Fv = texturewavelet(I);
     case 'wavelet_GLCM'
     Fv = texturewavelet_GLCM(I);
 end
 