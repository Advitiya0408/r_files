x=c("Y","N","Y","N")
table(x)
sals=c(12.5,11.6,15.9,19.8,5,10,2,0.5)
cuts=cut(sals,breaks=c(0,1,5,max(sals)))
cuts
mean(sals)
table(cuts)
levels(cuts)=c("Eva-done","Eva-Not Done","NA")
table(cuts)

sale=c("y","n","y","n")
amount=c(10,15,20,25)
table(sale,amount)

wt=c(84,65,86,57)
h=c(6.1,5.5,6.4,5.1)
g= c("M","F","M","F")
study=data.frame(wt,h,g)
study

data("Cars93")
Cars93
?Cars93

dim(Cars93)
names(Cars93)
head(Cars93)
summary(Cars93)
str(Cars93)
colSums(is.na(Cars93))
range(Cars93$Price)
price = cut(Cars93$Price,c(0,10,20,max(Cars93$Price)))
price
levels(price)=c("Cheap","OK","Expensive")
mpg=cut(Cars93$MPG.city,c(0,10,30,max(Cars93$MPG.city)))
levels(mpg)=c("low","meduim","High")
table(price)
table(price,mpg)

data("pisaitems")
pisaitems
?pisaitems
names(pisaitems)

items29=pisaitems[,substr(names(pisaitems),1,5)=="ST25Q"]
names(items29)
