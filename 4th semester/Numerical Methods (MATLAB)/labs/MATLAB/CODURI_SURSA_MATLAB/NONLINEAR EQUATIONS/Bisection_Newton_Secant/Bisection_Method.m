function [m,k]=Bisection_Method(a,b,e)
%Patrulescu UTCN 2024
% the function implements the Bisection Method
% it returns the approximate value of solution, m, and the number of steps, k
m=a+(b-a)/2;
d=abs(b-a);
k=1;
while (d>e)&&(k<=100)
    if sign(f(a))*sign(f(m))<0
        b=m;
    else
        a=m;
    end
 m=a+(b-a)/2;
 d=abs(b-a);
 k=k+1;
   if f(m)==0
      break
  end
end
if k>100
    fprintf('The method do not converge in 100 steps\n')
end
