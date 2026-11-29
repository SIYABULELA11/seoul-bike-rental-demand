libname project "data/raw";

proc corr data=project.group_6_train pearson;
  var Rented_Bike_Count;
  with Temperature Humidity Wind_speed Visibility Dew_point_temperature
       Solar_Radiation Rainfall Snowfall Hour;
run;
