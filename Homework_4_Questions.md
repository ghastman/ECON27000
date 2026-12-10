# Homework 4

1. Periodically, Merrill Lynch customers are asked to evaluate Merrill Lynch financial consultants and services. Higher ratings on the client satisfaction survey indicate better service, with 7 the maximum service rating. Independent samples of service ratings for two financial consultants are summarized here. Consultant A has 10 years of experience, whereas consultant B has 1 year of experience. Use α = .05 and test to see whether the consultant with more experience has the higher population mean service rating.

Consultant A
n1 = 16
xbar1 = 6.82
s1 = 0.64

Consultant B
n2 = 10
xbar2 = 6.25
s2 = 0.75

α = 0.05

a. State the null and alternative hypotheses.
Null Hypothesis: Pop mean of Consultant A (experienced) is the same or less than the pop mean of Consultant B (inexperienced)
mu(A) <= mu(B)

Alternative Hypothesis:
Pop mean of Consultant A (experienced) is greater than the pop mean of Consultant B (inexperienced)
mu(A) > mu(B)

b. Compute the value of the test statistic.

Z = (xbar1 - xbar2)
    /
    sqrt(
        s1^2 / n1
            +
        s2^2 / n2
    )

Z = (6.82 - 6.25) / (sqrt ( 0.64^2 /16 + 0.75^2/10     ))
Z = 0.57 / (sqrt(0.0256 + 0.05625 ))
Z = 0.57 / 0.2861
Z = 1.99

c. What is the p-value (degrees of freedom= 16)?
Area in upper tail 0.05 = 1.746, 0.025 = 2.120

The p-value is between 0.025 and 0.05.

d. What is your conclusion.
p-value(between 0.025 and 0.05) is <= to the significance level (0.05), so we reject the null hypothesis.


2. Suppose that you are responsible for making arrangements for a business convention and that you have been charged with choosing a city for the convention that has the least expensive hotel rooms. You have narrowed your choices to Atlanta and Houston. A sample of 35 hotels in Atlanta gives the average price of $91.71 and a sample of 40 gives the mean price for rooms of $101.13 in Houston. Because considerable historical data on the prices of rooms in both cities are available, the population standard deviations for the prices can be assumed to be $20 in Atlanta and $25 in Houston. Based on the sample data, can you conclude that the mean price of a hotel room in Atlanta is lower than one in Houston?

a. Develop the null and alternative hypotheses for these two populations. Use the P-value approach to test hypotheses (Find the p- value and the test statistic).

Null Hypothesis: Price mean of Hotel Atlanta is >= the Price mean of Hotel Houson
mu(A) >- mu(H)

Alternative Hypothesis:Price mean of Hotel Atlanta is < the Price mean of Hotel Houson 
mu(A) < mu(B)

StdErr = sqrt( stddev(A)^2 / sample(A) + stddev(H)^2 / sample (H))
stderr = sqrt( 20^2/35 + 25^2/40)
stderr = sqrt( 11.429 + 15.625 )
stferr = 5.201

Z = (91.71 - 101.13) / 5.201
Z = -1.811
From Z table p = 0.0351

At α= 0.05, what is your conclusion? Explain.
The p-value is less than the alpha, so we reject the null hypothesis and take the alternative. Atlanta hotels are cheaper than Houson ones, on average.



3. A study is used to investigate the relationship between the number of cars in service and the annual revenue for six smaller car rental companies (Auto Rental News website). 
With x = cars in service (1000s) and y = annual revenue ($ millions), the estimated regression equation is ŷ = −17.005 + 12.966x. 
Also, SSE is 1043 and SST is 10,568. 

a.  What is the coefficient of determination ?
A. 0.901
B. 0.512
C. 0.0987
D. 0.9013*

R^2 = 1 - (SSE/SST)
R^2 = 1 - (1043/10568)
R^2 = 1 - 0.09869
R^2 = 0.90131

b. Based on the regression results, which statement best evaluates the model’s fit and remaining variability?
    A. The model provides a poor fit because SSE is greater than 1000.
    B. The model provides a strong fit, but about 9.87% of the variation in revenue remains unexplained.*
    C. The model is perfect because is close to 1.
    D. The model is unreliable because the intercept is negative.

c. What is the value of the sample correlation coefficient? 

A. 0.9013
B. −0.949
C. 0.949*
D. 0.300

R^2 = 0.90131
R = 0.949371280857751


4. Do students with higher college grade point averages (GPAs) earn more than those graduates with lower GPAs? The following regression results obtained from hypothetical college GPA and salary data (10 years after graduation).
    a. What does the scatter diagram indicate about the relationship between the two variables?
There is a positive linear relationship. It looks like a line with a positive slope.

    b. Write the estimated regression equation used to predict annual salary 10 years after graduation based on college GPA.
Salary prediction = intercept + slopeGPA(GPAx)
Salary prediction = -110,210.4 + 72,990.514(GPAx)

    c. What does the slope mean in the regression equation in part b?
The slope is related to GPA, each point of GPA is worth about $72,991 in salary.

    d. From the regression analysis results given above, how much is the R^2 ? What does that mean?
R^2 =  0.9287581
That means 92.88% of the variation in salaries is accounted for by the model. The other 7.12% of the variation is not explained.


