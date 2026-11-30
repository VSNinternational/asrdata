#########################################################
# HOSPITAL STAY OF STROKE PATIENTS - Meta-Analysis
#
# Source: Normand, ST. 1999. Meta-analysis: Formulating, 
#         evaluating, combining, and reporting. 
#         Statistics in Medicine 18: 321-359.
#########################################################

rm(list=ls())
library(asreml)
setwd("C:/Users/Owner/Desktop/Online_Training/MEDICAL/Datasets/METAA")

# Reading data
STROKE <- read.table('STROKE.TXT',header=TRUE)
STROKE

# Some Calculations for Preparation for Meta-Analysis
STROKE$DIFF <- STROKE$MEAN.SC - STROKE$MEAN.RM                            # Difference between treatments
STROKE$Vdiff <- (STROKE$SD.SC^2/STROKE$N.SC)+(STROKE$SD.RM^2/STROKE$N.RM) # Variance of the difference
STROKE$WT <- 1/(STROKE$Vdiff)                                             # Weight = 1/var_diff   
STROKE

# Defining factors
STROKE$STUDY <- as.factor(STROKE$STUDY)
str(STROKE)

# Fixed-effect model
meta_f <- asreml(fixed=DIFF~1,
               weights=WT,
               family=asr_gaussian(dispersion=1),
               data=STROKE)
(meta_effect <- summary(meta_f,coef=TRUE)$coef.fixed)   
meta_effect <- as.data.frame(meta_effect)
meta_effect[,4] <- meta_effect[1]-1.96*meta_effect[2]
meta_effect[,5] <- meta_effect[1]+1.96*meta_effect[2]
meta_effect
wald.asreml(meta_f, denDF='numeric')$Wald

# Random-effects model
meta_r <- asreml(fixed=DIFF~1,
               random=~STUDY,
               weights=WT,
               family=asr_gaussian(dispersion=1),
               data=STROKE)
summary(meta_r)$varcomp 
(meta_effect <- summary(meta_r,coef=TRUE)$coef.fixed)   
meta_effect <- as.data.frame(meta_effect)
meta_effect[,4]<-meta_effect[1]-1.96*meta_effect[2]
meta_effect[,5]<-meta_effect[1]+1.96*meta_effect[2]
meta_effect
summary(meta_r,coef=TRUE)$coef.random   
wald.asreml(meta_r, denDF='numeric')$Wald

