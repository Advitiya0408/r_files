db = sai
db
summary(db)
db$Age=ifelse(is.na(db$Age),ave(db$Age,FUN=function(x)mean(x,na.rm=TRUE)),db$Age)
db$Age

db$Salary=ifelse(is.na(db$Salary),ave(db$Salary,FUN=function(x)mean(x,na.rm=TRUE)),db$Salary)
db$Salary
str(db)

db$Country = factor(db$Country)
levels = c("France", "Germany","Spain")
labels=c(1,2,3)
str(db)
db$Purchased =factor(db$Purchased)
levels = c("No", "Yes")
labels=c(0,1)
str(db)
split = sample.split(db$Purchased,SplitRatio = .8)
trg_set= subset(db,split=TRUE)
tst_set= subset(db,split=FALSE)
trg_set
tst_set

trg_set[,2:3]=scale(trg_set[,2:3])
tst_set[,2:3]=scale(tst_set[,2:3])
trg_set
tst_set

data("PimaIndiansDiabetes")
"PimaIndiansDiabetes"
dim(PimaIndiansDiabetes)
names(PimaIndiansDiabetes)

control=trainControl(method = "repeatedcv",number = 10,repeats = 3)
control
model =train(diabetes~.,data=PimaIndiansDiabetes,method="lvq",preProcess = "scale", trControl=control)
model
imp = varImp(model,scale=FALSE)
imp
plot(imp)