
1. After deducting grants based on need, the average cost to attend the University of Southern California (USC) is $27,175. Assume the population standard deviation is $7,400. Suppose that a random sample of 60 USC students will be taken from this population.

    a. What is the value of the standard error of the mean?
    b. What is the probability that the sample mean will be more than $27,175?
    c. What is the probability that the sample mean will be within $1,000 of the population mean?


    Population mean mu: $27,175
    Population std dev sigma: $7,400
    Sample size n: 60

    a: std err of mean = std dev of pop/sqrt of sample size

    = $7400/(sqrt(60)) = $7400/7.746
    = $955.33589206449616501088546527966
    = $955.34
    std err of mean = $955.34

    b: sample size is greater than 30, so Central Limit Theorem applies - can be treated as a normal distribution. That means 50% of the samples are above the mean and 50% are below the mean.

    50% of the samples are above $27,175

    c1: z = +-$1000/$955.34

    = +- 1.0467522557317342932916933512925
    z = +-1.0468

    c2:  P = -1.0468 < Z < +1.0468
    Area between the zzzzz...
    P = 0.8531 - 0.1469
    P = .7062

2. n developing patient appointment schedules, a medical center wants to estimate the mean time that a staff member spends with each patient.
How large should a sample be taken to achieve a margin of error of 2 minutes at both the 95% and 99% confidence levels? Assume the population standard deviation is 8 minutes (σ = 8).

B. 62 (95%); 107 (99%)


    alpha95 = 1 - 0.95 = 0.05
    alpha99 = 1 - 0.99 = 0.01

    halve for each tail
    tail95 = 0.025
    tail99 = 0.005

    we want the part to the left, subtract from 1
    area95 = 1-0.025 = 0.975
    area99 = 1-0.005 = 0.995

    z95 = 1.96
    z99 = 2.58 (rounded up)

    n95 = ((1.96 * 8)/2)^2 = 7.84^2 = 61.47
    n99 = ((2.58 * 8)/2)^2 = 10.32^2 = 106.50

    B: 62 (95%); 107 (99%) is the answer after rounding.


3. Sales personnel for Skillings Distributors submit weekly reports listing the customer contacts made during the week. A sample of 65 weekly reports showed a sample mean of 19.5 customer contacts per week. The sample standard deviation was 
5.2 . 
At 90% interval, what is the margin of error?
Provide 90% and 95% confidence intervals for the population mean number of weekly customer contacts for the sales personnel.


    sample mean = 19.5
    sample std dev = 5.2
    sample size = 65
    t deg of freedom = 65 -1 = 64

    t90 = t(0.05) = 1.669
    t95 = t(0.025) = 1.998

    Margin of error 
    moe90 = ((1.669*5.2)/sqrt(65)) = 1.0765
    moe95 = ((1.998*5.2)/sqrt(65)) = 1.2887

    interval90 = 19.5 +- 1.0765
    18.42 through 20.58

    interval95 = 19.5 +- 1.2887
    18.21 through 20.79

    Margin of error 90 = 1.0765
    90% confidence interval = 18.42 through 20.58
    95% confidence interval = 18.21 through 20.79


4. In a study titled "The Average Weekly Spending of College Students," it was reported that the average weekly spending for college students in 2015 was $150 (National College Spending Report, 2015). A new study is being conducted to determine if the average weekly spending has increased since the 2015 report. Assume the population standard deviation is $40.
    a. State the null and alternative hypotheses.
        Null == no change =< $150
        Alternative == increase > $150
    b. What are the test statistics and the p-value for a sample of 250 college students with a sample mean weekly spending of $160?
        pop std dev = $40
        sample mean = $160
        hypo mean = $150
        sample size = 250
        hypothisis test with known sigma formula z = samplemean - hypomean/(popstddev/sqrt(samplesize))
        = 160-150/(40/sqrt(25))
        = 10/(40/15.81)
        z = 3.95
        ztable only goes to 3.09 =pleft = 0.9990
        we want the right tail 1-0.9990 = 0.0001
        p < 0.0001
    c. Using a 0.05 level of significance, what is your conclusion?
       p<0.0001 is less than signifigance, we should reject the null hypo.
       There are enough samples to conclude most students spend more that $160 a week. Those kids are richer than my tax bracket - even adjusting the $20/week I spent in the 90's for inflation, wow. I will have to check with my crotch goblin (who is at Purdue - West Lafayette) to see what they spend.


    5. A simple random sample of 60 items resulted in a sample mean of 80. The population standard deviation is 15.
    a.   What does the 95% confidence interval for the population mean?
A. (76.2, 83.8)


  sample mean (xbar) = 80
  pop std dev (sigma) = 15 
  sample size (n) = 60
  z95 = 1.96

  moe95 = z95(sigma/sqrt(n))
        = 1.96(15/sqrt60)
        = 3.7955236792832685474756800917868
        = 3.8

    confidence95 = xbar +- moe95
                 = 80 +- 3.8
                 = 76.2 <-> 83.8

    confidence95 = A. (76.2, 83.8)

If the sample size is increased to 120 (same mean), what is the 95% confidence interval?
A. (77.3, 82.7)


    n = 120
    moe95 = z95(sigma/sqrt(n))
        = 1.96(15/sqrt120)
        = 2.6838405317753139559391519357239
        = 2.7
    confidence95 = xbar +- moe95
                 = 80 +- 2.7
                 = 77.3 <-> 82.7

    confidence95 =  A. (77.3, 82.7)             

c. Which of the following best explains the effect of increasing sample size on a confidence interval?

B. The margin of error decreases because it is inversely proportional to the square root of the sample size
    





