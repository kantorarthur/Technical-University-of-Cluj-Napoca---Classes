function [a1,a0]=LinearLeastSquares(x,y)
%Patrulescu UTCN 2026
m=length(x);
Sx=sum(x); Sy=sum(y); Sxy=sum(x.*y); Sx2=sum(x.^2);
numitor=m*Sx2-Sx^2;
a0=(Sx2*Sy-Sxy*Sx)/numitor;
a1=(m*Sxy-Sx*Sy)/numitor; 