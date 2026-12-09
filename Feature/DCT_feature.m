function Fv = DCT_feature(I)
% I = (I-min(I(:)))/(max(I(:))-min(I(:)));
  I = adapthisteq(I,'NumTiles',[16,16]);
 I = adapthisteq(I,'NumTiles',[8,8]);
  I = adapthisteq(I,'NumTiles',[4,4]);
IC = dct2(I);
Fv = [];
for j =1:100 
    for i = 1:100
%         disp ('j =')
%         disp(j-i+1)
%         disp('i=')
%         disp(i)
        
    Fv = [Fv IC(i,j)];
    end
end