function	[A_nm,zmlist,V_nm]	= zernike(img,m)
% img= imread('E:\DDSM\DDSM\Patch\cases\CALCIFICATION\BENIGN\ROUND_AND_REGULAR\CLUSTERED\mask\benigns\benign_04\case0257\C_0257_1.LEFT_CC1.png');
% n = 20;
% m = 0;
% if nargin>0
if nargin==1
	n	= 0;
end
d		= size(img);			
img		= double(img);
xstep		= 2/(d(1)-1);
ystep		= 2/(d(2)-1);
[x,y]		= meshgrid(-1:xstep:1,-1:ystep:1);
circle1		= x.^2 + y.^2;
inside		= find(circle1<=1);
mask		= zeros(d);
mask(inside)	= ones(size(inside));
[cimg,cidx]	= clipimg(img,mask);
z		= clipimg(x+i*y,mask);
p		= 0.9*abs(z);   
theta		= angle(z);
c	= 1;
A_nm=[];
zmlist=[];
V_nm =[];
for order=1:m
	n1	= order;
	for r=order:m
		V_nmt		= zpoly(n1,m,p,theta);
		zprod		= cimg.*conj(V_nmt);
		A_nm		= [A_nm (n1+1)*sum(sum(zprod))/pi];
		zmlist	= [zmlist;n1 m];
		V_nm	= [V_nm V_nmt];
		 
	end
end


function [cimg,cindex,dim]	= clipimg(img,mask)

dim	= size(img);
cindex	= find(mask~=0);
cimg	= img(cindex);
return;

function	[m]	= zpossible(n)
if iseven(n)
	m	= 0:2:n;
else
	m	= 1:2:n;
end
return;

function	[V_nm,mag,phase]	= zpoly(n,m,p,theta)
R_nm	= zeros(size(p));
a	= (n+abs(m))/2;
b	= (n-abs(m))/2;
total	= b;
for s=0:total
	num	= ((-1)^s)*fac(n-s)*(p.^(n-2*s));
	den	= fac(s)*fac(a-s)*fac(b-s);
	R_nm	= R_nm + num/den;
end
mag	= R_nm;
phase	= m*theta;
V_nm	= mag.*exp(i*phase);
return;

function [factorial]	= fac(n)
maxno		= max(max(n));
zerosi		= find(n<=0);
n(zerosi)	= ones(size(zerosi));
factorial	= n;
findex		= n;
for i=maxno:-1:2
	cand		= find(findex>2);
	candidates	= findex(cand);
	findex(cand)	= candidates-1;
	factorial(cand)	= factorial(cand).*findex(cand);
end
return;

function [verdict]	= iseven(candy)
verdict		= zeros(size(candy));
isint		= find(isint(candy)==1);
divided2	= candy(isint)/2;
evens		= (divided2==floor(divided2));
verdict(isint)	= evens;
return;

function [verdict]	= isint(candy)
verdict	= double(round(candy))==candy;
return;