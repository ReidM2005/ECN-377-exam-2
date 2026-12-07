Using data on manufacturing firms, you regress the scrap rate (the share of products thrown away) on hours of job training per employee, plus controls. You want to know whether training reduces the scrap rate, ceteris paribus. Which alternative hypothesis fits, with Beta1 the training coefficient?
Hint: H0:Beta1=0  is the baseline. H1 says what you are looking for evidence of.
H1:B1<0

You regress a school’s average test score on its student-teacher ratio, plus controls. You want to know whether the ratio has any ceteris paribus effect on test scores, in either direction. Which alternative hypothesis fits, with B1 the ratio’s coefficient?
Hint: an effect in either direction counts as evidence.
H1: Beta1≠0

Which R command gives the critical value c for testing H0:Bj=0 against H1:Bj≠0 at the 5% level?
  Hint: a two-sided test puts α/2 in each tail.
qt(0.975, df = df)

With df=40 and α=0.05, the critical value is c=1.68 against H1:Bj>0 but c=2.02 against H1:Bj≠0. Why is the two-sided C larger?
  Hint: draw the tdf density and shade the rejection region for each test.
A two-sided test splits α between the tails, 2.5% in each, so c must cut off only 2.5% on the right, which is farther out. 

For a test of H0:Bj=0 against H1:Bj≠0 at the 5% level with df=14 , find the critical value c (the positive one). (round to the hundredths)
Hint: 2.5% in each tail, so c is the 97.5th percentile of tdf: qt(0.975, df = ...). The normal cutoff 1.96 is not accepted.
qt(0.975, df = 14)

For a test of H0:Bj=0 against H1:Bj≠0 at the 1% level with df=20, find the critical value c (the positive one). (round to the hundredths)
Hint: α/2=0.005 in each tail: qt(1 - alpha/2, df = ...) with alpha = 0.01.
qt(0.995,df= 20)

An estimate is Betahatj=0.06 with 
se(Betahatj)=0.25. Find the t-statistic for testing H0:Bj=1. (round to the hundredths)
Hint: t=(Betahatj-aj)/se(Betahatj), with aj the value in H0. Watch the sign when aj is negative.
(0.06 - 1) / 0.25

With df=60 and α=0.05, the critical value is c=1.68 against H1;BJ>0 and c=2.02 againstH1:Bj≠0 . The t-statistic for H0:Bj=0 is t=-2.5. What do you conclude?
Fail to reject H0 against H1;BJ>0, but reject against H1:Bj≠0

With df=100, the two-sided critical values are c=1.98 at the 5% level and c=2.63 at the 1% level. The t-statistic for H1;BJ=0 against H1:Bj≠0 is t=2.30. Which statement is correct?
  Hint: compare twith each critical value.
Bj is statistically significant at the 5% level but not at the 1% level. 

Data: discrim (each observation is a fast-food restaurant; psoda = price of a medium soda, in dollars; prpblck = proportion of the zip code’s population that is Black;
income = median family income in the zip code, in dollars; prppov = proportion of the zip code’s population in poverty). Run reg <- lm(log(psoda) ~ prpblck + log(income) + prppov, data = discrim). Find the t-statistic for 
H0:Betaprpblck. (round to the hundredths)
Hint: prpblck is the first independent variable.
reg <- lm(log(psoda) ~ prpblck + log(income) + prppov, data = discrim)
summary(reg)

Data: discrim (each observation is a fast-food restaurant; psoda = price of a medium soda, in dollars; prpblck = proportion of the zip code’s population that is Black; income = median family income in the zip code, in dollars; prppov = proportion of the zip code’s population in poverty). For 
H0:Betaprpblck=0 against H1:Betaprpblck≠0
, find the critical value c at the 1% level. (round to the hundredths)
reg <- lm(log(psoda) ~ prpblck + log(income) + prppov,data = discrim)
df <- reg$df.residual
qt(0.995, df)

Data: hprice1 (price = house price in thousands of dollars; assess = the house’s assessed value for property tax, in thousands of dollars). Run reg <- lm(log(price) ~ log(assess), data = hprice1). If assessments are proportional to prices, a 1% higher assessed value goes with a 1% higher price, so 
Beta1=1. Find the t-statistic for H0:beta1=1. (round to the hundredths)
Hint: the t value column tests Beta1=0. Build t from the estimate and the standard error. Betahat1-1is only about 0.01, so keep at least four decimals of both.
reg <- lm(log(price) ~ log(assess), data = hprice1)
b1 <- coef(summary(reg))["log(assess)", "Estimate"]
se1 <- coef(summary(reg))["log(assess)", "Std. Error"]
(b1 - 1) / se1

Data: hprice1 (price = house price in thousands of dollars; assess = the house’s assessed value for property tax, in thousands of dollars). Use problem 20 to test 
H0:Beta1=0 against H1:Beta1≠1at the 5% level, with c=1.99. What do you conclude?
  Hint: reject if |t|>c, with the t from problem 20. (it was 0.22)
Fail to reject H0, because |t|<1.99: the data are consistent with assessments proportional to prices.