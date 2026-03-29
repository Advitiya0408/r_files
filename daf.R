data(diamonds)
diamonds
ggplot(diamonds,aes(x=carat,y=price,color=clarity))+geom_smooth(se=FALSE)

ggplot(diamonds,aes(x=carat,y=price,color=clarity))+geom_point()+facet_grid(color~clarity)+ggtitle("My Plot-01")
ggplot(diamonds,aes(x=price))+geom_histogram(binwidth = 1500)
ggplot(diamonds,aes(x=color,y=price))+geom_violin()+scale_y_log10()+facet_wrap(~clarity)

range(diamonds$price)
?scale_y_log10

data("abalone")
colnames(abalone)
d=abalone
d
barplot(table(d$Rings))

table(d$Rings,d$Height)
plot(density(d$LongestShell))
hist(d$Height)

aggregate(cbind(depth)~cut,diamonds,mean)
aggregate(cbind(price)~cut,diamonds,mean)

hist(diamonds$carat)

