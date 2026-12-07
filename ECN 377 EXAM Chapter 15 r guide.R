What is the 
p-value of a test of H0:Betaj=0? Hint: think about which significance levels lead to rejecting H0
The smallest significance level α at which we would reject H0

The two-sided p-value for H0:Betaj=0
is p=0.02. What do you conclude?
  Hint: given p: reject H0 if α>p; fail to reject if α<p
Reject H0 at the 5% level, but not at the 1% level.

Which variables are statistically significant at the 5% level but not at the 1% level?
  Hint: compare each p with 0.05 and with 0.01.

In any regression, how does the 99% confidence interval for Betaj compare with the 95% confidence interval?
It is wider, because c=qt(0.995,df) is larger than qt(0.975,df)

The two-sided p-value for H0:Betaj=0 is p=0.03. Does 0 lie in the 95% confidence interval for Betaj? In the 99% confidence interval?
  Hint: a 95% CI goes with α=0.05, a 99% CI with α=0.01. 0 is in the CI exactly when we fail to reject H0:Betaj=0 at that level.
0 is in the 95% interval but it is in the 99% interval.

An estimate is Betahatj=-0.31with se(betahatj)=1.91, from a regression with df=18. Find the upper bound of the 95% confidence interval for Betaj. (round to the hundredths)
Hint: c=qt(0.975,df=...), then Betahatj+c*se(Betahatj). With this few df, 1.96 is not close enough.
qt(0.975, df = 18) #it comes out to be 2.10009
-0.31 + (2.1009)(1.91)

The 95% confidence interval for Betaj is [-.30,.10]. Which conclusions about two-sided tests at the 5% level are correct?
  Hint: aj in the CI fail to reject H0:Betaj=aj; not in the CI reject.
Fail to reject H0:Betaj=0; reject H0:Betaj=0.2

The 99% confidence interval for Betaj is [-0.05,0.40]. Which conclusion about H0:Betaj=0 against H1:Betaj≠0 follows from this interval?
  Hint: a (1-α)100%CI gives the two-sided test at significance level α
Fail to reject H0 at the 1% level.

Data: ceosal2 (salary = 1990 CEO compensation in thousands of dollars; sales = firm sales in millions of dollars; mktval = market value of the firm in millions of dollars; ceoten = years as CEO of the company). 
Run reg <- lm(log(salary) ~ log(sales) + log(mktval) + ceoten, data = ceosal2). Find the two-sided p-value for H0:Betalog(mktval)=0. (round to the hundredths)
Hint: summary(reg)$coefficients: which column holds the p-value
  reg <- lm(log(salary) ~ log(sales) + log(mktval) + ceoten, data = ceosal2)
summary(reg)$coefficients
coef(summary(reg))["log(mktval)", "Pr(>|t|)"]

Data: ceosal2 (salary = 1990 CEO compensation in thousands of dollars; sales = firm sales in millions of dollars; mktval = market value of the firm in millions of dollars; ceoten = years as CEO of the company).
Using problem 9, what do you conclude about H0:Betalog(mktval)=0 against a two-sided alternative?
  Hint: reject H0 if α>p (it was 0.03)
Reject at the 5% level, but not at the 1% level.

Data: ceosal2 (salary = 1990 CEO compensation in thousands of dollars; sales = firm sales in millions of dollars; mktval = market value of the firm in millions of dollars; ceoten = years as CEO of the company). Run confint(reg, level = 0.99). What does the 99% confidence interval for 
Betalog(mktval) say about H0:Betalog(mktval) = 0
Hint: is 0 in the interval? A 99% CI gives the two-sided test at the 1% level.

Data: ceosal2 (salary = 1990 CEO compensation in thousands of dollars; sales = firm sales in millions of dollars; mktval = market value of the firm in millions of dollars; ceoten = years as CEO of the company). In the same regression, Betalog(sales)
is the elasticity of salary with respect to sales. Find the 
t-statistic for H0:Betalog(sales)=0.2. (round to the hundredths)
Hint: t=(betahatj-0.2)/se(Betahatj). The t value column tests Beta=0
reg <- lm(log(salary) ~ log(sales) + log(mktval) + ceoten,data = ceosal2)
summary(reg)$coefficients
b <- coef(summary(reg))["log(sales)", "Estimate"]
se <- coef(summary(reg))["log(sales)", "Std. Error"]
t <- (b - 0.2)/se
t

Data: ceosal2 (salary = 1990 CEO compensation in thousands of dollars; sales = firm sales in millions of dollars; mktval = market value of the firm in millions of dollars; ceoten = years as CEO of the company). Find the two-sided 
p-value for the test in problem 12. (round to the hundredths)
Hint: 2 * (1 - pt(abs(t), df = reg$df.residual)), with the t from problem 12. The Pr(>|t|)column tests Beta=0
2 * (1 - pt(abs(t), df = reg$df.residual))

Data: ceosal2 (salary = 1990 CEO compensation in thousands of dollars; sales = firm sales in millions of dollars; mktval = market value of the firm in millions of dollars; ceoten = years as CEO of the company). 
Run confint(reg, level = 0.95). Find the lower bound of the 95% confidence interval for Betalog(sales). (round to the hundredths)
Hint: confint(reg, level = 0.95): one row per coefficient. Is 0.2 inside the interval? Compare with problem 13.
confint(reg, level = 0.95)
confint(reg, level = 0.95)["log(sales)", 1]
