%% 初期化
% ワークスペース・描画ウィンドウ初期化
clear all; close all;
%サブ・スクリプトへのパス設定
addpath('../Libs');
%パラメータ初期化
RBparams;
SMCparams;
DOBparams;
PIDparams;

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
psir =20/180*pi(); %rad
%速度制御指令
rr=20/180*pi(); %rad/s
%% Simulink関数定義
sys=['yaw_response'];
%Simulink関数オープン
open(sys);

%% 実行
out=sim(sys);

%描画
yaw_plot_result;