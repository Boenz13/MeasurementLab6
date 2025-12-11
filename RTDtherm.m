clear;
clc;

R0_rtd   = 0.10051*10^3; %ohm
R_rtd   = readmatrix('Lab6_DataLogger.xlsx','Sheet',1,'Range','C5:C8')*10^3; %ohm
R0_therm   = 31.77*10^3; %ohm
R_therm   = readmatrix('Lab6_DataLogger.xlsx','Sheet',1,'Range','D5:D8')*10^3; %ohm
T   = readmatrix('Lab6_DataLogger.xlsx','Sheet',1,'Range','B5:B8')+273.15;%kelvins
T0=273.15;%kevins

y_RTD=R_rtd/R0_rtd-1;
x_RTD=T-T0;
y_therm=log(R_therm/R0_therm);
x_therm=(1./T-1/T0);
%x_therm1=[-0.000307,-0.000416,-0.000518,-0.000614];