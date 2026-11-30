#####################################################
## MULTICENTER TRIAL - Multilevel Modelling
##
## Source: Littell, RC et al. (2006).
##         SAS for Linear Mixed Models. 2nd Edition.
#####################################################

rm(list=ls()) 
setwd("C:/Users/Owner/Desktop/Online_Training/MEDICAL/Datasets/MULTICENTER")
library(asreml)

# Reading Data
MULTIC<-read.table("MULTICENTER.TXT", header=TRUE)
head(MULTIC)

# Some EDA
hist(MULTIC$RESP)
table(MULTIC$LOCATION, MULTIC$BLOCK)
table(MULTIC$LOCATION, MULTIC$TRT)
boxplot(RESP~TRT, data=MULTIC)

# Defining Factors
MULTIC$LOCATION <- as.factor(MULTIC$LOCATION)
MULTIC$BLOCK <- as.factor(MULTIC$BLOCK)
MULTIC$TRT <- as.factor(MULTIC$TRT)
str(MULTIC)

# Multi-level model - Design factors random
ml.r <- asreml(fixed=RESP~TRT,
               random=~LOCATION+LOCATION:BLOCK+TRT:LOCATION,
               data=MULTIC)
plot(ml.r)
summary(ml.r)$varcomp
wald.asreml(ml.r,denDF='algebraic',ssType='conditional')
pred.r <-predict(ml.r,classify='TRT')
pred.r$pvals

# Null-model for TRT:LOCATION - for the LRT test
ml.r0 <- asreml(fixed=RESP~TRT,
                random=~LOCATION+LOCATION:BLOCK,
                data=MULTIC)
# H0: s2TL=0, H1: s2TL >0 (1-sided hypothesis)
lrt.asreml(ml.r0, ml.r, boundary=TRUE)

# Exploring model lm.r
wald.asreml(ml.r,denDF='algebraic',ssType='conditional')
pred.r <-predict(ml.r,classify='TRT')
pred.r$pvals

# Obtain all comparisons - LSD
library(asremlPlus)
pred.r <- predict(ml.r,classify='TRT', sed=TRUE)
pred.r$sed
den.df<-24
allDifferences(pred.r$pvals, classify='TRT', sed=pred.r$sed, tdf=den.df)

# Calculating Prop Variability
var.comp <- data.frame(summary(ml.r)$varcomp)
var.comp$prop.var <- 100*var.comp$component/sum(var.comp$component)
var.comp

