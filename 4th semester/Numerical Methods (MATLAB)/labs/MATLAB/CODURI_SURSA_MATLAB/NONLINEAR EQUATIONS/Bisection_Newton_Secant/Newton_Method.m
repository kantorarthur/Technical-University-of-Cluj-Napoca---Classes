function [m,k]=Newton_Method(x0,e)
%Patrulescu UTCN 2024
% the function implements the Newton Method
% it returns the approximate value of solution, m, and the number of steps, k
if fd(x0)==0
    fprintf('Change the initial value\n')
    m=[]; k=1;
    return
else
    xn=x0-f(x0)/fd(x0);
    k=1;
end
d=abs(xn-x0);
if f(xn)==0
    m=xn;
    return
elseif d<e
    m=xn; 
   return
else
  while (d>e)&&(k<=100)
    x0=xn;
    xn=x0-f(x0)/fd(x0);
    d=abs(xn-x0);
    k=k+1;
   end
   m=xn;
   if k>100
    fprintf('The method fails to converge in 100 steps\n')
   end
end
