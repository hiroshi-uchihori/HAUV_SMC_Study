


%色リストの作成 
colors = [ 1 0 0; %赤
    0.85 0.33 0.1; %オレンジ
    0 1  1; %水色
    0 1 0.5; %深緑
    0 0 1; %青
    0.6 0.4 0.7; %紫
    1.0 0.4 0.7 %赤紫
    ];

%Plot用ウィンドウ作成
    gcf=figure('Name','SMC_Result','Position',[400,400,800,600]);
    tiledlayout(3,1);

%位置
if ~velflag

    nexttile;
    plot([0 50],[xr,xr],'Color',colors(1,:));grid on;hold on;
    for i = 1:listn
        plot(out(i).result.Time,out(i).result.Data(:,1),'Color',colors(i+1,:));grid on;hold on;
    end

    ylim([-5,10]); 
    ylabel('x[m]]');
    xlabel('Time(s)');
    legend(["指令値",s],'Location','southeast','FontSize',6);
end

%速度
nexttile;
if velflag
    plot([0,50],[ur,ur],"Color",colors(1,:));hold on;
end
for i = 1:listn
    plot(out(i).result.Time,out(i).result.Data(:,2),"Color",colors(i+1,:));grid on;hold on
end
ylim([-3,3]);
ylabel('u[m/s]');
xlabel('Time(s)');
if velflag
    legend(["指令値",s],'Location','southeast','FontSize',6);
else
    legend([s],'Location','southeast','FontSize',6);
end
    

%入力
nexttile;
plot(out(1).result.Time,out(1).result.Data(:,5),"Color",colors(1,:));grid on;hold on %外乱
for i = 1 :listn
    plot(out(i).result.Time,out(i).result.Data(:,4),"Color",colors(i+1,:));grid on;hold on %結果
end 
plot(out(1).result.Time,out(1).result.Data(:,6),"Color",colors(7,:));grid on;hold on %外乱推定

ylim([-170,170]);
ylabel('X (N)');
xlabel('Time(s)');
legend(["外乱",s,"推定外乱"],'Location','southeast','FontSize',6);

exportgraphics(gcf,"_SMC_result.png","Resolution",300);