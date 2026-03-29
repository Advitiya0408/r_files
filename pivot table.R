data_d = EmployeeDemographics
data_d
rpivotTable(data_d)
rpivotTable(data_d,rows = "JobLevel", cols = "Sex")
rpivotTable(data_d,rows = "JobLevel", cols = c("Sex", "RaceEthnicity"),rendererName = "Treemap")

data("flights")
flights
summary(flights)
dim(flights)
flights = as.data.table(flights)
flights
flights[,(distance=sum(distance)),by =c ("month", "origin")]
flights[,.(distance=sum(distance)),by =c ("month", "origin")]

cubed = data.table::cube(flights,.(distance=sum(distance)),by =c ("month", "origin"))
cubed
data.table::dcast(cubed,month~origin,value.var = "distance")
cubed2 = data.table::cube(flights,.(distance=sum(distance)),by =c ("month", "origin","carrier"))
cubed2
dcast(cubed2,month+carrier~orgin,value.var = "distance")

ans=flights
ans
ans=flights[origin=="JFK"&month==2]
ans

ans=flights[,list(arr_delay)]
head(ans)

ans=flights[,.(arr_delay)]
head(ans)

ans=flights[,.(arr_delay,dep_delay)]
head(ans)

ans =flights[origin=="JFK"&month==2]
ans

ans =flights[origin=="LGA"&month==2]
ans

ans =flights[, .N, by=origin]
ans

ans =flights[dest=="MIA"&month==2]
ans

ans =flights[, .N, by=dest]
ans

ans = flights[carrier=="AA",.N,by=origin]
ans

ans = flights[origin=="JFK",.N,by=dest]
ans

ans = flights[dest=="MIA",.N,by=carrier]
ans

ans = flights[dest=="MIA", .N,by=origin]
ans


demdat=Quality
demdat


dat = tibble(emp_id=sample(x=100:200,25,FALSE),
             dept=c(rep(x="Marketing & Sales",times=5),
            rep(x="IT",times=5),rep(x="Finance",times=10),rep(x="HR",times=5)))

dat

data("flights")
flights
dim(flights)
summary(flights)
names(flights)
head(flights)
tail(flights)
str(flights)

?flights
airlines
planes
airports

flights=as.data.table(flights)
flights
flights[ ,sum(distance),by=c("month",'origin')]
data("mtcars")
mtcars
m=cor(mtcars)
head(round(m,2))
corrplot(m,method = "circle")
corrplot(m,method = "pie")
corrplot(m,method = "color")
corrplot(m,method = "number")
corrplot(m,method = "square")
corrplot(m,type="upper",method = "square")
?colorRampPalette
col=colorRampPalette(c("red1","orange","yellow"))(20)
corrplot(m,type="upper",method = "square",order = "hclust", col = col)