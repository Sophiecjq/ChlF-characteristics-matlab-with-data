close all
y1=[15
12
15
18
22
34
33
37
9
63

];
x1=[0.983286908
0.659008464
0.91643454
0.88585209
0.832535885
0.559643255
0.610698366
0.596226415
0.541603631
0.370510397
];

t=linspace(0.3,1);
yt1=@(t)(-51.613*t+ 62.915);

figure(1)
scatter(x1,y1,'k')
hold on
plot(t,yt1(t),'k')
X=[ones(size(x1)),x1];
[b,bint,r,rint,stats] = regress(y1,X,0.05)
xlabel('NPQ')
tauSymbol=char([55349 57103]);
additional=' (s)';
Fulllabel=[tauSymbol,additional];
% ylabel(char(964), 'FontName', 'Times')
ylabel(Fulllabel);
legend('Measurement','Regression')
