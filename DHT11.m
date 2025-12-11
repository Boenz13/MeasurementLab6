data = table2array(readtable('Section1B_2_TemperatureHumidityData.txt','Delimiter', ',', 'NumHeaderLines', 9, 'ConsecutiveDelimiters', 'join'));
temp_avg = mean(data(:,1));%celcius
humi_avg = mean(data(:,2));%percent relative humidity
roomTemp=23.1;
Error=roomTemp-temp_avg;
PercentError=abs((roomTemp-temp_avg)/temp_avg)*100;
Temp_stdev = std(data(:,1));
pHum_stdev = std(data(:,2));
%u_TRand = Temp_stdev/ sqrt(length(data(:,1)));
%u_HRand = Temp_stdev/ sqrt(length(data(:,2)));
t_crit = 2.08 + (24- 21) * (2.042 - 2.08) / (30 - 21);%interpolation
u_Trand=t_crit*Temp_stdev/sqrt(length(data(:,1)))*100;
u_Hrand=t_crit*pHum_stdev/sqrt(length(data(:,2)))*100;

syms alpha beta lambda theta T H

Ps = alpha*exp((beta-T/theta)*(T/(lambda+T)));
gamma = log(H/100*Ps/alpha);
Tdp = lambda*gamma/(beta - gamma);

ualpha = 0.01*alpha; ubeta = 0.01*beta; ulambda = 0.01*lambda; utheta = 0.01*theta;
uT = 1; uH = 1;

dTdpdT = diff(Tdp,T);
dTdpdH = diff(Tdp,H);
dTdpdAlpha = diff(Tdp,alpha);
dTdpdBeta = diff(Tdp,beta);
dTdpdLambda = diff(Tdp,lambda);
dTdpdTheta = diff(Tdp,theta);
%Computing the individual uncertainty components of dewpoint temperature
uTdp_T = uT*dTdpdT;
uTdp_H = uH*dTdpdH;
uTdp_Alpha = ualpha*dTdpdAlpha;
uTdp_Beta = ubeta*dTdpdBeta;
uTdp_Lambda = ulambda*dTdpdLambda;
uTdp_Theta = utheta*dTdpdTheta;
uTdp_Contributors = [uTdp_T, uTdp_H, uTdp_Alpha, uTdp_Beta, uTdp_Lambda, uTdp_Theta];
%Computing the RSS of the individual uncertainty components to compute the
%uncertainty in dewpoint temperature
uTdp = sqrt(uTdp_T^2 + uTdp_H^2 + uTdp_Alpha^2 + uTdp_Beta^2 + uTdp_Lambda^2 + uTdp_Theta^2);
%Finally plugging in values for the independent variables
alpha = 6.1121; beta = 18.678; lambda = 257.14; theta = 234.5;
T = temp_avg; H = humi_avg;
%Computing the dewpoint temperature
Tdp_num = double(subs(Tdp));
display("Dewpoint temperature is " + Tdp_num + " degC at " + T + " degC and " + H +"% Relative Humidity")
%Computing the values of the dewpoint temperature uncertainty components
uTdp_Contributors_num = double(subs(uTdp_Contributors));
%Determining which component has the most contribution to dewpoint temperature
%uncertainty
[uTdp_Contributors_maxVal,uTdp_Contributors_maxLoc] = max(uTdp_Contributors_num);
if uTdp_Contributors_maxLoc == 1
uTdp_Contributors_maxLoc_Name = "Temperature";
elseif uTdp_Contributors_maxLoc == 2
uTdp_Contributors_maxLoc_Name = "Humidity";
elseif uTdp_Contributors_maxLoc == 3
uTdp_Contributors_maxLoc_Name = "Alpha";
elseif uTdp_Contributors_maxLoc == 4
uTdp_Contributors_maxLoc_Name = "Beta";
elseif uTdp_Contributors_maxLoc == 5
uTdp_Contributors_maxLoc_Name = "Lambda";
else
uTdp_Contributors_maxLoc_Name = "Theta";
end
display("Maximum contributor to dewpoint temperature uncertainty is " + uTdp_Contributors_maxLoc_Name + " at " + uTdp_Contributors_maxVal)
%Computing the dewpoint temperature uncertainty
uTdp_num = double(subs(uTdp));
display("Uncertainty in dewpoint temperature is " + uTdp_num + " degC")
