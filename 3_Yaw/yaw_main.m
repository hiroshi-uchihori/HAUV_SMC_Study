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
yr =0.0; %m
%速度制御指令値
vr=0.2; %m/s
%角度制御指令
psir =0/180*pi(); %rad
%速度制御指令値
rr=20/180*pi(); %rad/s

%% Simulink関数定義
sys=['yaw_response'];
%Simulink関数オープン
open(sys);

%% パラメータスタディー用配列
listn = 5;
etapsilist = [0.1,1,2.5,5,10];
bpsilist = [-0.1,-0.25,-0.5,-0.8,-1];
phipsilist = [0.1,0.5,1,2,10];
kipsilist = [0.01,0.05,0.1,0.5,1];
modellist = [0.75,0.9,1,1.1,1.25];
etarlist = [2.5, 5,10,20,30];
phirlist = [0.1,0.5,1,5,10];
kirlist = [0.3,0.6,1,2,3];

%判例用文字列作成
s = strings(1,listn);
for i=1:listn
    s(i) = "Φ_ψ=" +phipsilist(i);
end
%% 実行
for i = 1:listn
    SMC.phipsi = phipsilist(i); 
    out(i)=sim(sys);
end 

%描画
yaw_plot_result;