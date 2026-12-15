%% Vehicle parameters used in the lab 
global m
global Iz
global lf
global lr

global Cd
global Af
global Cr
global Radius
global Clambda
global Caf
global Car
global g
global rho
global theta
global v
global A
global B
global K
global N

global Ts
global Track
global pathindex
global Tp
%%% TRACK PATH %%%%

load('Track.mat');

%X0   = Track.X(1);
%Y0   = Track.Y(1);
%yaw0 = atan2(Track.Y(20)-Track.Y(1), Track.X(20)-Track.X(1));

X0   = 0;
Y0   = 0;
yaw0 = 0;


pathindex = 1;
%%% Vehicle geometry 
m = 1400;     %Kg
Iz = 1960;    %kg*m^2
lf = 1.177;    %m
lr = 1.358;    %m

%%% Aerodynamics params
Cd = 0.35; % aerodynamic drag
Af = 2.14;
Cr = 0.015;

%%% Longitudinal Params 
Radius = 0.30;       %m wheel radius
Clambda = 66100;  %N*rad^-1

%%% Lateral Params 
Caf = 84085;   %N*rad^-1
Car = 87342;   %N*rad^-1

%%% Earth gravity : 
g = 9.8;      %m/s^2

%%% air density
rho = 1.225; %  kg/m3

%%simulation parameters
step_sim = 1;
time_sim = 10;
w_input = 50; % Angular speed in the wheels
delta_input = deg2rad(15); % Yaw angle

%%%% Discrete time 
Ts = 0.01;

theta = 0.0; % Slope

udry = [1.11, 23.99, 0.52];
uwet = [0.687, 33.822, 0.347];
uice = [0.19, 94.13, 0.06];

Feed_Forward_activate = 0;
MPC_LQR_activate = 1; % negative and zero : MPC , positive LQR
Vx_ini = 0.0;
v = 1;
addpath(genpath("Functions"));
addpath(genpath("yalmip"));
run("controller_creation.m")



%% LQR
% LQR parameters
vx_ref = 10;
Q_LQR = diag([10 10]);
R_LQR = 1;

%%% Trajectory Look %%%
Tp = 1;
% Compute controller
[A, B, K, N] = LQR_design(Q_LQR, R_LQR, vx_ref);


%%% Switches %%%%
Lateral_Control = 1;
Longitudinal_Control = 1;
Simulation = 1;
Trajectory_Following = 1;