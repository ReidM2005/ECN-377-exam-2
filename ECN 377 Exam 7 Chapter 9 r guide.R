Chapter 9
Seeing how the slope of a log level regression increase by time
slope*months
A regression gives log(salaryhat)=x+ylog(sales) salary in thousands of dollars
x+log(1000)
seeing change in predicted salary whern roe rises by x points
reg <- lm(log(salary) ~ roe, data = ceosal1)
100 * coef(reg)["roe"] * x
Seeing salary change in thousands when sales rise by x%
reg <- lm(salary ~ log(sales), data = ceosal1)
coef(reg)["log(sales)"] * x / 100
under SLR1-SLR4 find VAR(B1) (Var(b1)=σ^2 /SSTx)
Under SLR1-SLR5 find sd(B1) (SSTx=(n-1)S2x, then sd(B1)=σ/√SSTx)
Under SLR1-SLR5 with 5 x values find SD(B1) (SSTx=∑i(xi-xhat)^2 (in R: sum((x - mean(x))^2)), then sd(b1)=σ/√SSTx)
Simple regression find the estimate of the error variance (SSR/(n-2))
simple regression find standard error se(b1) (σ=√SSR/(n-2) , then se(B1)=σ/√SSTx)
What is the standard error of a regression
reg <- lm(wage ~ educ, data = wage1)
summary(reg)$sigma
Finding SSTx on educ
(nrow(wage1) - 1) * var(wage1$educ)