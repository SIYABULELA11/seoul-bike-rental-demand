# Methods

## Data preparation

The SAS workflow reads the supplied group sample, parses `Date` using the `DDMMYY10.` format, and derives day, month, and year components. `Date`, the temporary date variable, and `_dataobs_` are removed from the modelling table. `Seasons`, `Holiday`, and `Functioning_Day` are treated as categorical predictors.

## Descriptive analysis

Means, medians, standard deviations, percentiles, minima, maxima, skewness, and kurtosis are calculated for the continuous variables. Frequency tables and cross-tabulations are used for season, holiday, and functioning-day categories. Histograms, kernel densities, and boxplots are used to examine distributions and differences by the binary usage response.

## Association and regression analysis

Pearson correlations are calculated between the binary usage response and continuous predictors, corresponding to point-biserial associations in this setting. Separate simple logistic regression models examine each predictor individually. A full multiple logistic regression model then includes weather, time, seasonal, holiday, functioning-day, and derived calendar predictors. Odds ratios and confidence limits are requested for interpretation.

Forward, backward, and stepwise selection are run with 0.05 entry and stay criteria. The supplied outputs report model-specific retained variables.
## Model evaluation

The project also uses a GLM/ANOVA analysis to quantify explained variation, a Pearson correlation between observed outcomes and predicted probabilities, pseudo-R-squared measures, and ROC analysis with the area under the curve as a discrimination measure.

