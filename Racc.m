clear all; close all; clc %#ok<CLALL>

test_num =7;
root_dir = fileparts(mfilename("fullpath"));
addpath(root_dir)
data_dir = fullfile(root_dir, string(test_num));

XL = readmatrix(fullfile(data_dir, "L.csv"));
XR = readmatrix(fullfile(data_dir, "R.csv"));
XP = readmatrix(fullfile(data_dir, "P.csv"));
XS = readmatrix(fullfile(data_dir, "S.csv"));

imuL.t = XL(:,1); imuL.a = XL(:,2:4); imuL.w = deg2rad(XL(:,5:7)); imuL.m = XL(:,8:10);
imuR.t = XR(:,1); imuR.a = XR(:,2:4); imuR.w = deg2rad(XR(:,5:7)); imuR.m = XR(:,8:10);
imuP.t = XP(:,1); imuP.a = XP(:,2:4); imuP.w = deg2rad(XP(:,5:7)); imuP.m = XP(:,8:10);
imuS.t = XS(:,1); imuS.a = XS(:,2:4); imuS.w = deg2rad(XS(:,5:7)); imuS.m = XS(:,8:10);

% Initial sensor locations in P/back torso frame, meters:
% L/R are not rigidly attached to P/S, so these are initial locations only.
rL0_P = [-0.11  -0.08  0.16]; 
rR0_P = [-0.11   0.08  0.16]; 
imuL.w = zeroGyro(imuL);
imuR.w = zeroGyro(imuR);
imuP.w = zeroGyro(imuP);
imuS.w = zeroGyro(imuS);

N_L = initRot(imuL);
N_R = initRot(imuR);
N_S = initRot(imuS);

S_from_L = N_S' * N_L;
S_from_R = N_S' * N_R;

% vector removed in that sensor's own frame.
imuL.a = removeInitialGravity(imuL);
imuR.a = removeInitialGravity(imuR);
imuP.a = removeInitialGravity(imuP);
imuS.a = removeInitialGravity(imuS);

% Soft-body relative acceleration: rotate into S initial axes, then subtract S.
aL_S = (S_from_L * imuL.a')';
aR_S = (S_from_R * imuR.a')';
aS_Ltime = spline(imuS.t, imuS.a', imuL.t)';
aS_Rtime = spline(imuS.t, imuS.a', imuR.t)';

relAccL_S = zeroStill(imuL.t, aL_S - aS_Ltime);
relAccR_S = zeroStill(imuR.t, aR_S - aS_Rtime);

plot3comp(imuL.t, relAccL_S, "left breast relative acceleration wrt sternum, in S frame", "acc (m/s^2)")
plot3comp(imuR.t, relAccR_S, "right breast relative acceleration wrt sternum, in S frame", "acc (m/s^2)")

% imuL.t, relAccL_S and relAccR_S




