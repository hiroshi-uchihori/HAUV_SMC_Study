%% 初期化
% ワークスペース・描画ウィンドウ初期化
clear all; close all;
%サブ・スクリプトへのパス設定
addpath('../Libs');
%パラメータ初期化
RBparams;
SMCparams;
DOBparams;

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
rr=5/180*pi(); %rad/s

%% Simulink関数定義
sys=['yaw_response'];
%Simulink関数オープン
open(sys);

%% パラメータスタディー用配列
listn = 5;
etapsilist = [0.1,1,3,5,10];
bpsilist = [-0.1,-0.5,-0.7,-0.8,-1];
phipsilist = [0.1,0.5,1,2,10];
kipsilist = [0.01,0.05,0.1,0.5,1];
modellist = [0.75,0.9,1,1.1,1.25];
etarlist = [1, 3,5,7,10];
phirlist = [0.1,0.5,1,5,10];
kirlist = [0.2,0.4,0.6,0.8,1];

%% 実行
for i = 1:listn
    SMC.Nrr= modellist(i)*RB.Nrr;
    out(i)=sim(sys);
end 

%描画
yaw_plot_result;