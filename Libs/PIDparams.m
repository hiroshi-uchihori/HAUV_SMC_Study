%% PID gain parameters

%% u control
PID.u.Kp = 6.0e2;
PID.u.Ki = 2.2e2;
PID.u.Kd = 0.0e2;
PID.u.E  = 1.0;

PID.u.Kpl = 6.0e2;
PID.u.Kil = 2.2e2;
PID.u.Kdl = 0.0e2;

PID.u.th  = 0.1;

%% v control
PID.v.Kp = 1.0e2;
PID.v.Ki =  2.0e2;
PID.v.Kd =  0.0;
PID.v.E  = 1.0;

%% r control
%PID.r.Kp = 8.0e1;
%PID.r.Ki =  8.0e1;
%PID.r.Kd = 2.0e1;
PID.r.Kpl = 2.0e2;
PID.r.Kil = 1.2e2;
PID.r.Kdl = 4.0e2;
PID.r.E  = 1.0;

PID.r.Kp = 2.0e2*0.5;
PID.r.Ki = 1.2e2*0.5;
PID.r.Kd = 4.0e2*0.2;

%PID.r.Kpl = 2.0e1;
%PID.r.Kil =  2.0e1;
%PID.r.Kdl = 4.0e1;

PID.r.E  = 1.0;

PID.r.hl = 0.15; %rad/s

%% psi control
PID.psi.Kp = 0.5;
PID.psi.Ki =  0.01;
PID.psi.Kd =  20.0;
PID.psi.E  = 1.0;
%PID.psi.th1 = 5/180*pi(); %方位制御範囲
%PID.psi.th2 = 10/180*pi();  %rad 低レート制御範囲
%PID.psi.th3 = ;  %rad レート0制御→方位制御への切り替え閾値
%PID.psi.rr = 0.3;  %rad/s レート制御時の指令レート
PID.psi.rrl = 0.1;
PID.psi.th1 = 0.26; %rad レート制御→方位制御への切り替え閾値
PID.psi.th2 = 0.1;  %rad レート制御→レート0制御への切り替え閾値
PID.psi.th3 = 0.01;  %rad レート0制御→方位制御への切り替え閾値
PID.psi.rr = 0.2;  %rad/s レート制御時の指令レート

%% X control
PID.x.Kp =  20.0;
PID.x.Ki =  0.0;
PID.x.Kd =  0.1;
PID.x.E  = 1.0;

%% Y control
PID.y.Kp =  40.0;
PID.y.Ki =  0.0;
PID.y.Kd =  0.0;
PID.y.E  = 1.0;

%% Z control
PID.z.Kp = 1.5e2;
PID.z.Ki =  0.0;
PID.z.Kd = 7.0e2;
PID.z.E  = 1.0;


%機体パラメータ（SMCブロックで使用。モデル化誤差を導入）

SMC.Iz = RB.I(3,3);
SMC.Mr =SMC.Iz - RB.Nrd*1.5;
SMC.Nrr = RB.Nrr*1.2;

SMC.Mu=RB.m-RB.Xud*1.5;
SMC.Xu = RB.Xu*1.2;
SMC.Mv=RB.m-RB.Yvd*1.5;
SMC.Yv = RB.Yv*1.2;

SMC.switch = 40.0/180*pi; % レート制御と角度制御の切り替え角度(rad)

SMC.u_ul = 40.0;  %アクチュエータ上限
SMC.u_ll  = -40.0; %アクチュエータ下限

%u制御パラメータ
SMC.u_eta2 = 10;
SMC.u_phi = 1.0;

%v制御パラメータ
SMC.v_eta2 = 10;
SMC.v_phi = 1.0;

% 角度制御パラメータ
SMC.psi_b = -0.5;
SMC.psi_eta = 15;
SMC.psi_phi = 3.0;

%レート制御パラメータ
SMC.r_eta2 = 15;
SMC.r_phi = 4.0;

%レート制御指令値
SMC.rr=20/180*pi; %rad/s