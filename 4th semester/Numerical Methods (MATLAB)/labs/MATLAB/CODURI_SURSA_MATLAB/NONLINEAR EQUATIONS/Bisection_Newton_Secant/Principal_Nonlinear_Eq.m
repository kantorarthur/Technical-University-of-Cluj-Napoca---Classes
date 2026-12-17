%Patrulescu UTCN 2024
clear
clc
close all
global typex
typex='ex3';
q=ftitle; % a string variable which describe using Latex symbols the function f (see title)
[a,b,x0n,x0s,x1s]=LimitsInt; % the ends of the interval and the initial values for Newton and Secant method
x=a-0.5:0.05:b+0.5; % the vector x is used to plot the graphic of function f
nx=length(x); % determines the length of the vector x
y=f(x); %determines the values of vector f(x)
z=zeros(1,nx);% the vector z is used to plot the abscissa Ox  
figure(1)
hold on
box on
axis([a-0.6 b+0.6 min(y)-0.15 max(y)+0.15]) % set the axis
title(['The Graphic of ',q],'Interpreter','Latex')% title with f(x)
xlabel ('$x$','Interpreter','Latex')
ylabel ('$f(x)$','Interpreter','Latex')
plot(x,y,'Color','m','LineWidth',1.5)
plot(x,z,'Color','k','LineWidth',2)
fprintf('NUMERICAL METHODS FOR NONLINEAR EQUATIONS\n\n')
fprintf('To introduce a new example modify: LimitsInt, ftitle, f and fd\n\n ')
e=10^(-10); % constant used in stop condition
%BISECTION METHOD
fprintf('BISECTION METHOD\n')
tic
[mb,kb]=Bisection_Method(a,b,e);
timeb=toc;
fprintf('The approx. sol. is %.5f obtained in %d steps\n',mb,kb)
fprintf('The exectution time for Bisection Method is %.7f\n',timeb)
fprintf('-------------------------------------------\n\n')
%NEWTON METHOD
fprintf('NEWTON METHOD\n')
% x0=InitValueNewton; %initial value for Newton method
tic
[mn,kn]=Newton_Method(x0n,e);
timen=toc;
fprintf('The approx. sol. is %.5f obtained in %d steps\n',mn,kn)
fprintf('The exectution time for Newton Method is %.7f\n',timen)
fprintf('-------------------------------------------\n\n')
%SECANT METHOD
fprintf('SECANT METHOD\n')
% [x0,x1]=InitValueSecant; % initial values for Secant Method
tic 
[ms,ks]=Secant_Method(x0s,x1s,e);
times=toc;
fprintf('The approx. sol. is %.5f obtained in %d steps\n',ms,ks)
fprintf('The exectution time for Secant Method is %.7f\n',times)
fprintf('-------------------------------------------\n\n')





