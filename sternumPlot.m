clear all; close all; clc %#ok<CLALL>

test_num = 7;
root_dir = fileparts(mfilename("fullpath"));
addpath(root_dir)
data_dir = fullfile(root_dir, string(test_num));

XS = readmatrix(fullfile(data_dir, "S.csv"));

imuS.t = XS(:,1);
imuS.a = XS(:,2:4);
imuS.w = deg2rad(XS(:,5:7));
imuS.m = XS(:,8:10);

imuS.w = zeroGyro(imuS);

% Remove initial gravity vector in S sensor frame
imuS.a = removeInitialGravity(imuS);

% Plot sternum acceleration only
plot3comp(imuS.t, imuS.a, "sternum acceleration, S frame", "acc (m/s^2)")