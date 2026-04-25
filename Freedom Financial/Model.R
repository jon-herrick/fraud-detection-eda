# Splitting data into 80/20 train/test
train_Fraud_LM <- createDataPartition(df$Confirmed_Fraud, p=.8, list =F)

# Training and testing sets
train_LM= df[train_Fraud_LM, ]
test_LM<- df[-train_Fraud_LM, ]

glm<-glm(data = train_LM, Confirmed_Fraud~. )

which(sapply(df, function(x) (is.character(x) | is.factor(x)) & length(unique(x))<2))
summary(df)

library(ggplot2)

fit<- (Confirmed_Fraud ~ `Inquires Last 6 Months`, data=df)


library(lattice)
xyplot(Confirmed_Fraud  ~ `Inquires Last 6 Months`, data=df, 
       panel = function(x, y, ...) {
         panel.xyplot(x, y, ...)
         panel.lmline(x, y, col = "red")
       })

xyplot(`Inquires Last 6 Months`~Confirmed_Fraud , data=df, 
       panel = function(x, y, ...) {
         panel.xyplot(x, y, ...)
         panel.lmline(x, y, col = "red")
       })

