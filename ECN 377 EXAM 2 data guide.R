library(wooldridge)
Data: hprice1 (price = house price in thousands of dollars; sqrft = size of the house in square feet). What is the sample mean house price?
data("hprice1")
mean(hprice1$price)
Data: wage1 (wage = average hourly earnings in dollars; female = 1 for women, 0 for men). What is the sample mean hourly wage among women (female = 1)?
data("wage1")
mean(wage1$wage[wage1$female == 1])
Data: hprice1 (price = house price in thousands of dollars; sqrft = size of the house in square feet). What is the sample standard deviation of sqrft? (round to the hundredths)
data("hprice1")
sd(hprice1$sqrft)
Regress log salary on log sales. By about what percent does predicted salary change when sales rise by 19%
19 * coef(lm(lsalary ~ lsales, data = ceosal1))["lsales"]
Regress colGPA on ACT and hsGPA. What is the predicted college GPA of a student with an ACT score of 32 and a high-school GPA of 3.9
b <- coef(model)
model <- lm(colGPA ~ ACT + hsGPA, data = gpa1)
predict(model, newdata = data.frame(ACT = 32, hsGPA = 3.9))
Data: wage1 (wage = average hourly earnings in dollars; educ = years of education; exper = years of experience; numdep = number of dependents). Regress log(wage) on educ, exper and numdep. How many degrees of freedom does this regression have
model <- lm(log(wage) ~ educ + exper + numdep, data = wage1)
df.residual(model)
Using the same regression of log(wage) on educ, exper and numdep, what is the predicted hourly wage, in dollars, of a worker with educ = 13, exper = 25 and numdep = 0
m <- lm(log(wage) ~ educ + exper + numdep, data = wage1)
log_wage_hat <- predict(m,newdata = data.frame(educ = 13,exper = 25,numdep = 0))
Using the same regression of log(wage) on educ, exper and numdep, by about what percent does predicted wage change when education rises by 2 years and experience rises by 9 years, holding numdep fixed
m <- lm(log(wage) ~ educ + exper + numdep, data = wage1)
b <- coef(m)
100 * (2*b["educ"] + 9*b["exper"])
The simple regression of wage on educ leaves out IQ. Run the multiple regression lm(wage ~ educ + IQ, data = wage2) and the regression of the omitted variable on the included one, lm(IQ ~ educ, data = wage2). Compute 
: the IQ coefficient from the multiple regression times the educ slope from the second regression
m1 <- lm(wage ~ educ + IQ, data = wage2)
m2 <- lm(IQ ~ educ, data = wage2)
coef(m1)["IQ"] * coef(m2)["educ"]
Data: wage2 (wage = monthly earnings in dollars; educ = years of education; exper = years of experience; IQ = IQ score). Run reg <- lm(wage ~ educ + exper + IQ, data = wage2). Compute the standard error of the regression, sigmahat =square root(SSR/(n-k-1))
reg <- lm(wage ~ educ + exper + IQ, data = wage2)
summary(reg)$sigma
Data: wage2 (wage = monthly earnings in dollars; educ = years of education; exper = years of experience; IQ = IQ score). For the same regression reg with Xj= educ, find R^2 j, the R^2that enters se(betahatj)=sigmahat/square root (SSTj(1-R^2 j))
aux <- lm(educ ~ exper + IQ, data = wage2)
summary(aux)$r.squared


