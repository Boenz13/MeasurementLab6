function [fitresult, gof] = createFit(x_therm1, y_therm)
R0_therm   = 31.77*10^3; %ohm
R_therm   = readmatrix('Lab6_DataLogger.xlsx','Sheet',1,'Range','D5:D8')*10^3; %ohm
T   = readmatrix('Lab6_DataLogger.xlsx','Sheet',1,'Range','B5:B8')+273.15;%kelvins
T0=273.15;%kevins
y_therm=log(R_therm/R0_therm);
x_therm1=(1./T-1/T0);
%x_therm1=[-0.000307,-0.000416,-0.000518,-0.000614];

[xData, yData] = prepareCurveData( x_therm1, y_therm );

% Set up fittype and options.
ft = fittype( 'b*x', 'independent', 'x', 'dependent', 'y' );
opts = fitoptions( 'Method', 'NonlinearLeastSquares' );
opts.Display = 'Off';
opts.StartPoint = 0.118997681558377;

[fitresult, gof] = fit( xData, yData, ft, opts );

figure('Name','Thermistor plot');
h = plot(fitresult, x_therm1, y_therm);

coeffs = coeffvalues(fitresult);
legendStr = sprintf('Thermistor fit (beta = %.4f ± %.4f)', 3.7094e+03, 7.565e+01);
legend([h(1) h(2)], 'ln(R/R0) vs (1/T - 1/T0)', legendStr, ...
       'Location','NorthEast','Interpreter','none');

xlabel('1/T - 1/T0','Interpreter','none');
ylabel('ln(R/R0)','Interpreter','none');
title("Thermistor Resistance–Temperature Calibration Curve at 95% Confidence");
grid on
