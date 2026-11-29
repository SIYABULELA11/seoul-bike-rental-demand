# Data Dictionary

The supplied `group_6_train.sas7bdat` file contains 1,752 hourly observations. The assignment brief describes the file as a 20% random sample of an 8,760-observation Seoul Bike Sharing Demand dataset.

| Variable | Description | Coding or unit |
| --- | --- | --- |
| `Date` | Observation date | `dd/mm/yyyy` string |
| `Rented_Bike_Count` | Binary usage response | `0` = low usage, `1` = high usage |
| `Hour` | Hour of the day | 0–23 |
| `Temperature` | Air temperature | Degrees Celsius |
| `Humidity` | Relative humidity | Percentage |
| `Wind_speed` | Wind speed | Unit follows the supplied dataset documentation |
| `Visibility` | Visibility | 10 m scale in the supplied brief |
| `Dew_point_temperature` | Dew-point temperature | Degrees Celsius |
| `Solar_Radiation` | Solar radiation | Unit follows the supplied dataset documentation |
| `Rainfall` | Rainfall | Millimetres |
| `Snowfall` | Snowfall | Millimetres |
| `Seasons` | Season category | `1` = spring, `2` = summer, `3` = autumn, `4` = winter |
| `Holiday` | Holiday indicator | `0` = no holiday, `1` = holiday |
| `Functioning_Day` | Operating-day indicator | `0` = no, `1` = yes |
| `_dataobs_` | SAS-generated observation identifier | Dropped before modelling |

The supplied file contains no missing values. The observed response counts are 844 observations coded `0` and 908 coded `1`.

The original count-valued dataset used to construct the binary response is not included. The attached project code describes a threshold of 504.50, but the supplied file already contains a binary response. This repository therefore documents the supplied binary-outcome analysis
