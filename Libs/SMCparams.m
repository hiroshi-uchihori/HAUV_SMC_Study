%パラメータスタディー用

%%偏差制限
%位置 2m以上の偏差は積分スライディングモード制御で用いない
SMC.eu_pos = 2.0; 
SMC.el_pos = -2.0;

%角度 20deg以上の偏差は積分スライディングモード制御で用いない
SMC.eu_rad = 20.0/180*pi();
SMC.el_rad = -20.0/180*pi();

%% 縦方向制御パラメータ
%機体パラメータ（SMCブロックで使用。モデル化誤差を導入）
SMC.M = 290.0;
SMC.Xu = -83.68;
SMC.Xud = -170.0;
SMC.Mu =SMC.M - SMC.Xud;

SMC.u_ul = 160.0;  %アクチュエータ上限
SMC.u_ll  = -160.0; %アクチュエータ下限

% 位置制御パラメータ
SMC.bx = -0.5; %-0.8/3.0;
SMC.etax = 2.5;%0.5; %2.0
SMC.phix = 1.0;%1.0
SMC.Kix = 0.05; %0.01

%速度制御パラメータ
SMC.etau = 2.5;
SMC.phiu = 1.0;
SMC.Kiu = 0.3;

%% 横方向制御パラメータ
%機体パラメータ（SMCブロックで使用。モデル化誤差を導入）
SMC.Yv = -262.2;
SMC.Yvd = -500.0;
SMC.Mv =SMC.M - SMC.Yvd;

SMC.v_ul = 80.0;  %アクチュエータ上限
SMC.v_ll  = -80.0; %アクチュエータ下限

% 位置制御パラメータ
SMC.by = -0.5;
SMC.etay = 2.5;
SMC.phiy = 1.0;
SMC.Kiy = 0.06;

%速度制御パラメータ
SMC.etav = 2.5;
SMC.phiv = 1.0;
SMC.Kiv = 0.5;

%%ヨー方向制御パラメータ
%機体パラメータ（SMCブロックで使用。モデル化誤差を導入）
SMC.Iz = 53.68;
SMC.Nrr = -134.5;
SMC.Nrd = -29.80;
SMC.Mr =SMC.Iz - SMC.Nrd;

SMC.r_ul = 40.0;  %アクチュエータ上限
SMC.r_ll  = -40.0; %アクチュエータ下限

% 角度制御パラメータ
SMC.bpsi = -0.5;
SMC.etapsi = 2.5;
SMC.phipsi = 1.0;
SMC.Kipsi = 0.1;

%レート制御パラメータ
SMC.etar = 2.5;
SMC.phir= 1.0;
SMC.Kir = 1.0;

%% 上下方向制御パラメータ
%機体パラメータ（SMCブロックで使用。モデル化誤差を導入）
SMC.M = 290.0;
SMC.Zw = -108.7;
SMC.Zwd = -400.0;
SMC.Mw =SMC.M - SMC.Zwd;

SMC.w_ul = 60.0;  %アクチュエータ上限
SMC.w_ll  = -60.0; %アクチュエータ下限

% 位置制御パラメータ
SMC.bz = -0.5;
SMC.etaz = 2.5;
SMC.phiz = 1.0;
SMC.Kiz = 0.04;

%速度制御パラメータ
SMC.etaw = 2.5;
SMC.phiw = 1.0;
SMC.Kiw = 0.2;
SMC.cw = 1.0;
