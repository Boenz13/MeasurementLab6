function [fitresult, gof] = createFit(x_RTD, y_RTD)

R0_rtd   = 0.10051*10^3; %ohm
R_rtd   = readmatrix('Lab6_DataLogger.xlsx','Sheet',1,'Range','C5:C8')*10^3; %ohm
T   = readmatrix('Lab6_DataLogger.xlsx','Sheet',1,'Range','B5:B8')+273.15;%kelvins
T0=273.15;%kevins

y_RTD=R_rtd/R0_rtd-1;
x_RTD=T-T0;


[xData, yData] = prepareCurveData( x_RTD, y_RTD );

% Set up fittype and options.
ft = fittype( 'a*x', 'independent', 'x', 'dependent', 'y' );
opts = fitoptions( 'Method', 'NonlinearLeastSquares' );
opts.Display = 'Off';
opts.StartPoint = 0.0357116785741896;

% Fit model to data.
[fitresult, gof] = fit( xData, yData, ft, opts );

% Plot fit with data.
figure('Name','RTD plot');
h = plot(fitresult, xData, yData);  
legendStr = sprintf('RTD plot (alpha = %.4f ± %.4f)', 0.0037, 0.0001);
legend([h(1) h(2)], 'y_RTD vs. x_RTD', legendStr,'Location','NorthEast','Interpreter','none');
xlabel('T-T0(k)','Interpreter','none');
ylabel('R/R0','Interpreter','none');
title("RTD Resistance–Temperature Calibration Curve at 95% Confidence");
grid on
