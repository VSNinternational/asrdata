############################################################
## VISION - Multiple Observations per Subject 
##
## Source: Der and Everit (2002). A handbook of statistical
##         analysis using SAS. Chapman and Hall/CRC
############################################################

rm(list=ls())
setwd("C:/Users/Owner/Desktop/Online_Training/MEDICAL/Datasets/VISION")
library(asreml)

# Reading data
VISION<-read.table('VISION.TXT',header=TRUE)
head(VISION)
View(VISION)

# Some EDA
boxplot(RESP~STRENGTH,VISION)
table(VISION$EYE,VISION$SUBJECT)
table(VISION$STRENGTH,VISION$SUBJECT)

# Defining factors
VISION$SUBJECT <- as.factor(VISION$SUBJEC)
VISION$EYE <- as.factor(VISION$EYE)
VISION$MEAS <- as.factor(VISION$MEAS)
VISION$STRENGTH <- as.factor(VISION$STRENGTH)
str(VISION)

# Simple model - all independent 
model.S<-asreml(fixed=RESP~STRENGTH+EYE,
                 data=VISION)  
plot(model.S)
wald(model.S,denDF='algebraic',ssType='conditional')$Wald
predict(model.S,classify='STRENGTH')

# More Complex Model - incorporating correlated factors 
model.RS<-asreml(fixed=RESP~STRENGTH+EYE,
                 random=~SUBJECT,
                 data=VISION)  
plot(model.RS)
summary(model.RS)$varcomp
wald(model.RS,denDF='algebraic',ssType='conditional')$Wald
predict(model.RS,classify='STRENGTH')

# Final Complex Model - incorporating correlated factors 
model.RE<-asreml(fixed=RESP~STRENGTH+EYE,
                random=~SUBJECT+SUBJECT:EYE,
                data=VISION)  
plot(model.RE)
summary(model.RE)$varcomp
wald(model.RE,denDF='algebraic',ssType='conditional')$Wald
predict(model.RE,classify='STRENGTH')

# Some Interpretation of Variance Components
summary(model.RE)$varcomp
vpredict(model.RE,P.S~V1/(V1+V2+V3))
vpredict(model.RE,P.E~V2/(V1+V2+V3))
vpredict(model.RE,r2.E~V2/(V1+V2))