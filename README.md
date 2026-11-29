# Modeling Determinants of High Bicycle Rental Demand in Seoul

STA332 Group 6 statistical research project

This project studies which weather, time, seasonal, and calendar factors are associated with high bike-rental usage in Seoul. The analysis uses a supplied 20% group sample from the Seoul Bike Sharing Demand dataset and applies descriptive statistics, correlation analysis, logistic regression, variable selection, ANOVA, pseudo-R-squared measures, and ROC analysis in SAS.

The project materials are an academic research archive. They document the analysis as it was conducted and preserve the reported results; they are not presented as a production forecasting service.

## Research questions

The main research question is:

> Which factors are good predictors of a high usage day for bike rentals?

The final draft develops this into:

> What weather-related factors are most strongly associated with high bike-rental usage?

## Dataset

The supplied SAS data file contains 1,752 hourly observations covering 1 December 2017 to 30 November 2018. This is exactly 20% of the 8,760-row source dataset described in the assignment brief. The file contains 15 stored columns: 14 analysis variables and `_dataobs_`, a SAS import row identifier.

The supplied outcome is already binary:

- `Rented_Bike_Count = 0`: low usage
- `Rented_Bike_Count = 1`: high usage

The observed class counts are 844 low-usage observations and 908 high-usage observations. No missing values were found in the supplied data file.

| Variable | Meaning in the supplied project materials |
| --- | --- |
| `Date` | Date stored as a `dd/mm/yyyy` string |
| `Rented_Bike_Count` | Binary low/high usage response coded 0/1 |
| `Hour` | Hour of the day |
| `Temperature` | Temperature in degrees Celsius |
| `Humidity` | Relative humidity percentage |
| `Wind_speed` | Wind speed |
| `Visibility` | Visibility measure in the dataset's 10 m scale |
| `Dew_point_temperature` | Dew-point temperature in degrees Celsius |
| `Solar_Radiation` | Solar radiation |
| `Rainfall` | Rainfall in millimetres |
| `Snowfall` | Snowfall in millimetres |
| `Seasons` | 1 = spring, 2 = summer, 3 = autumn, 4 = winter |
| `Holiday` | 0 = no holiday, 1 = holiday |
| `Functioning_Day` | 0 = no, 1 = yes |
| `_dataobs_` | SAS-generated observation identifier; dropped before modelling |

## Analysis workflow

The project followed this general sequence:

1. Parse `Date` with the SAS `DDMMYY10.` format and derive day, month, and year components.
2. Remove `Date` and `_dataobs_` from the modelling table.
3. Summarise continuous variables using means, medians, standard deviations, percentiles, skewness, and kurtosis.
4. Examine categorical variables and cross-tabulations for seasons, holidays, and functioning days.
5. Use Pearson/point-biserial correlations to describe associations between the binary usage outcome and continuous predictors.
6. Fit individual simple logistic regression models.
7. Fit a full multiple logistic regression model with categorical predictors and odds-ratio estimates.
8. Apply forward, backward, and stepwise selection using 0.05 entry/stay criteria.
9. Use ANOVA/GLM, pseudo-R-squared measures, and ROC analysis to assess explanatory and predictive performance.

## Reported findings

- Temperature and solar radiation show positive associations with high usage in the reported bivariate analyses.
- Humidity, rainfall, and snowfall show negative associations in the reported analyses.
- Hour and season are repeatedly identified as important temporal predictors.
- The full logistic model reports a significant global likelihood-ratio test (`p < 0.0001`). Its Type 3 effects are significant for hour, humidity, visibility, solar radiation, rainfall, snowfall, and season; temperature, wind speed, dew point temperature, holiday, functioning day, day part, month part, and year part are not uniformly significant in that output.
- The ANOVA section reports `F(34, 1717) = 82.78`, `p < 0.0001`, and `R² = 0.6211`.
- The logistic-model fit section reports Nagelkerke `R² = 0.61605` and a Pearson correlation of `0.78489` between predicted probabilities and observed responses.
- The ROC section reports an area under the curve of `0.943`.

## Reproducing the analysis

The analysis was written for SAS procedures such as `PROC MEANS`, `PROC UNIVARIATE`, `PROC FREQ`, `PROC CORR`, `PROC LOGISTIC`, and `PROC GLM`. To reproduce the downstream analysis:

1. Place the supplied SAS data file at `data/raw/group_6_train.sas7bdat`.
2. Import or assign the file in SAS using a local library path.
3. Run the scripts in numerical order.
4. Save generated outputs under `results/`.
5. Compare the generated tables with the archived HTML outputs before interpreting differences.

The original SAS session paths, the exact source-data extraction step, and some intermediate working files are not part of this public repository plan. Reproduction should therefore be described as “reproduction of the supplied binary-outcome analysis,” not as a full rebuild from the original Seoul count dataset.

## References

The report materials cite, among others:

- Bean, R., Pojani, D., & Corcoran, J. (2021). *How does weather affect bikeshare use? A comparative analysis of forty cities across climate zones*. Journal of Transport Geography, 95, 103155. DOI: `10.1016/j.jtrangeo.2021.103155`
- Sathishkumar, V. E., & Cho, Y. (2020). *A rule-based model for Seoul Bike sharing demand prediction using weather data*. European Journal of Remote Sensing, 53(1), 1–18. DOI: `10.1080/22797254.2020.1725789`
- Ashqar, H. I., Elhenawy, M., & Rakha, H. A. (2019). *Modeling bike counts in a bike-sharing system considering the effect of weather conditions*. Case Studies on Transport Policy, 7(2), 261–268. DOI: `10.1016/j.cstp.2019.02.011`
- Ugba, E. R., & Gertheiss, J. (2023). *A modification of McFadden's R² for binary and ordinal response models*. Communications for Statistical Applications and Methods, 30(1), 49–63. DOI: `10.29220/csam.2023.30.1.049`

