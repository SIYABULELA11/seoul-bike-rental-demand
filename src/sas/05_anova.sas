libname project "data/raw";

data work.bikes;
  set project.group_6_train;
run;

ods output OverallANOVA=work.anova_table;

proc glm data=work.bikes;
  class Hour Seasons Holiday Functioning_Day;
  model Rented_Bike_Count = Temperature Temperature*Temperature Humidity
      Wind_speed Rainfall Snowfall Hour Seasons Holiday Functioning_Day /
      solution;
  title "ANOVA for Bike Sharing Demand";
run;
quit;

proc print data=work.anova_table;
run;

proc sql;
  select sum(SS) as SSTO format=12.3
    from work.anova_table
    where Source = 'Corrected Total';
  select SS as SSR format=12.3
    from work.anova_table
    where Source = 'Model';
  select SS as SSE format=12.3
    from work.anova_table
    where Source = 'Error';
  select a.SS / b.SS as R_Square format=8.4
    from (select SS from work.anova_table where Source='Model') as a,
         (select SS from work.anova_table where Source='Corrected Total') as b;
quit;
