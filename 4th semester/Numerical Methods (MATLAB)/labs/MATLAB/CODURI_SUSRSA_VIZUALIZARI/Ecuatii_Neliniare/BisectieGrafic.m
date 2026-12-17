    function BisectieGrafic(n)
%Flavius Patrulescu 2024%
% functie care "vizualizeaza" metoda Bisectiei pt rezolvarea ecuatiilor
% neliniare 
%%%%%%%%%%%%liniile 6-20 au scopul de a crea butonul din partea de jos a
%figurii, pt mai multe informatii despre aceasta parte a programului va
%recomand sa cititi exemplul de la pagina 32 din cartea lui Cleve Moler
set(gca, 'XTickLabelMode', 'manual', 'XTickLabel', []);
set(gca, 'YTickLabelMode', 'manual', 'YTickLabel', []);
set(gca,'xtick',[])
set(gca,'ytick',[])
if~isequal (get(gcf,'tag'),'BisectieGrafic')
    shg
    clf reset
   
    uicontrol('position',[300 5 25 22], 'string' ,'>','callback','BisectieGrafic(''+1'')');
    set(gcf,'tag','BisectieGrafic');
end
if nargin==0
    n=1;
elseif isequal(n,'+1')
     n=get(gcf,'userdata')+1;
end
if n<1,n=1;end
set(gcf,'userdata',n)
%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%intervalul pentru vizualizare este [xmin, xmax] %%%%
xmin=0;
xmax=3.5;
a1=xmin;
b1=xmax;
m1=(a1+b1)/2;
alpha=m1-0.5;

 figure(1)
 hold on
box on

% line([xmin, xmax],[xmax, xmax],'Color','k','LineWidth',2) % intervalul de start
axis([xmin-0.2 xmax+0.2 xmin-0.2 xmax+0.2])% dimensiunea axelor
for i=1:n
    if i==1
        set(gca, 'XTickLabelMode', 'manual', 'XTickLabel', []);
        set(gca, 'YTickLabelMode', 'manual', 'YTickLabel', []);
        set(gca,'xtick',[])
        set(gca,'ytick',[])
        line([a1, b1],[xmax, xmax],'Color','k','LineWidth',2) % intervalul de start
        plot(m1,xmax,'go')% 
        text(m1-0.05,xmax-0.1,'\alpha_1')
        plot(a1,xmax,'r*')
        text(a1-0.05,xmax-0.15,'a_1') 
        plot(b1,xmax,'r*')
        text(b1+0.05,xmax-0.15,'b_1')
        plot(alpha,xmax,'ro')
        text(alpha,xmax+0.1,'$\alpha$','Interpreter','Latex')
        for j=m1:0.05:b1
            line([j,j+0.05],[xmax,xmax+0.1],'Color','k')
        end
        b2=m1;
        a2=a1;
        m2=(a2+b2)/2;
        xmax=xmax-0.75;
    elseif (i==2)
        line([a2, b2],[xmax, xmax],'Color','k','LineWidth',2) % intervalul de start
        plot(m2,xmax,'go')% 
        text(m2-0.05,xmax-0.15,'\alpha_2')
        plot(a2,xmax,'r*')
        text(a2-0.05,xmax-0.15,'a_2') 
        plot(b2,xmax,'r*')
        text(b2,xmax-0.15,'b_2')
        plot(alpha,xmax,'ro')
        text(alpha,xmax+0.1,'$\alpha$','Interpreter','Latex')
         for j=a2:0.05:m2
            line([j,j-0.05],[xmax,xmax+0.1],'Color','k')
        end
        b3=b2;
        a3=m2;
        m3=(a3+b3)/2;
        xmax=xmax-0.75;
     elseif (i==3)
        line([a3, b3],[xmax, xmax],'Color','k','LineWidth',2) % intervalul de start
        plot(m3,xmax,'go')% 
        text(m3,xmax-0.1,'\alpha_3')
        plot(a3,xmax,'r*')
        text(a3-0.05,xmax-0.15,'a_3') 
        plot(b3,xmax,'r*')
        text(b3,xmax-0.15,'b_3')
        plot(alpha,xmax,'ro')
        text(alpha,xmax+0.1,'$\alpha$','Interpreter','Latex')
         for j=m3:0.05:b3
            line([j,j+0.05],[xmax,xmax+0.1],'Color','k')
        end
        b4=m3;
        a4=a3;
        m4=(a4+b4)/2;   
        xmax=xmax-0.75;
     elseif (i==4)
        line([a4, b4],[xmax, xmax],'Color','k','LineWidth',2) % intervalul de start
        plot(m4,xmax,'go')% 
        text(m4,xmax-0.1,'\alpha_4')
        plot(a4,xmax,'r*')
        text(a4-0.05,xmax-0.15,'a_4') 
        plot(b4,xmax,'r*')
        text(b4,xmax-0.15,'b_4')
        plot(alpha,xmax,'ro')
        text(alpha,xmax+0.1,'$\alpha$','Interpreter','Latex')
         for j=a4:0.05:m4
            line([j,j-0.05],[xmax,xmax+0.1],'Color','k')
        end
        b5=b4;
        a5=m4;
        m5=(a5+b5)/2;   
        xmax=xmax-0.75;
     elseif (i==5)
        line([a5, b5],[xmax, xmax],'Color','k','LineWidth',2) % intervalul de start
        plot(m5,xmax,'go')% 
        text(m5,xmax-0.1,'\alpha_5')
        plot(a5,xmax,'r*')
        text(a5-0.05,xmax-0.15,'a_5') 
        plot(b5,xmax,'r*')
        text(b5,xmax-0.15,'b_5')
        plot(alpha,xmax,'ro')
        text(alpha,xmax+0.1,'$\alpha$','Interpreter','Latex')
         for j=a5:0.05:m5
            line([j,j-0.05],[xmax,xmax+0.1],'Color','k')
        end
         xmax=xmax-0.25;
    else
       line([alpha,alpha],[xmax,xmax-0.25],'Color','k','LineWidth',2,'LineStyle',':') 
     end
end

 title(['Bisection method '])