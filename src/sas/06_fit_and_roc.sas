libname project "data/raw";

data work.bike_data;
  set project.group_6_train;
  date_new = input(strip(Date), ddmmyy10.);
  day_part = day(date_new);
  month_part = month(date_new);
  year_part = year(date_new);
  drop date_new _dataobs_ Date;
run;

proc logistic data=work.bike_data descending;
  class Seasons (ref='1') Holiday (ref='0') Functioning_Day (ref='0');
  model Rented_Bike_Count(event='1') = Hour Temperature Humidity Wind_speed
      Visibility Dew_point_temperature Solar_Radiation Rainfall Snowfall
      Seasons Holiday Functioning_Day;
  output out=work.predicted_scores p=pred_prob;
run;

proc corr data=work.predicted_scores noprob;
  var Rented_Bike_Count pred_prob;
run;

ods select ROCAssociation ROCcurve;

proc logistic data=work.bike_data descending plots(only)=roc;
  class Seasons (ref='1') Holiday (ref='0') Functioning_Day (ref='0');
  model Rented_Bike_Count(event='1') = Hour Temperature Humidity Wind_speed
      Visibility Dew_point_temperature Solar_Radiation Rainfall Snowfall
      Seasons Holiday Functioning_Day;
run;
