function SecantaGrafic(n)
%Flavius Patrulescu 2020%
%functie care "vizualizeaza" Metoda Secantei pentru ecuatii neliniare
if~isequal (get(gcf,'tag'),'SecantaGrafic')
    shg
    clf reset
   
    uicontrol('position',[300 5 25 22], 'string' ,'>','callback','SecantaGrafic(''+1'')');
    set(gcf,'tag','SecantaGrafic');
end
if nargin==0
    n=1;
elseif isequal(n,'+1')
     n=get(gcf,'userdata')+1;
end
if n<1,n=1;end
set(gcf,'userdata',n)

%intervalul pentru vizualizare este [xmin,xmax]
xmin=1.5;
xmax=4.5;
x=xmin:0.1:xmax;

x1=1.5;%prima iteratie
x2=4.5;% a doua iteratie


figure(1)
hold on
box on
set(gca, 'XTickLabelMode', 'manual', 'XTickLabel', []);
set(gca, 'YTickLabelMode', 'manual', 'YTickLabel', []);
set(gca,'xtick',[])
set(gca,'ytick',[])

line([xmin, xmax],[0, 0],'Color','k','LineWidth',2)% axa Ox (negru)
axis([xmin-0.2 xmax+0.2 min(f(x))-0.2 max(f(x))+0.2])% dimensiunea axelor in functie de minimul si maximul lui f
plot(x,f(x),'Color','b','LineWidth',2)% graficul functiei (albastru)
for i=1:n
    if (i==1)
        plot(x1,0,'go')%primul punct de pornire (verde si cerculet)
        text(x1,-0.2,'\alpha_1')% textul pentru prima iteratie 
        line([x1 x1],[0,f(x1)],'Color','g','LineWidth',1.5,'LineStyle',':')% linia care uneste punctele (x1,0) cu (x1,f(x1)) (verde)
    
    elseif i==2
        plot(x2,0,'go')% al doilea punct de pornire (verde si cerculet)
        text(x2,-0.2,'\alpha_2')% textul pentru a doua iteratie
        line([x2 x2],[0,f(x2)],'Color','g','LineWidth',1.5,'LineStyle',':')% linia care uneste punctele (x2,0) cu (x2,f(x2)) (verde)
    else
          
x3=x2-f(x2)*(x2-x1)/(f(x2)-f(x1));% calculul iteratiei urmatoare
text(x3,0.2,['\alpha_',num2str(i)])

plot(x1,f(x1),'r*','MarkerSize',7)
plot(x2,f(x2),'r*','MarkerSize',7)
 line([x1 x2],[f(x1),f(x2)],'Color','r','LineWidth',2)% secanta: dreapta care uneste punctele (x1,f(x1)) si (x2,f(x2)) (rosu)
 line([x2 x3],[f(x2),0],'Color','r','LineWidth',2,'LineStyle',':')  
line([x3 x3],[0,f(x3)],'Color','g','LineWidth',1.5,'LineStyle',':')
x1=x2;% se actualizeaza iteratiile
x2=x3;


    end
end

 title(['Secant Method'])