function [y]=fd(x)
%Patrulescu UTCN 2024
%the function returns the value of the derivative of  f'(x)
global typex
switch typex
    case 'ex1'
        y=3*x.^2+8*x;
    case 'ex2'
        y=-sin(x)-x;
    case 'ex3'
        y=-2*x.*exp(-x.^2)-2;
    case 'ex4'
        y=exp(-sin(x).^2+x).*(1-2*sin(x).*cos(x))-2;
    case 'ex5'
        y=3*x.^2-2;
    case 'ex6'
        y=4*x.^3+4*x-1;
end
