demodata = EmployeeDemographics
demodata
table(demodata$JobLevel,demodata$Sex)
xtabs(~JobLevel+Sex,data = demodata)
CrossTable(demodata$JobLevel,demodata$Sex)

CrossTable(demodata$JobLevel,demodata$Sex,prop.r = FALSE, prop.c = FALSE, prop.t = FALSE,prop.chisq = FALSE)

table(demodata$JobLevel,demodata$Sex,demodata$RaceEthnicity)

