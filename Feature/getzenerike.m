function [s] = getzenerike(imageName,m)
k1 =0;
s=[];
for i = 1:m
  for j = 0:i
%       if i <=10
        if mod(j-abs(i),2) == 0
         k1 = k1+1;
         [Z, A, Phi]= Zernikmoment(imageName,i,j);
         s = [s A];
         end
%       elseif i>10
%          if mod(j-abs(i),4) == 0
%          k1 = k1+1;
%          [Z, A, Phi]= Zernikmoment(imageName,i,j);
%          s = [s A];
%          end
%           end
    end
  end


minValue = min(s); 
maxValue = max(s); 
range = maxValue - minValue; 
if range==0
range =1;
end
s = (s - minValue) / range;
end

