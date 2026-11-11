Chapter 10
A log level regression gives log(y)hat=1.7+0.8x by what percent does y change when x falls by 2
(0.08*-2)100= -16
By about what percent does predicted birth weight change when family income rises by 20%?
reg <- lm(log(bwght) ~ log(faminc), data = bwght)
coef(reg)
100 * 0.20 * coef(reg)["log(faminc)"]
Simple regression find standard error se(B1) (SSTx=(n-1)S2x, then se(b1)= σ̂/√SSTx)
simple regression with 5 x values find the standard error se(B1) (with n=5,σ=√SSR/(n-2), then SSTx=∑i(xi-xhat)^2 and se(B1)=σ//√SSTX)
Under SLR1–SLR5 when samples are x times as large what would sd(b1) be
sd(B1)/√x
a multiple regression gives y= z+#x1+#x2
  if given x1 and x2 just plug it in, if says x1 and x2 rises/falls by # multiply x1 and x2 by said number and add (you ignore z)
what is the the predicted hourly wage of a worker with 14 years of education, 10 years of experience and 5 years of tenure?
  reg <- lm(wage ~ educ + exper + tenure, data = wage1)
b <- coef(reg)
b[1] + b[2]educ# + b[3]exper# + b[4]*tenure#
Using the same regression of wage on educ, exper and tenure, by how much does the predicted hourly wage change when tenure rises by x years, holding education and experience fixed?
  reg <- lm(wage ~ educ + exper + tenure, data = wage1)
coef(reg)["tenure"] * x
By about what percent does predicted salary change when return on equity rises by 10 points, holding sales fixed? (Give a percent. Use the unrounded coefficient.) (round to the hundredths)
reg <- lm(log(salary) ~ log(sales) + roe, data = ceosal1)
coef(reg)
100 * coef(reg)["roe"] * 10