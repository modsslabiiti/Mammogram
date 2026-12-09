function h1 = blockzernike(I,W1,W2,m)
s = size(I);
s1 =fix(s(1)/W1);
 s2 = fix(s(2)/W2);
 x1 = mod(s(1),W1);
 x2 = mod(s(2),W2);
  i1 = 0;
 h1=[];
for i =1:s1:s(1)-x1-1
    i1 = i1+1;
    j1 = 0;
    for j = 1:s2:s(2)-x2-1
        j1 = j1+1;       
        X = I(i:1:i+s1-1,j:1:j+s2-1);
        if j ==1&i==2
            X(i:1:i+s1-1,j:1:j+s2-1) = 0;
        end

        h1 = [h1 getzenerike(X,m)];
    end
end
end