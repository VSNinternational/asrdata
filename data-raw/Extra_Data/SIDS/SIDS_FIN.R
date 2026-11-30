###########################################################
## SID Syndrome (SIDS) TRIAL - Matched Case-Control Study
##
## Source: Brown and Prescott (2006, p.339). Applied Mixed 
##         Models in Medicine. Second Edition.
###########################################################

rm(list=ls()) 
setwd("C:/Users/Owner/Desktop/Online_Training/MEDICAL/Datasets/SIDS")
library(asreml)

# Reading Data
SIDS <- read.table("SIDS.TXT", header=TRUE)
head(SIDS)
View(SIDS)

# Some EDA
table(SIDS$GROUP, SIDS$SET)
hist(SIDS$DEPCAT)
table(SIDS$GROUP)
table(SIDS$GROUP,SIDS$SEAS)
boxplot(DEPCAT~GROUP, data=SIDS)

# Defining Factors
SIDS$SET <- as.factor(SIDS$SET)
SIDS$GROUP <- as.factor(SIDS$GROUP)
SIDS$SEX <- as.factor(SIDS$SEX)
SIDS$SEASON <- as.factor(SIDS$SEASON)
str(SIDS)

# Initial Model - no covariates
m.asr0 <- asreml(fixed=DEPCAT~GROUP,
                random=~SET,
                residual=~units,
                data=SIDS)
plot(m.asr0)
summary(m.asr0)$varcomp
wald.asreml(m.asr0, denDF='default', ssType='incremental')$Wald
predict.asreml(m.asr0, classify='GROUP')$pvals

# Complex Model - with covariates
summary(SIDS)
m.asr <- asreml(fixed=DEPCAT~GROUP+SEX+AGE+SEASON,
                random=~SET,
                residual=~units,
                na.action=na.method(x='include'),
                data=SIDS)
plot(m.asr)
summary(m.asr)$varcomp
wald.asreml(m.asr, denDF='default', ssType='incremental')$Wald
summary(m.asr, coef=TRUE)$coef.fixed
predict.asreml(m.asr, classify='GROUP')$pvals