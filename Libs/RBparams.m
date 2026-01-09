%%%%%%%%%%%%%%%%%%%%%%%
%% Hobarin PARAMETERS %
%%%%%%%%%%%%%%%%%%%%%%%

%% General params
RB.wd=1024;%[kg/m2]water density

%% Tidal Current Params
RB.TC.speed =0.0;
RB.TC.offset = 0.0;

%% Vehicle initial state
RB.x0=0;%[m] initial position x axis
RB.y0=0;%[m] initial position y axis
RB.z0=0;%[m] initial position z axis
RB.phi0=0;%[rad] initial asset - yaw
RB.theta0=0;%[rad] initial asset - pitch
RB.psy0=0;%[rad] initial asset - roll

RB.u0=0.0;%[m/s] initial speed x axis
RB.v0=0;%[m/s] initial speed y axis
RB.w0=0;%[m/s] initial speed z axis
RB.p0=0;%[rad/s] initial angular speed - yaw
RB.q0=0;%[rad/s] initial angular speed - pitch
RB.r0=0;%[rad/s] initial angular speed - roll

%% Mass parameters
%Rigid body mass parameters
RB.xb=0;%[m] AUV CoG x axis
RB.yb=0;%[m] AUV CoG y axis
RB.zb= -0.164099;%[m] AUV CoG z axis
RB.I=[53.8 0 0 ; 0 29.76 0; 0 0 53.68];%inertia matrix
RB.W=291.0*9.81;%[N] Vehicle weight force
RB.B=291.0*9.81;%[N] Vehicle buoyancy force
RB.m=RB.W/9.81;%[kg] Hobarin mass

%Rigid body system inertia matrix
%
RB.M11 = eye(3)*RB.m;
RB.M12 = zeros(3);
RB.M21 = zeros(3);
RB.M22 = RB.I; 
RB.MRB=[RB.M11,RB.M12;RB.M21,RB.M22];

RB.invMRB=inv(RB.MRB);

%Added mass coeff
RB.Xud= -170.0;%[kg]  -235.7946
RB.Yvd= -500.0;%[kg]-716.4873  
RB.Zwd= -400.0;%[kg]-663.5802 
RB.Kpd= -11.5568;%[kg m2/rad] 
RB.Mqd= -37.5165;%[kg m2/rad] 
RB.Nrd= -29.7991;%[kg m2/rad] 

%Rigid body Added Mass inertia matrix

%RB.MA11=diag([-RB.Xud,-RB.Yvd,-RB.Zwd]);
%RB.MA12=[0 0 0 ;0 0 0;0 0 0];
%RB.MA21=[0 0 0 ;0 0 0;0 0 0];
%RB.MA22=diag([0,0,-RB.Nrd]);
RB.MA=[-RB.Xud   0    0    0    0    0;
          0  -RB.Yvd  0    0    0    0;
          0      0  -RB.Zwd 0   0    0;
          0      0    0    0    0    0;
          0      0    0    0    0    0;
          0      0    0    0    0  -RB.Nrd];

%RB.invMA=inv(RB.MA);

RB.M=RB.MRB+RB.MA;
RB.invM=inv(RB.M);


RB.MA= -diag([RB.Xud,RB.Yvd,RB.Zwd,RB.Kpd,RB.Mqd,RB.Nrd]);

%RB.invMA=inv(RB.MA);

RB.M=RB.MRB+RB.MA;

%% Fluid Dynamics parameters
%Drag Coeff
RB.Xuu = 0; %[kg/m]                        R7FY見直し
RB.Xu  = -83.68; %[kg/m・m/s]　　R7FY見直し
RB.Yvv = 0.0; %[kg/m]
RB.Yv  = -262.2; %[kg/m・m/s]　　R7FY見直し
RB.Zww = 0.0; %[kg/m]                   R7FY見直し
RB.Zw  =  -108.7; %[kg/m・m/s]    R7FY見直し

RB.Kpp = 0.0; %[kg m2/rad2] 
RB.Kp  = 0.0; %[kg m/rad]
RB.Mqq = 0.0; %[kg m2/rad2]

RB.Mq  = 0.0; %[kg m/rad]
RB.Nrr = -134.5; %[kg m2/rad2]  R7FY見直し
RB.Nr  = 0; %[kg m/rad ]
RB.Nuv = 0.0;


%%  Actuators

%side trhusters allocation matrix

RB.ST.TT1 =  30.0*pi()/180.0; %T1(fp)スラスタXY平面取付角[rad]
RB.ST.TT2 = -30.0*pi()/180.0; %T2(fs)スラスタXY平面取付角[rad]
RB.ST.TT3 = -30.0*pi()/180.0; %T3(rp)スラスタXY平面取付角[rad]
RB.ST.TT4 =  30.0*pi()/180.0; %T4(rs)スラスタXY平面取付角[rad]
RB.ST.TT5 = -30.0*pi()/180.0; %T5(vp)スラスタYZ平面取付角[rad]
RB.ST.TT6 =  30.0*pi()/180.0; %T5(vs)スラスタYZ平面取付角[rad]
RB.ST.D1  = 0.48; %T1(fp)スラスタモーメントアーム[m]（暫定値）
RB.ST.D2  = 0.48; %T2(fs)スラスタモーメントアーム[m]（暫定値）
RB.ST.D3  = 0.55; %T3(rp)スラスタモーメントアーム[m]（暫定値）
RB.ST.D4  = 0.55; %T4(rs)スラスタモーメントアーム[m]（暫定値）
RB.ST.D5  = 0.42; %T5(vp)スラスタモーメントアーム[m]（暫定値）
RB.ST.D6  = 0.42; %T6(vs)スラスタモーメントアーム[m]（暫定値）

