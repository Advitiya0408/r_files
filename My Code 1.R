"God Is Great"
sum(4,4,5)
144-1
vga = c(5,5,3)
vga
vga+vga

help("mtcars")
sa=mtcars
sa
names(sa)
row.names(sa)
dim(sa)
summary(sa)
str(sa)

a= WB.1.C.Aham
a
dim(a)
tail(a)
head(a)
summary(a)
names(a)
str(a)

df = subset(a,select = -c(Consumer))

ggplot(df,aes(x=LOYALTY,y=USAGE))+geom_point()
cl=kmeans(df,centers = 5)
cl
