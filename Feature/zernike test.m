clear all
img= imread('E:\DDSM\DDSM\Patch\cases\CALCIFICATION\BENIGN\ROUND_AND_REGULAR\CLUSTERED\mask\benigns\benign_04\case0257\C_0257_1.LEFT_CC1.png');
m = 4
n = 2;
[Z, A, Phi] = Zernikmoment(img,n,m)