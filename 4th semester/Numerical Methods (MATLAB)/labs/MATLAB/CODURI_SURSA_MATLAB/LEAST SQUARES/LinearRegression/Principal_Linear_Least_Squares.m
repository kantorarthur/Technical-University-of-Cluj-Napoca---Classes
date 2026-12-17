%Patrulescu UTCN 2024/2026
%We obtain the coefficients a_0,a_1 for linear least square approximation
clc
clear 
close all
global typex
typex='ex1';
[x,y]=LeastSquareData;


[a1,a0]=LinearLeastSquares(x,y);

xp=min(x)-1:0.05:max(x)+1;
yp=a1*xp+a0;

figure(1)
hold on
box on
set(gca, 'XTickLabelMode', 'manual', 'XTickLabel', []);
set(gca, 'YTickLabelMode', 'manual', 'YTickLabel', []);
set(gca,'xtick',[])
set(gca,'ytick',[])
plot(x,y,'ro','MarkerSize',7,'MarkerFaceColor','r')
plot(xp,yp,'Color','k','LineWidth',2)