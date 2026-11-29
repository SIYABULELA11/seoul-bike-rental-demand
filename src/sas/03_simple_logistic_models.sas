libname project "data/raw";

data work.bike_data;
  set project.group_6_train;
  if Rented_Bike_Count > 0 then Bike_Rented = 1;
  else Bike_Rented = 0;
run;

proc logistic data=work.bike_data descending;
  model Bike_Rented(event='1') = Hour / risklimits;
run;

proc logistic data=work.bike_data descending;
  model Bike_Rented(event='1') = Temperature / risklimits;
run;

proc logistic data=work.bike_data descending;
  model Bike_Rented(event='1') = Humidity / risklimits;
run;

proc logistic data=work.bike_data descending;
  model Bike_Rented(event='1') = Wind_speed / risklimits;
run;

proc logistic data=work.bike_data descending;
  model Bike_Rented(event='1') = Visibility / risklimits;
run;

proc logistic data=work.bike_data descending;
  model Bike_Rented(event='1') = Dew_point_temperature / risklimits;
run;

proc logistic data=work.bike_data descending;
  model Bike_Rented(event='1') = Solar_Radiation / risklimits;
run;

proc logistic data=work.bike_data descending;
  model Bike_Rented(event='1') = Rainfall / risklimits;
run;

proc logistic data=work.bike_data descending;
  model Bike_Rented(event='1') = Snowfall / risklimits;
run;

proc logistic data=work.bike_data descending;
  class Seasons;
  model Bike_Rented(event='1') = Seasons / risklimits;
run;

proc logistic data=work.bike_data descending;
  class Holiday;
  model Bike_Rented(event='1') = Holiday / risklimits;
run;

proc logistic data=work.bike_data descending;
  class Functioning_Day;
  model Bike_Rented(event='1') = Functioning_Day / risklimits;
run;
