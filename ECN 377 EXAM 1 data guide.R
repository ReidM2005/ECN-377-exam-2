library(wooldridge)
wage1
Running OLS of wage on Tenure to get slope (its where it says tenure)
lm(wage ~ tenure, data = wage1)
Running OLS regression of wage on tenure, to get hourly wage of a worker with 16 years tenure
model <- lm(wage ~ tenure, data = wage1)
predict(model,newdata = data.frame(tenure = 16))
OLS regression of wage on tenure, to get the predicted hourly wage change when tenure rises from 0 to 7 years
model <- lm(wage ~ tenure, data = wage1)
coef(model)[2] * 7
What percentage of the sample variation in wage is explained by tenure?
model <- lm(wage ~ tenure, data = wage1)
summary(model)$r.squared
Using the OLS regression of wage on tenure, what is the OLS residual of the worker in the second row of wage1?
model <- lm(wage ~ tenure, data = wage1)
residuals(model)[2]
Run the OLS regression of birth weight on family income. What is the explained sum of squares,SSE
model <- lm(bwght ~ faminc, data = bwght)
anova(model)
Using the OLS regression of birth weight on family income, by how many ounces does predicted birth weight change when family income rises by 8, that is, by $8,000
8 * coef(lm(bwght ~ faminc, data = bwght))[2]