close all; clc;

% State-Space Model
A = [-0.0558 -0.9968  0.0802  0.0415;
    0.5980 -0.1150 -0.0318  0;
    -3.0500  0.3880 -0.4650  0;
    0       0.0805  1.0000  0];

B = [0.0073  0;
    10.525  0.0077;
    0.1530  5.143;
    0       0];

C = [0 1 0 0;
    0 0 0 1];

D = [0 0; 0 0];

% State-Space Model
sys = ss(A,B,C,D,'StateName',{'beta','yaw','roll','phi'},...
    'InputName',{'rudder','aileron'},...
    'OutputName',{'output_1','output_2'});

% Transfer Functions
TF = tf(sys);
display(TF);

TF_11 = TF(1,1); TF_12 = TF(1,2);
TF_21 = TF(2,1); TF_22 = TF(2,2);

display(TF_11); display(TF_12);
display(TF_21); display(TF_22);

% Eigenvalues and Poles
E_TF_11 = eig(A);
P_TF_11 = pole(TF_11);
display(E_TF_11); display(P_TF_11);

% Controllability and Observability
Ob = obsv(A,C);
Co = ctrb(A,B);
display(rank(Ob)); display(rank(Co));

% Decouplers
D_12 = -TF_12/TF_11;
D_21 = -TF_21/TF_22;
display(D_12); display(D_21);

% IMC Process Models
P_Opt_1 = TF_11 - TF_12*TF_21/TF_22;
P_Opt_2 = TF_22 - TF_12*TF_21/TF_11;
display(P_Opt_1); display(P_Opt_2);

% Step Response (Optional)
% step(TF);
