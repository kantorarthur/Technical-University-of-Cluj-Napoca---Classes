function [m,k]=Secant_Method(x0,x1,e)
%Patrulescu UTCN 2024
% the function implements the Secant Method
% it returns the approximate value of solution, m, and the number of steps, k
if (f(x0)*f(x1)>=0)
    fprintf('Change the initial values\n')
    m=[]; k=1;
    return
else
    x2=x1-f(x1)*(x1-x0)/(f(x1)-f(x0));
    k=1;
end
d=abs(x2-x1);
if f(x2)==0
    m=x2;
    return
elseif d<e
    m=x2; 
   return
else
  while (d>e)&&(k<=100)
    x0=x1;
    x1=x2;
    x2=x1-f(x1)*(x1-x0)/(f(x1)-f(x0));
    d=abs(x2-x1);
    k=k+1;
   end
   m=x2;
   if k>100
    fprintf('The method fails to converge in 100 steps\n')
   end
end
