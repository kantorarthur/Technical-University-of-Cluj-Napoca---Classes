function NewtonFourierGrafic(n)
%Flavius Patrulescu 2024%
% functie care "vizualizeaza" metoda Newton-Fourier pt rezolvarea ecuatiilor
% neliniare 
%%%%%%%%%%%%liniile 6-20 au scopul de a crea butonul din partea de jos a
%figurii, pt mai multe informatii despre aceasta parte a programului va
%recomand sa cititi exemplul de la pagina 32 din cartea lui Cleve Moler
if~isequal (get(gcf,'tag'),'NewtonFourierGrafic')
    shg
    clf reset
   
    uicontrol('position',[300 5 25 22], 'string' ,'>','callback','NewtonFourierGrafic(''+1'')');
    set(gcf,'tag','NewtonFourierGrafic');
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
%intervalul pentru vizualizare este [xmin,xmax]
xmin=5.5;
xmax=8;
x=xmin:0.1:xmax;

x1=8;%prima iteratie
z1=5.5;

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
         plot(z1,0,'mo')% punctul de start (verde si cerculet)
        text(z1,0.2,'\beta_1') %textul pentru prima iteratie
     line([z1 z1],[0,f(z1)],'Color','m','LineWidth',1.5,'LineStyle',':') 
    else
x2=x1-f(x1)/fderiv(x1); % calculul iteratiei urmatoare
z2=z1-f(z1)/fderiv(x1);
plot(x1,f(x1),'r*','MarkerSize',7)
plot(z1,f(z1),'m*','MarkerSize',7)
line([x1 x2],[f(x1),0],'Color','r','LineWidth',2) % tangenta la grafic in punctul (x1,f(x1)) (rosu)
 line([x2 x2],[0,f(x2)],'Color','g','LineWidth',1.5,'LineStyle',':') %linia care uneste punctele (x2,0) si (x2,f(x2)) pentru noua iteratie (verde)

line([z1 z2],[f(z1),0],'Color','y','LineWidth',2) % tangenta la grafic in punctul (x1,f(x1)) (rosu)
 line([z2 z2],[0,f(z2)],'Color','m','LineWidth',1.5,'LineStyle',':') %linia care uneste pun

x1=x2;% se actualizeaza iteratia
z1=z2;
 plot(x1,0,'go')
 text(x1,0.2,['\alpha_',num2str(i)])
 
 plot(z1,0,'mo')
 text(z1,0.2,['\beta_',num2str(i)])
    end
end

 title(['Metoda Newton Fourier '])