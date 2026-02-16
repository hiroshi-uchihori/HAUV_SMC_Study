%%  初期化
%ワークスペース・描画ウィンドウ初期化
clear all; close all;
%サブ・スクリプトへのパス設定
addpath('../Libs');
%パラメータ初期化
RBparams;
SMCparams;
DOBparams;

%%検証モード
velflag = 0;

%%  制御指令値
%位置制御指令
xr =5.0; %m
%速度制御指令値
ur=1.0; %m/s
%位置制御指令
yr =0.0; %m
%速度制御指令値
vr=0.2; %m/s
%角度制御指令
psir =0/180*pi(); %rad
%速度制御指令値
rr=5/180*pi(); %rad/s

%%  Simulink関数定義  
sys='surge_response';
%Simulink関数オープン
open(sys);

%%  パラメータスタディー用配列
listn = 5;
etaxlist = [0.1,1,2.5,5,10];
bxlist = [-0.1,-0.25,-0.5,-1.0,-2];
phixlist = [0.1,0.5,1,2,10];
kixlist = [0.01,0.05,0.1,0.5,1];
modellist = [0.5,0.75,1,1.25,1.5];
etaulist = [0.1, 1.0,2.5,5,10];
phiulist = [0.1,0.5,1,5,10];
kiulist = [0.1,0.2,0.3,0.5,1];

%判例用文字列作成
s = strings(1,listn);
for i=1:listn
    s(i) = "η_x="+etaxlist(i);
end

%%  実行
for i = 1:listn
    SMC.etax = etaxlist(i);   
    out(i)=sim(sys);
end 

%%  描画
surge_plot_result;