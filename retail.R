dim(retail)
names(retail)
head(retail)
summary(retail)
str(retail)
colSums(is.na(retail))

retail$Store_Visits_Month[is.na(retail$Store_Visits_Month)]=
median(retail$Store_Visits_Month,na.rm=TRUE)
                 
retail$Annual_Income[is.na(retail$Annual_Income)]=
median(retail$Annual_Income,na.rm=TRUE)

summary(retail)


retail =retail%>%
  mutate(Total_Visits=Store_Visits_Month+Online_Visits_Month,
Spend_Per_Visit=ifelse(Total_Visits==0,0,Annual_Spend/Total_Visits),
Discount_Sensitivity = Discount_Percent/Avg_Basket_Value,
omnichannelflag =ifelse(Store_Visits_Month>0 & Online_Visits_Month>0,1,0),
High_Value_Customer = ifelse(Annual_Spend>median(Annual_Spend),1,0))
retail

set.seed(123)
trainIndex = createDataPartition(retail$Annual_Spend, p = 0.7, list = FALSE)
train = retail[trainIndex, ]
test = retail[-trainIndex, ]
library(caret) 
model_reg = lm(
  Annual_Spend ~ Total_Visits + Avg_Basket_Value + Discount_Percent +
    Annual_Income + omnichannelflag,
  data = train
)

summary(model_reg)

 
