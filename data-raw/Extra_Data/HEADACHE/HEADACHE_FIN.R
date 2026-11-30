#########################################################
## CLINICAL TRIAL - Linear Model in ASReml-R
##
## Source: Landau, S and Everitt, B. (2004). A Handbook  
##         of Statistical Analyses using SPSS. 
#########################################################

rm(list=ls()) 
setwd("C:/Users/Owner/Desktop/Online_Training/MEDICAL/Datasets/HEADACHE")
library(asreml)

# Reading Data
HEAD <- read.table("HEADACHE.TXT", header=TRUE)
head(HEAD)

# Some Exploratory Data Analysis (EDA)
hist(HEAD$SCORE)
table(HEAD$TYPE, HEAD$TRT)
boxplot(SCORE~TYPE+TRT, data=HEAD)

# Defining Factors
str(HEAD)
HEAD$TYPE <- as.factor(HEAD$TYPE)
HEAD$TRT <- as.factor(HEAD$TRT)
str(HEAD)

# Fixed-effects model
# y = mu + A + B + A:B + e
mhead <- asreml(fixed=SCORE~TYPE+TRT+TYPE:TRT,
                data=HEAD)
plot(mhead)
summary(mhead)$varcomp
wald.asreml(mhead, denDF='default')$Wald  # Type I SS
wald.asreml(mhead, denDF='default', ssType='incremental')$Wald  # Type III SS

# Detecting and eliminating outliers
res <- resid(mhead)
HEAD <- data.frame(HEAD,res)
View(HEAD)
HEAD$SCORE[HEAD$ID==5]<-NA
HEAD$SCORE[HEAD$ID==18]<-NA

# Fitting Model without 'Potential' Outliers
mhead0 <- asreml(fixed=SCORE~TYPE+TRT+TYPE:TRT,
                data=HEAD)
plot(mhead0)
summary(mhead0)$varcomp
wald.asreml(mhead0, denDF='default', ssType='incremental')$Wald
predict.asreml(mhead0, classify='TYPE')$pvals
predict.asreml(mhead0, classify='TRT')$pvals
predict.asreml(mhead0, classify='TYPE:TRT')$pvals

# Obtaining all comparisons - LSD
library(asremlPlus)
preds <- predict.asreml(mhead0, classify='TYPE:TRT', sed=TRUE)
den.df <- 38
allDifferences(preds$pvals, classify="TYPE:TRT", sed=preds$sed, tdf=den.df)
