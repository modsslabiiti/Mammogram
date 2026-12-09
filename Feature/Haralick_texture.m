function feature = Haralick_texture(I)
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
glcm0 = graycomatrix(I,'Offset',of(1,:),'NumLevels',16)+ graycomatrix(I,'Offset',of1(1,:),'NumLevels',16);
% glcm10 = glcm0./sum(sum(glcm0));
glcm1 = graycomatrix(I,'Offset',of(2,:),'NumLevels',16)+ graycomatrix(I,'Offset',of1(2,:),'NumLevels',16);
% glcm11 = glcm1./sum(sum(glcm1));

glcm2 = graycomatrix(I,'Offset',of(3,:),'NumLevels',16)+ graycomatrix(I,'Offset',of1(3,:),'NumLevels',16);
% glcm12 = glcm2./sum(sum(glcm2));

glcm3 = graycomatrix(I,'Offset',of(4,:),'NumLevels',16)+ graycomatrix(I,'Offset',of1(4,:),'NumLevels',16);
% glcm13 = glcm3./sum(sum(glcm3));

feature =[haralick_feature(glcm0),haralick_feature(glcm1),haralick_feature(glcm2),haralick_feature(glcm3)];
end


function F = haralick_feature(foo)

% Entropy
entropy=sum(sum(-((full(spfun(@log2,foo))).*foo)));

% Energy:
energy=sum(sum(foo.*foo));

% Inertia:
[i,j,v]=find(foo);
inertia=sum((((i-1)-(j-1)).*((i-1)-(j-1))).*v);

% Inverse differnece moment:
inverse_diff=sum((1./(1+(((i-1)-(j-1)).*((i-1)-(j-1))))).*v);

% Correlation:
[m,n]=size(foo);

px=sum(foo,2);
[i,j,v]=find(px);
mu_x=sum((i-1).*v);
sigma_x=sum((((i-1)-mu_x).^2).*v);
h_x=sum(sum(-((full(spfun(@log2,px))).*px)));
temp1=repmat(px,[1 m]);

py=sum(foo,1);
[i,j,v]=find(py);
mu_y=sum((j-1).*v);
sigma_y=sum((((j-1)-mu_y).^2).*v);
h_y=sum(sum(-((full(spfun(@log2,py))).*py)));
temp2=repmat(py,[n 1]);

[i,j,v]=find(foo);
correlation=(sum(((i-1)-mu_x).*((j-1)-mu_y).*v))/sqrt(sigma_x*sigma_y);

% Information measures of correlation 1 and 2:
foo1=-(foo.*(((temp1.*temp2)==0)-1));
foo2=-((temp1.*temp2).*((foo1==0)-1));
[i1,j1,v1]=find(foo1);
[i2,j2,v2]=find(foo2);
h1=sum((sum(-(v1.*(log2(v2))))));
info_corr_1=(entropy-h1)/max(h_x,h_y);
[i,j,v]=find(temp1.*temp2);
h2=sum((sum(-(v.*(log2(v))))));
info_corr_2=sqrt((1-exp(-2*(h2-entropy))));

% Sum average, variance and entropy:
[i,j,v]=find(foo);
k=i+j-1;
pk_sum=zeros(max(k),1);
for l=min(k):max(k)
pk_sum(l)=sum(v(find(k==l)));
end

[i,j,v]=find(pk_sum);
sum_avg=sum((i-1).*v);

sum_var=sum((((i-1)-sum_avg).^2).*v);
sum_entropy=sum(-((full(spfun(@log2,pk_sum))).*pk_sum));
% Difference average, variance and entropy:
[i,j,v]=find(foo);
k=abs(i-j);
pk_diff=zeros(max(k)+1,1);
for l=min(k):max(k)
pk_diff(l+1)=sum(v(find(k==l)));
end

[i,j,v]=find(pk_diff);
diff_avg=sum((i-1).*v);
diff_var=sum((((i-1)-diff_avg).^2).*v);
diff_entropy=sum(-((full(spfun(@log2,pk_diff))).*pk_diff));

%**************************************************************************
F= [energy,correlation,inertia,entropy,inverse_diff,sum_avg,...
sum_var,sum_entropy,diff_avg,diff_var,diff_entropy,info_corr_1,...
info_corr_2];
end