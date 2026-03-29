library(ggplot2)
library(dplyr)
d = diamonds

names(d)
row.names(d)
dim(d)
summary(d)
str(d)
head(d)
tail(d)
sum(d$price<500)
sum(d$price<250)
sum(d$price>=15000)
range(d$price)
subset(d,price == max(price))
subset(d,price == min(price))
aggregate(cbind(depth)~cut,d,mean)
aggregate(cbind(depth)~clarity,d,mean)
aggregate(cbind(carat)~price,d,mean)

table(d$cut)

prop.table(table(d$cut))

d %>% 
  count(clarity)
x = d$carat
y = d$price

fit < lm(y ~ x)