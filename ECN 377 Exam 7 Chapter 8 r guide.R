Chapter 8
E|X|=3 and E|X^2|=25 find SD of 5x-2 (25-(3^2)=16, √16 =4, 5x-2(2 doesnt affect sd) 5*4=20)
Finding Var
var_x <- 
var_y <- 
cov_xy <- 
(1#^2)*var_x +((2#)^2)*var_y + 2*(1#)(2#)cov_xy
 
regressing y on x by Ols
x <- c(2,5,8,9,10)
y <- c(8,1,11,1,5)
resid(lm(y ~ x))[3] #the three is waht observable you want
OLS regression on X observables
add the numbers together and make it equal 0
Reegress y on x by OLS 
if computing by i=1∑6​xi​u^i​, its 0
For SSR SSE SST
R^2=SSE/SST and SST=SSE+SSR SSR=SST-SSE S2y=SST/(n-1)

Regressing wage on tenure to get the ols of a row 
reg <- lm(wage ~ tenure, data = wage1)
reg$residuals[12] #12 is the example row
Sample mean of y when given and OLS regression ines intercept slope and sample mean
intercept+slope*mean
in regression of y on x ols slope getting multiplied and divided
multiply y if it says multiply, multiply x if it says divide
How to get ols slope
reg <- lm(wage ~ tenure, data = wage1)
reg$residuals[12]