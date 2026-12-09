function  H = wavelet_GLCM(rgbImage)
% rgbImage = imresize(rgbImage,[128 128]);
% blocknumber = 0;

       [c,s] = wavedec2(rgbImage,3,'bior4.4');
        [Ea,Eh,Ev,Ed] = wenergy2(c,s);
        ca1 = appcoef2(c,s,'bior4.4',1);
        ca2 = appcoef2(c,s,'bior4.4',2);
        ca3 = appcoef2(c,s,'bior4.4',3);
        [chd1,cvd1,cdd1] = detcoef2('all',c,s,1);
        [chd2,cvd2,cdd2] = detcoef2('all',c,s,2);
        [chd3,cvd3,cdd3] = detcoef2('all',c,s,3);
        
        
        H =    [ textureGLCM(ca1),textureGLCM(ca2),textureGLCM(ca3),...
                 textureGLCM(chd1),textureGLCM(chd2), textureGLCM(chd3),...
                 textureGLCM(cvd1),textureGLCM(cvd2),textureGLCM(cvd3),...
                 textureGLCM(cdd1), textureGLCM(cdd2), textureGLCM(cdd3) ];

% H1 = mean(Ener);
% minValue = min(H1); 
% maxValue = max(H1); 
% range = maxValue - minValue; 
% H = (H1 - minValue)/range
end

