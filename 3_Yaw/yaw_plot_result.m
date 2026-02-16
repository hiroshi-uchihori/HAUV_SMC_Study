
%色リストの作成 
colors = [ 1 0 0; %赤
    0.85 0.33 0.1; %オレンジ
    0 1  1; %水色
    0 1 0.5; %深緑
    0 0 1; %青
    0.6 0.4 0.7; %紫
    1.0 0.4 0.7
    ];

gcf=figure('Name','SMC_Result','Position',[400,400,800,600]);
tiledlayout(3,1);

%角度
if ~velflag
    nexttile;

    plot([0 50],[psir,psir]*180/pi(),'Color',colors(1,:));grid on;hold on;
    for i = 1:listn
        plot(out(i).result.Time,out(i).result.Data(:,1)*180/pi(),'Color',colors(i+1,:));grid on;hold on;
    end

    ylim([-5,5]); 
    ylabel('ψ[deg]]');
    xlabel('Time(s)');
    legend(["指令値",s],'Location','southeast','FontSize',6);
end

%速度
nexttile;
if velflag
    plot([0,50],[rr,rr]*180/pi,"Color",colors(1,:));hold on;
end

for i = 1:listn
    plot(out(i).result.Time,out(i).result.Data(:,2)*180/pi(),"Color",colors(i+1,:));grid on;hold on
end
ylim([-5.0,5.0]);
ylabel('r[deg/s]');
xlabel('Time(s)');
if velflag
    legend(["指令値",s],'Location','southwest','FontSize',6);
else
    legend([s],'Location','southeast','FontSize',6);
end

%入力
nexttile;
plot(out(1).result.Time,out(1).result.Data(:,5),"Color",colors(1,:));grid on;hold on
for i = 1 :listn
    plot(out(i).result.Time,out(i).result.Data(:,4),"Color",colors(i+1,:));grid on;hold on
end 
plot(out(1).result.Time,out(1).result.Data(:,6),"Color",colors(7,:));grid on;hold on
ylim([-40,40]);
ylabel('N (N-m)');
xlabel('Time(s)');
legend(["外乱",s,"推定外乱"],'Location','southeast','FontSize',6);

exportgraphics(gcf,"_SMC_result.png","Resolution",300);