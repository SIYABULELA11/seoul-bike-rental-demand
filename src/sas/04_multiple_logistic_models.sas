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
  class Seasons Holiday Functioning_Day / param=ref;
  model Rented_Bike_Count = Hour Temperature Humidity Wind_speed Visibility
      Dew_point_temperature Solar_Radiation Rainfall Snowfall Seasons Holiday
      Functioning_Day day_part month_part year_part / expb risklimits;
run;

proc logistic data=work.bike_data descending;
  class Seasons Holiday Functioning_Day / param=ref;
  model Rented_Bike_Count = Hour Temperature Humidity Wind_speed Visibility
      Dew_point_temperature Solar_Radiation Rainfall Snowfall Seasons Holiday
      Functioning_Day day_part month_part year_part /
      expb selection=forward slentry=0.05 risklimits;
run;

proc logistic data=work.bike_data descending;
  class Seasons Holiday Functioning_Day / param=ref;
  model Rented_Bike_Count = Hour Temperature Humidity Wind_speed Visibility
      Dew_point_temperature Solar_Radiation Rainfall Snowfall Seasons Holiday
      Functioning_Day day_part month_part year_part /
      expb selection=backward slstay=0.05 risklimits;
run;

proc logistic data=work.bike_data descending;
  class Seasons Holiday Functioning_Day / param=ref;
  model Rented_Bike_Count = Hour Temperature Humidity Wind_speed Visibility
      Dew_point_temperature Solar_Radiation Rainfall Snowfall Seasons Holiday
      Functioning_Day day_part month_part year_part /
      expb selection=stepwise slentry=0.05 slstay=0.05 risklimits;
run;
