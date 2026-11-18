library(wooldridge)
Under MLR1–MLR6, has a distribution, but has a distribution. Why?Hint: uses ; uses . Which of the two changes from sample to sample?under MLR1-MLR6
  the standard error replaces the unknown o wi the estimate o which varies from sample to sample
a multiple regression with K=6 independent variables is estimated on n=122 observations, how many degrees of freedom does the statistic for B have
  Hint:df=n-K-1 (122-6-1)
an estimate is Bj=2.63 with se(Bj)=0.81 find the t statistic for H0:Bj=0
  Hint:Bj/se(Bj) (2.63/0.81)
You test H0:Bj=0 against H1:Bj>0 at the 5% level with df 25, so c=1.71 the t statistic is t=1.52 what do you conclude
  Hint against H1:Bj>0, reject H0 only if t>c (fail to reject H0 because t<c)
Data: bwght (bwght = birth weight in ounces; cigs = cigarettes the mother smoked per day while pregnant; faminc = family income in thousands of dollars). Run reg <- lm(bwght ~ cigs + faminc, data = bwght). You want to test against at the 1% level. Find the -statistic for cigs. (round to the hundredths) 
  Hint: cigs is row 2 of summary(reg)$coefficients, and the “t value” is column 3.
reg <- lm(bwght ~ cigs + faminc, data = bwght)
summary(reg)$coefficients #(-5.06)
A regression of the number of hours a student studies per week on the students financial-aid share, measured in percent (so 40 means 40%), has slope 0.126. If the aid share were measured as a decimal instead (so 0.40 means 40%), what would the slope be? (round to the hundredths)
  Hint: measuring x as a decimal divides every x by 100. A one-unit change in the decimal is a 100-point change in the percent. (0.126*100=12.6)
Data: hprice1 (price = house price in thousands of dollars; sqrft = size of the house in square feet; bdrms = number of bedrooms). Run reg <- lm(log(price) ~ log(sqrft) + bdrms, data = hprice1). What is the predicted price of a 2,000-square-foot house with 3 bedrooms (in thousands of dollars)? (round to the hundredths)
  Hint: plug in log(2000), not 2000, and use exp() at the end.
reg <- lm(log(price) ~ log(sqrft) + bdrms, data = hprice1)
summary(reg)$coefficient
exp(predict(reg,newdata=data.frame(sqrft=2000,bdrms=3)))
exp(-0.62340034+0.80825430*log(2000)+0.03811077*3)
