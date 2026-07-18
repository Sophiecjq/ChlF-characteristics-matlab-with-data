close all
y1=[0.020334262
0.028516727
0.020427112
0.017883756
0.014112183
0.013564887
0.012251704
0.006636967
0.008131681
0.007384394
0.007241203
0.008068583
0.00084016

];
x1=[0.952067788
0.90653851
0.883394461
0.866447452
0.845073985
0.832047553
0.775262426
0.746174276
0.709624383
0.676489187
0.647401037
0.577463007
0.522448463

];
x1=x1*100;
t=linspace(50,100);
yt1=@(t)(0.0501/100*t- 0.0256);

figure(1)
scatter(x1,y1,'k')
hold on
plot(t,yt1(t),'k')
X=[ones(size(x1)),x1];
[b,bint,r,rint,stats] = regress(y1,X,0.05)
xlabel('RWC (%)')
tauSymbol=char([55349 57103]);
additional='Y(II)/';
Fulllabel=[additional,tauSymbol];
% ylabel(char(964), 'FontName', 'Times')
ylabel(Fulllabel);
legend('Measurement','Regression')
