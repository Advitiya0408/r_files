dental_hyg
dental_hyg<-dental_hyg %>%
  rename("how ofthen to you use mouth wash"=mouth_wash,
         "how ofthen to you brush"=tooth_brush,
         "how ofthen to you use floss"=floss)
dh=dental_hyg %>%
  select(-age)
dh
plot(
  likert(dh),
  legend.position = "right",
  colours = c("red1", "orange", "yellow", "lightgreen", "darkgreen")
)



Item = c("Oatmeal Raisin is The Best Type of Cookie","Chocolate Chip is The Best Type of Cookie",
         "Snickerdoodle is The Best Type of Cookie" )
s_d = c(60,20,10)
d=c(7,25,47)
n=c(0,0,0)
a=c(3,15,38)
s_a = c(30,40,5)

df = data.frame(Item,s_d,d,n,a,s_a)
df

df%>%
  rename( "Strong_Disagree" = s_d,
          "Disagree" = d,
          "Neutral" = n,
          "Agree" = a,
          "Strong_Agree" = s_a
  )
plot(likert(summary = df))


ds = data.frame(Product=c("Pears","Lux","Lifeboy","Vim","Prill"),
               Price =c (10,20,NA,40,50))
ds
ds$Price[is.na(ds$Price)]<-mean(ds$Price,na.rm = TRUE)
ds

sd =data.frame(sp1=c(100,211,234,NA,345),
               sp2=c(123,254,NA,121,456),
               sp3=c(564,545,544,585,NA))
sd

impute(sd$sp1,median)
impute(sd$sp2,mean)
impute(sd$sp3,590)

airquality
diagnose_numeric(airquality)
diagnose_outlier(airquality)
airquality %>%
  plot_outlier(Wind)

describe(airquality)
summary(airquality)
#Normality

airquality %>%
  plot_normality(Ozone,Wind)

correlate(airquality)
plot_correlate(airquality)

summary(airquality)
ozone = imputate_na(airquality,Ozone,method = "mean") 
ozone
summary(ozone)

filter(airquality, Month==5)
filter(airquality, Month==5 & Ozone<18)
filter(airquality, Month!=5 & Ozone<18)
dim(airquality)

airquality %>%
  filter(Month !=5,Ozone<18)%>%
  arrange(Ozone)
airquality%>%
  filter(Month==5 & Day<=10)%>%
  select(Wind,Temp)%>%
  arrange(Wind)


airquality%>%
  mutate(TempC=round((Temp-32)*5/9),2)%>%
  select(Wind,TempC)%>%
  arrange(Wind)
airquality%>%
  group_by(Month)%>%
  summarise(mean_temp=mean(Temp))

require(graphics)
pairs(airquality,panel = panel.smooth, main = "NYC Air Quality Data")



R.version.string
updateR()
