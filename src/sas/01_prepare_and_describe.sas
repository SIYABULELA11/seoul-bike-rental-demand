libname project "data/raw";

data work.bike_data;
  set project.group_6_train;
  date_new = input(strip(Date), ddmmyy10.);
  day_part = day(date_new);
  month_part = month(date_new);
  year_part = year(date_new);
  drop date_new _dataobs_ Date;
run;

proc means data=work.bike_data n mean median std min p25 p75 max maxdec=2;
  var Temperature Humidity Wind_speed Visibility Dew_point_temperature
      Solar_Radiation Rainfall Snowfall Hour;
run;

proc means data=work.bike_data n mean median std maxdec=2;
  class Rented_Bike_Count;
  var Temperature Humidity Wind_speed Visibility Dew_point_temperature
      Solar_Radiation Rainfall Snowfall Hour;
run;

proc freq data=work.bike_data;
  tables Seasons Holiday Functioning_Day / nocum norow nocol nopercent;
  tables Seasons*Rented_Bike_Count
         Holiday*Rented_Bike_Count
         Functioning_Day*Rented_Bike_Count / chisq;
run;

proc univariate data=work.bike_data noprint;
  var Temperature Humidity Wind_speed Visibility Dew_point_temperature
      Solar_Radiation Rainfall Snowfall Hour;
  output out=work.desc_stats
    skewness=Temp_Skew Hum_Skew Wind_Skew Vis_Skew Dewpt_Skew Solar_Skew
             Rain_Skew Snow_Skew Hour_Skew
    kurtosis=Temp_Kurt Hum_Kurt Wind_Kurt Vis_Kurt Dewpt_Kurt Solar_Kurt
             Rain_Kurt Snow_Kurt Hour_Kurt;
run;

proc print data=work.desc_stats;
run;

proc sgplot data=work.bike_data;
  histogram Temperature / scale=count;
  density Temperature / type=kernel;
  title "Distribution of Temperature";
run;

proc sgplot data=work.bike_data;
  vbox Temperature / category=Rented_Bike_Count;
  title "Temperature Distribution by Rented Bike Count";
run;
