function Dc = Differentiable(Inp, Class);
classLabel = unique(Class)
for i = 1:length(classLabel)
PT  = Inp(find(Class==classLabel(i)),:);
U(i,:) = mean(PT);
n(i) = size(PT,1);
ST(i,:) = std(PT);
end
 size(U)
% n= size(Inp,1)
Dc = zeros(1,size(Inp,2));
for i = 1:size(Inp,2)
 Dc(1,i) =   abs(U(1,i)-U(2,i))./sqrt((((ST(2,i))^2)/n(1))+(((ST(2,i))^2)/n(2))); 
end
