options( java.parameters = "-Xmx5g" )
library(tidyverse)
library(DataExplorer)
library(randomForest)
library("e1071")
library(readxl)
library(randomForest)
library(caret)
library(strip)
library(janitor)
library(nlme)
df_ <- read_excel('/Users/pro/Desktop/Analyst Case.xlsx', sheet = 'Dataset', col_names = TRUE)
# 
# df<-df%>%
#   mutate(`Total Credit Card Cash Adv` = as.double(Total.Credit.Card.Cash.Adv), 
#          Retirement.Balances..401k.non.pension.=as.double(Retirement.Balances..401k.non.pension.),
#          Final.Loan.Amount = as.double(Final.Loan.Amount),
#          Requested.Amount.to.Creditors = as.double(Requested.Amount.to.Creditors),
#          Checking...Savings...CD.Balances = as.double(Checking...Savings...CD.Balances),
#          ALL0400..Open.Trades. = as.numeric(ALL0400..Open.Trades.),
#          ALL0416..6.Mo.Tr.Opened. = as.numeric(ALL0416..6.Mo.Tr.Opened.),
#          ALL0438..Open.Trades.Last24m. = as.numeric(ALL0438..Open.Trades.Last24m.),
#          ALL2700....Derog. = as.numeric(ALL2700....Derog.),
#          ALL5020..Tot.Bal.All.Tr. = as.numeric(ALL5020..Tot.Bal.All.Tr.),
#          IQF9510....Mos.Since.Last.Pers.Fin.Inq. = as.numeric(IQF9510....Mos.Since.Last.Pers.Fin.Inq.),
#          Total.Inquiries = as.numeric(Total.Inquiries),
#          Installment.Balance = as.double(Installment.Balance),
#          Real.Estate.Balance = as.double(Real.Estate.Balance),
#          Revolving.Balance = as.double(Revolving.Balance),
#          CR.Num.SSN.Records = as.numeric(CR.Num.SSN.Records),
#          #Confirmed.Fraud..0.1. = as_factor(Confirmed.Fraud..0.1.),
#          Fraud.Score.V1 = as_factor(Fraud.Score.V1),
#          X..Linked.Applications.in.Past.30.Days = as.numeric(X..Linked.Applications.in.Past.30.Days),
#          X..Linked.Applications.in.Past.90.Days = as.numeric(X..Linked.Applications.in.Past.90.Days),
#          FICO = as.numeric(FICO))%>%
#            
df = df_%>% 
  mutate(Confirmed_Fraud = `Confirmed Fraud (0/1)`)%>%
  select(-`Giact BA Account Description`,
         -`Giact BA Customer Description`,
         -`Giact BA Account Added Date`,
         -`Giact BA Account Last Updated Date`,
         -`Full App Submitted Date`,
         -`Confirmed Fraud (0/1)`)
 
df$Confirmed_Fraud <- as_factor(df$Confirmed_Fraud)
  
  


#which(sapply(df, function(x) length(unique(x))<2))

#summary(df$`Bank Account Confirmed (0/1)`)
introduce(df)
plot_bar(df)

create_report(df,  
              output_file = 'Fraud EDA',
              output_dir = '/Users/pro/Desktop/Freedom Financial')

create_report(df,  
              output_file = 'Fraud EDA by Target',
              output_dir = '/Users/pro/Desktop/Freedom Financial',
              y='Confirmed_Fraud')


dummies <- dummyVars(Confirmed_Fraud ~ ., data=df)

#df_dummy<-dummify(df)

head(predict(dummies, newdata=df))
# Splitting data into 80/20 train/test
train_Fraud <- createDataPartition(df, p=.75, list =FALSE)



# Training and testing sets
train= df[train_Fraud, ]
test<- df[-train_Fraud, ]



# TrainControl Function
train_ctrl = trainControl(
  method = "cv", #Cross validation
  number = 5, #5-folds
  verboseIter = TRUE, # prints update with each iteration
  classProbs = TRUE) # gives probabilities for each sample
 

rf_model = train(Confirmed_Fraud ~., method = , data=train, trControl = train_ctrl, )
# preProcess = c("center","scale") # Standardize Data
)
# Get model predictions
predictions = predict(rf_model, newdata = test)

# Confusion matrix of model test set
confusionMatrix(predictions, test$Confirmed.Fraud..0.1.) 