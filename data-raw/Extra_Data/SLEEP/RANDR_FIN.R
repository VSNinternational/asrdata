##########################################################
## SLEEP DEPRIVATION - Random-Effects Regression 
##
## Source: Bates, DM. (2010). 
##         lme4: Mixed-effects Modeling with R. Springer
#########################################################

rm(list=ls())
setwd("C:/Users/Owner/Desktop/Online_Training/MEDICAL_PROCESS/Examples/SLEEP")
library(asreml)
library(ggplot2)

# Reading data
SLEEP<-read.table('SLEEP.TXT',header=TRUE)
head(SLEEP)

# Eliminating some outliers
SLEEP$REACTION[8] <- NA
SLEEP$REACTION[57] <- NA
SLEEP$REACTION[60] <- NA

# Some EDA
aggregate(REACTION~DAY,FUN=mean,data=SLEEP)
table(SLEEP$DAY,SLEEP$SUBJECT)
ggplot(data=SLEEP) + aes(x=DAY, y=REACTION, group=SUBJECT) + 
       geom_line(aes(colour=SUBJECT)) + geom_point()
ggplot(data=SLEEP) + aes(x=DAY, y=REACTION) + 
  stat_smooth(method="lm", se=FALSE) +
  geom_point() + facet_wrap("SUBJECT") 

# Defining factors and x covariable
SLEEP$x <- as.numeric(SLEEP$DAY)
SLEEP$SUBJECT <- as.factor(SLEEP$SUBJECT)
SLEEP$DAY <- as.factor(SLEEP$DAY)
str(SLEEP)

# Fitting single regression (independent errors)
mod.REG <- asreml(fixed=REACTION~1+x,
                    data=SLEEP)
plot(mod.REG)
summary(mod.REG,coef=TRUE)$coef.fixed

# Fitting Regression by Subject (independent errors)
mod.REG.S <- asreml(fixed=REACTION~1+SUBJECT+x+SUBJECT:x,
                    data=SLEEP)
plot(mod.REG.S)
summary(mod.REG.S,coef=TRUE)$coef.fixed

# Fitting Regression by Subject (random subject and slope)
mod.REG.R <- asreml(fixed=REACTION~1+x,
                    random=~SUBJECT+SUBJECT:x,
                    data=SLEEP)
summary(mod.REG.R)$varcomp
summary(mod.REG.R,coef=TRUE)$coef.fixed
summary(mod.REG.R,coef=TRUE)$coef.random
wald.asreml(mod.REG.R,dendf='numeric',ssType='incremental')
predict(mod.REG.R,classify='x',levels=c(0:10))$pvals

# Fitting Regression by Subject (random subject and slope - correlated)
mod.REG.CR <- asreml(fixed=REACTION~1+x,
                    random=~str(~SUBJECT+SUBJECT:x,~corgh(2):id(18)),
                    data=SLEEP)
summary(mod.REG.CR)$varcomp
summary(mod.REG.CR,coef=TRUE)$coef.fixed
summary(mod.REG.CR,coef=TRUE)$coef.random
wald.asreml(mod.REG.CR,dendf='numeric',ssType='incremental')
predict(mod.REG.CR,classify='x',levels=c(0:10))$pvals

# LRT test
lrt.asreml(mod.REG.R,mod.REG.CR,boundary=FALSE)
