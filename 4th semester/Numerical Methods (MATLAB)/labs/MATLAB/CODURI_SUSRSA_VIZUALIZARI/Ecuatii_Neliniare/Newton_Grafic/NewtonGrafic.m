function NewtonGrafic(n)
%Flavius Patrulescu 2020%
% functie care "vizualizeaza" metoda Newton pt rezolvarea ecuatiilor
% neliniare 
%%%%%%%%%%%%liniile 6-20 au scopul de a crea butonul din partea de jos a
%figurii, pt mai multe informatii despre aceasta parte a programului va
%recomand sa cititi exemplul de la pagina 32 din cartea lui Cleve Moler
if~isequal (get(gcf,'tag'),'NewtonGrafic')
    shg
    clf reset
   
    uicontrol('position',[300 5 25 22], 'string' ,'>','callback','NewtonGrafic(''+1'')');
    set(gcf,'tag','NewtonGrafic');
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
xmin=1;
xmax=3.5;
x=xmin:0.1:xmax;

x1=3.5;% punctul de pornire, x0 

figure(1)
hold on
box on
set(gca, 'XTickLabelMode', 'manual', 'XTickLabel', []);
set(gca, 'YTickLabelMode', 'manual', 'YTickLabel', []);
set(gca,'xtick',[])
set(gca,'ytick',[])

line([xmin, xmax],[0, 0],'Color','k','LineWidth',2) % axa Ox (negru)
axis([xmin-0.2 xmax+0.2 min(f(x))-0.2 max(f(x))+0.2])% dimensiunea axelor in functie de maximul si minimul functiei f
plot(x,f(x),'Color','b','LineWidth',2)% graficul functiei (albastru)
for i=1:n
    if i==1
        plot(x1,0,'go')% punctul de start (verde si cerculet)
        text(x1,0.2,'\alpha_1') %textul pentru prima iteratie
     line([x1 x1],[0,f(x1)],'Color','g','LineWidth',1.5,'LineStyle',':') % linia care uneste punctele (x1,0) si (x1,f(x1)) (verde)
    
    else
x2=x1-f(x1)/fderiv(x1); % calculul iteratiei urmatoare
plot(x1,f(x1),'r*','MarkerSize',7)
line([x1 x2],[f(x1),0],'Color','r','LineWidth',2) % tangenta la grafic in punctul (x1,f(x1)) (rosu)
line([x2 x2],[0,f(x2)],'Color','g','LineWidth',1.5,'LineStyle',':') %linia care uneste punctele (x2,0) si (x2,f(x2)) pentru noua iteratie (verde)
x1=x2;% se actualizeaza iteratia
 plot(x1,0,'go')
 text(x1,0.2,['\alpha_',num2str(i)])
    end
end

 title(['Newton Method '])