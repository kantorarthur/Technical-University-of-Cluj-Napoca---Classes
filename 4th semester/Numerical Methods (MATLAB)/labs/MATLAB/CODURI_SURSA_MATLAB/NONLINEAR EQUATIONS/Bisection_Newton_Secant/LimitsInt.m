function [a,b,x0n,x0s,x1s]=LimitsInt
%Patrulescu 2024
%returns the limits of the inverval which contains the solution (Inermedite Value Theorem)
%also returns the initial values for Newton and Secant methods
global typex
switch typex
    case 'ex1'
        a=1;b=2;
        x0n=2;
        x0s=1; x1s=2;
    case 'ex2'
        a=0.5; b=1.5;
        x0n=1.75;
        x0s=0.5;x1s=2;
    case 'ex3'
        a=0;b=1;
        x0n=1;
        x0s=0;x1s=1;
    case 'ex4'
        a=0;b=1.5;
        x0n=0;
        x0s=0;x1s=1.5;
    case 'ex5'
        a=3/4;b=2;
        x0n=1.5;
        x0s=3/4;x1s=1.5;
    case 'ex6'
        a=0;b=2;
        x0n=1;
        x0s=1;x1s=2;
end