
rcontrol=0;

%色リストの作成 
colors = [ 1 0 0; %赤
    0.85 0.33 0.1; %オレンジ
    0 1  1; %水色
    0 1 0.5; %深緑
    0 0 1; %青
    0.6 0.4 0.7; %紫
    1.0 0.4 0.7
    ];

gcf=figure('Name','SMC_Result','Position',[400,400,800,800]);
tiledlayout(3,1);

%角度
if ~rcontrol

nexttile;
    plot([0 50],[psir,psir]*180/pi(),'Color',colors(1,:));grid on;hold on;
plot(out.pid.Time,out.pid.Data(:,1)*180/pi(),'Color',colors(4,:));grid on;hold on;
plot(out.smc.Time,out.smc.Data(:,1)*180/pi(),'Color',colors(5,:));grid on;hold on;

ylim([0,50]); 
ylabel('ψ[deg]]');
xlabel('Time(s)');
    legend(["指令値","PID","ISMC"],'Location','northeast','FontSize',6);
end

%速度
nexttile;

if rcontrol
    plot([0,50],[rr,rr]*180/pi,"Color",colors(1,:));hold on;
end
plot(out.pid.Time,out.pid.Data(:,2)*180/pi(),"Color",colors(4,:));grid on;hold on
plot(out.smc.Time,out.smc.Data(:,2)*180/pi(),"Color",colors(5,:));grid on;hold on

ylim([-10,10.0]);
ylabel('r[deg/s]');
xlabel('Time(s)');
if rcontrol
    legend("指令値","PID","ISMC",'Location','southeast','FontSize',6);
else
    legend("PID","ISMC",'Location','southeast','FontSize',6);
end
%入力
nexttile;
plot(out.pid.Time,out.pid.Data(:,4),"Color",colors(4,:));grid on;hold on
plot(out.smc.Time,out.smc.Data(:,4),"Color",colors(5,:));grid on;hold on

plot(out.smc.Time,out.smc.Data(:,5),"Color",colors(7,:));grid on;hold on
%plot(out.smc.Time,out.smc.Data(:,6),"Color",colors(7,:));grid on;hold on

ylim([-10,30]);
ylabel('N (N-m)');
xlabel('Time(s)');
legend(["PID","ISMC","外乱"],'Location','southeast','FontSize',6);

exportgraphics(gcf,"_result.png","Resolution",300);