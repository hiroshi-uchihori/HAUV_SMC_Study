%% 初期化
% ワークスペース・描画ウィンドウ初期化
clear all; close all;
%サブ・スクリプトへのパス設定
addpath('../Libs');
%パラメータ初期化
RBparams;
SMCparams;
DOBparams;

%%検証モード
velflag = 0;

%% 制御指令値
%位置制御指令
xr =0.0; %m
%速度制御指令値
ur=0.5; %m/s
%位置制御指令
yr =2.0; %m
%速度制御指令値
vr=0.2; %m/s
%角度制御指令
psir =0/180*pi(); %rad
%速度制御指令値
rr=5/180*pi(); %rad/s

%%  Simulink関数定義
sys=['sway_response'];
%Simulink関数オープン
open(sys);

%%  パラメータスタディー用配列
listn = 5;
etaylist = [0.5,1.0,2.5,5.0,10];
bylist = [-0.1,-0.25,-0.5,-1.0,-2];
phiylist = [0.1,0.5,1,2,10];
kiylist = [0.03,0.06,0.1,0.12,0.3];
modellist = [0.5,0.75,1,1.25,1.5];
etavlist = [0.1, 1.0,2.5,5,10];
phivlist = [0.1,0.5,1,5,10];
kivlist = [0.2,0.3,0.5,0.7,1];

%凡例用文字列
s = strings(1,listn);
for i = 1:listn
    s(i) = "Ki_y="+kiylist(i);
end

%%  実行
for i = 1:listn
    SMC.Kiy= kiylist(i);
    out(i)=sim(sys);
end 

%描画
sway_plot_result;