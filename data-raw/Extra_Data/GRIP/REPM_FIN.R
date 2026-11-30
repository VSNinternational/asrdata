####################################################
## GRIP STRENGTHS - Repeated Measures 
##
## Source: Littell, RC et al. (2006).
##         SAS for Linear Mixed Models. 2nd Edition.
####################################################

rm(list=ls())
setwd("C:/Users/Owner/Desktop/Online_Training/MEDICAL/Datasets/GRIP")
library(asreml)
library(ggplot2)

# Reading data
GRIP <- read.table('GRIP.TXT',header=TRUE)
head(GRIP)
#View(GRIP)

# Some EDA
aggregate(GRIP~PERIOD+TRT,FUN=mean,data=GRIP)
table(GRIP$PERIOD,GRIP$SUBJECT)
table(GRIP$GENDER,GRIP$TRT)
ggplot(data=GRIP, aes(x=PERIOD, y=GRIP, group=SUBJECT)) + geom_line(aes(colour=TRT)) + geom_point()
ggplot(data=GRIP, aes(x=PERIOD, y=GRIP, group=SUBJECT)) + geom_line(aes(colour=GENDER)) + geom_point()

# Defining factors
GRIP$SUBJECT <- as.factor(GRIP$SUBJECT)
GRIP$TRT <- as.factor(GRIP$TRT)
GRIP$GENDER <- as.factor(GRIP$GENDER)
GRIP$PERIOD <- as.factor(GRIP$PERIOD)
str(GRIP)

# Analysis for a Single Period (3)
mod.P3 <- asreml(fixed=GRIP~GENDER + BASELINE + TRT + GENDER:TRT,
                 subset=PERIOD=='3', 
                 data=GRIP)  
plot(mod.P3)
wald.asreml(mod.P3,denDF='algebraic',ssType='conditional')
summary(mod.P3)$varcomp
predict(mod.P3,classify='TRT')$pvals

# Aim for R = CORGH Matrix
mod.CORGH <- asreml(fixed=GRIP~ GENDER + BASELINE + TRT + GENDER:TRT +
                                PERIOD + PERIOD:GENDER + PERIOD:TRT +
                                PERIOD:GENDER:TRT,
                    residual=~id(SUBJECT):corgh(PERIOD),
                    data=GRIP)  
mod.CORGH <- update.asreml(mod.CORGH)
plot(mod.CORGH)
summary(mod.CORGH)$varcomp
wald.asreml(mod.CORGH,denDF='algebraic',ssType='conditional')
predict(mod.CORGH,classify='TRT')$pvals
predict(mod.CORGH,classify='PERIOD:GENDER:TRT')$pvals

# Aim for R = AR1 Matrix
mod.AR1 <- asreml(fixed=GRIP~ GENDER + BASELINE + TRT + GENDER:TRT +
                        PERIOD + PERIOD:TRT + PERIOD:GENDER:TRT,
                  residual=~id(SUBJECT):ar1h(PERIOD),
                  data=GRIP)  
mod.AR1 <- update.asreml(mod.AR1)
plot(mod.AR1)
wald.asreml(mod.AR1,denDF='algebraic',ssType='conditional')
summary(mod.AR1)$varcomp

# Comparing Models - LRT is not possible as models are not nested!
summary(mod.CORGH)$loglik  # The larger the better
summary(mod.CORGH)$aic     # The smaller the better

summary(mod.AR1)$loglik
summary(mod.AR1)$aic

# Extra - Can we obtain a different R matrix by GENDER?
GRIP.G <- GRIP[order(GRIP$GENDER),]
mod.CORGH.G <- asreml(fixed=GRIP~ GENDER + BASELINE + TRT + GENDER:TRT +
                            PERIOD + PERIOD:TRT + PERIOD:GENDER:TRT,
                      residual=~dsum(~id(SUBJECT):corgh(PERIOD)|GENDER),
                      data=GRIP.G)  
mod.CORGH.G <- update.asreml(mod.CORGH.G)
summary(mod.CORGH.G)$varcomp
wald.asreml(mod.CORGH.G,denDF='algebraic',ssType='conditional')

# Comparing mod.CORGH against mod.CORGH.G
lrt.asreml(mod.CORGH,mod.CORGH.G, boundary=FALSE)

