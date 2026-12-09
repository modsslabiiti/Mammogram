function  H = wavelet_GLCM(I)
if size(I,3) == 3
 I = rgb2gray(I);
end

       [c,s] = wavedec2(I,3,'db1');
        [Ea,Eh,Ev,Ed] = wenergy2(c,s);
        ca1 = appcoef2(c,s,'db1',1);
        ca2 = appcoef2(c,s,'db1',2);
%         ca3 = appcoef2(c,s,'bior4.4',3);
        [chd1,cvd1,cdd1] = detcoef2('all',c,s,1);
        [chd2,cvd2,cdd2] = detcoef2('all',c,s,2);
%         [chd3,cvd3,cdd3] = detcoef2('all',c,s,3);
        
        
        H =    [Ea,Eh,Ev,Ed,...
                 textureGLCM(chd1),textureGLCM(chd2),...
                 textureGLCM(cvd1),textureGLCM(cvd2),...
                 textureGLCM(cdd1), textureGLCM(cdd2)];

% H1 = mean(Ener);
% minValue = min(H1); 
% maxValue = max(H1); 
% range = maxValue - minValue; 
% H = (H1 - minValue)/range
end

