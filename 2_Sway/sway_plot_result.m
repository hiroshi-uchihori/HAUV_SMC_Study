
%色リストの作成 
colors = [ 1 0 0; %赤
    0.85 0.33 0.1; %オレンジ
    0 1  1; %水色
    0 1 0.5; %深緑
    0 0 1; %青
    0.6 0.4 0.7; %紫
    1.0 0.4 0.7 %赤紫
    ];

%描画ウィンドウ
gcf=figure('Name','SMC_Result','Position',[400,400,800,600]);
tiledlayout(3,1);

if ~velflag
    %位置
    nexttile;
    plot([0 50],[yr,yr],'Color',colors(1,:));grid on;hold on;
    for i = 1:listn
        plot(out(i).result.Time,out(i).result.Data(:,1),'Color',colors(i+1,:));grid on;hold on;
    end

    ylim([-1,3]); 
    ylabel('y[m]]');
    xlabel('Time(s)');
    legend(["指令値",s],'Location','northeast','FontSize',6);
end

%速度
nexttile;
if velflag
    plot([0,50],[vr,vr],"Color",colors(1,:));hold on;
end
for i = 1:listn
    plot(out(i).result.Time,out(i).result.Data(:,2),"Color",colors(i+1,:));grid on;hold on
end
ylim([-0.1,0.3]);
ylabel('v[m/s]');
xlabel('Time(s)');

if velflag
    legend(["指令値",s],'Location','southeast','FontSize',6);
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

ylim([-110,110]);
ylabel('Y (N)');
xlabel('Time(s)');
legend(["外乱",s,"推定外乱"],'Location','southeast','FontSize',6);

exportgraphics(gcf,"_SMC_result.png","Resolution",300);