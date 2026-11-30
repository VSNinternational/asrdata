########################################################
## CARDIAC OUTPUT - Cross-Over Trial Analysis
##
## Source: Brown and Prescott (2006, p.279). 
##         Applied Mixed Models in Medicine. Second Ed.
########################################################

rm(list=ls()) 
setwd("C:/Users/Owner/Desktop/Online_Training/MEDICAL/Datasets/LVET")
library(asreml)

# Reading Data
CARD <- read.table("LVET.TXT", header=TRUE)
head(CARD)

# Some EDA
table(CARD$PATIENT, CARD$TRT)
hist(CARD$LVET)
boxplot(LVET~TRT, data=CARD)
table(CARD$TRT, CARD$CARRY)
boxplot(LVET~CARRY, data=CARD)
boxplot(LVET~PERIOD, data=CARD)

# Defining Factors
CARD$PATIENT <- as.factor(CARD$PATIENT)
CARD$PERIOD <- as.factor(CARD$PERIOD)
CARD$TRT <- as.factor(CARD$TRT)
CARD$CARRY <- as.factor(CARD$CARRY)
str(CARD)

# Model Ignoring carry-over effect
mod0 <- asreml(fixed=LVET~PERIOD+TRT+PERIOD:TRT,
               random=~PATIENT,
               data=CARD)
plot(mod0)
summary(mod0)$varcomp
wald.asreml(mod0, denDF='default',ssType='incremental')$Wald
predict.asreml(mod0, classify='TRT')$pvals

# Including carry-over effect & Interaction
modC <- asreml(fixed=LVET~PERIOD+TRT+PERIOD:TRT+CARRY,
               random=~PATIENT,
               data=CARD)
plot(modC)
summary(modC)$varcomp
wald.asreml(modC, denDF='default', ssType='incremental')$Wald

# Carry-over pvalue = 0.5499 then use mod0
# Obtain predictins and all comparisons - LSD
library(asremlPlus)
(pred.r <- predict(mod0, classify='TRT', sed=TRUE))
wald.asreml(mod0, denDF='default',ssType='incremental')$Wald
den.df <- 27.1
allDifferences(pred.r$pvals, classify='TRT', sed=pred.r$sed, tdf=den.df)