CTT1 = cos(RB.ST.TT1);
CTT2 = cos(RB.ST.TT2);
CTT3 = cos(RB.ST.TT3);
CTT4 = cos(RB.ST.TT4);
CTT5 = cos(RB.ST.TT5);
CTT6 = cos(RB.ST.TT6);
STT1 = sin(RB.ST.TT1);
STT2 = sin(RB.ST.TT2);
STT3 = sin(RB.ST.TT3);
STT4 = sin(RB.ST.TT4);
STT5 = sin(RB.ST.TT5);
STT6 = sin(RB.ST.TT6);

%各スラスタ推力方向単位ベクトル
RB.ST.TA1 = [CTT1,STT1,0]; %T1(fp)スラスタ
RB.ST.TA2 = [CTT2,STT2,0]; %T2(fs)スラスタ
RB.ST.TA3 = [CTT3,STT3,0]; %T3(rp)スラスタ
RB.ST.TA4 = [CTT4,STT4,0]; %T4(rs)スラスタ
RB.ST.TA5 = [0,STT5,CTT5]; %T5(vp)スラスタ
RB.ST.TA6 = [0,STT6,CTT6]; %T6(vs)スラスタ

%各スラスタの取付位置
RB.ST.TP1 = [ 0.40, -0.24, 0.10]; %T1(fp)スラスタ（暫定値）
RB.ST.TP2 = [ 0.40,  0.24, 0.10]; %T2(fs)スラスタ（暫定値）
RB.ST.TP3 = [-0.50, -0.22, 0.10]; %T3(rp)スラスタ（暫定値）
RB.ST.TP4 = [-0.50,  0.22, 0.10]; %T4(rs)スラスタ（暫定値）
RB.ST.TP5 = [ 0.00, -0.19,-0.38]; %T5(vp)スラスタ（暫定値）
RB.ST.TP6 = [ 0.00,  0.19,-0.38]; %T6(vs)スラスタ（暫定値）

RB.ST.AM= [CTT1,CTT2,CTT3,CTT4,0,0;...
           STT1,STT2,STT3,STT4,STT5,STT6;...
           0,   0,   0,   0,   CTT5,CTT6;...
           0,   0,   0,   0,   -RB.ST.D5,RB.ST.D6;...
           0,   0,   0,   0,   0, 0,;...
           RB.ST.D1, -RB.ST.D2,RB.ST.D3,-RB.ST.D4,0,0];



RB.ST.AMR= [0.25/CTT1, 0.25/CTT2,0.25/CTT3,0.25/CTT4,0,0;...
            0.25/STT1*0.55/0.515,0.25/STT2*0.55/0.515,...
            0.25/STT3*0.48/0.515,0.25/STT4*0.48/0.515,0,0;...
            0.0, 0.0, 0,   0,   0.5/CTT5,0.5/CTT6;...
            0.0, -0, 0,   0,   0.5/STT5,0.5/STT6;...
            0,    0,   0,   0,   0,0;...
            0.25/RB.ST.D1, -0.25/RB.ST.D2,...
            0.25/RB.ST.D3,-0.25/RB.ST.D4,0,0];

RB.ST.VRa = 150.64;  %スラスタ電圧-回転数変換式　傾き
RB.ST.VRb = 160.0;   %スラスタ電圧-回転数変換式　y切片　
RB.ST.dlt = 0.382;  %スラスタ回転数時定数（暫定）

%rpm to thrust positive 　R7FY見直し
% T:thrust[N]
% u:speed[m/s]
% n:rpm
% T = p10*u + p01*n + p20*u^2 + p11*u*n +  p02*n^2 +P30*u^3 + p21*u^2*n 
%                    + p12*u*n^2 + p03*n^3

RB.ST.p10 =  -6.933;
RB.ST.p01 =  0.01423;
RB.ST.p20 =  7.611;
RB.ST.p11 = -0.01007;
RB.ST.p02 =  6.545e-6;
RB.ST.p30 = -7.25;
RB.ST.p21 =  0.0112;
RB.ST.p12 =  -9.902e-6;
RB.ST.p03 = 8.052e-9;


%thrust to rpm positive   R7Fy見直し
% R:rpm
% x:thrust[N]
% R = t1*x + t2*x^2 + t3*x^3 

RB.ST.t1 =  70.2741;
RB.ST.t2 = -2.2741;
RB.ST.t3 = 0.1440;

%thrust to rpm negative
% R:rpm
% x:thrust[N]
% R = np1*x^3 + np2*x^2 + np3*x 

%RB.ST.tn1 =  0.01567;
%RB.ST.tn2 =  1.715;
%RB.ST.tn3 = 70.75;

%thrust to rpm Linear Interpolation 
% T =  p01*n  +  p02*n^2  + p03*n^3

rpm = linspace(-1500,1500,21);
RB.ST.Tp= RB.ST.p01*rpm + RB.ST.p02*rpm.^2 + RB.ST.p03*rpm.^3; 

n = size(rpm);
RB.ST.LA = zeros(n);
RB.ST.LB = zeros(n);
nn = n(1,2);

for i = 1:nn-1
    X1 = RB.ST.Tp(i); X2=RB.ST.Tp(i+1);
    Y1 = rpm(i);Y2 = rpm(i+1);

    RB.ST.LA(i) = (Y2-Y1)/(X2-X1);
    RB.ST.LB(i) = Y2 - RB.ST.LA(i)*X2;
end

RB.ST.LA(nn)=RB.ST.LA(nn-1);
RB.ST.LB(nn)=RB.ST.LB(nn-1);


%スラスタ指令電圧制限
RB.ST.TVlim=9.5;

clear CTT1 CTT2 CTT3 CTT4 CTT5 CTT6 STT1 STT2 STT3 STT4 STT5 STT6;
clear X1 X2 Y1 Y2 thrust rpm