############################################
## Application of Random Regression Models 
##           in Plant Breeding
##           Salvador A. Gezan
##           VSN International
############################################

rm(list=ls()) 
setwd("C:/Users/sgeza/OneDrive/Desktop/Webinar_RR/PSA")
library(asreml)      # https://asreml.kb.vsni.co.uk/asreml-r-4-download/
library(ggplot2)

#####################################
# Reading data & some preparation

psal <- read.csv("PSA.long.csv",header=TRUE,na.string="*")
# Filtering for only half of the measurements
psal <- psal[psal$Time == 2  | psal$Time == 4  | psal$Time == 6  | psal$Time == 8  | psal$Time == 10 |
             psal$Time == 12 | psal$Time == 14 | psal$Time == 16 | psal$Time == 18 | psal$Time == 20,]
psal$DAT <- psal$Time + 12
psal$Plant.ID <- as.factor(psal$Plant.ID)
psal$NSFTV.ID <- as.factor(psal$NSFTV.ID)
psal$Exp <- as.factor(psal$Exp)
psal$Rep <- as.factor(psal$Rep)
psal$Time <- as.factor(psal$Time)
psal$PSA <- psal$PSA/1000  # For stability
head(psal)
str(psal)
summary(psal)

# Performing some EDA (original variable)
boxplot(PSA~DAT, data=psal)
aggregate(PSA~DAT, mean, data=psal)
aggregate(PSA~DAT, sd, data=psal)

# Means by genotype and Time
meanst <- aggregate(PSA~NSFTV.ID+DAT,mean,data=psal)
head(meanst)

ggplot(data=meanst, aes(x=DAT, y=PSA, group=NSFTV.ID))+
  geom_line(linewidth=1, aes(color=DAT))+
  ylim(0,850)+ylab("PSA")+xlab("DAT")

# Lets look at a single Plant.ID series
pt <- psal[psal$NSFTV.ID == 'NSFTV_99',]  
#pt <- psal[psal$Plant.ID == '1761',]  #1767
ggplot(data = pt, aes(x=DAT, y=PSA)) + geom_line(aes(colour=Exp), linewidth=1)

#############
#############
# Model for each curve (by genotype)
# y = alpha*exp(beta/(x+c))
# ln(y+c) = alpha* + beta*(1/(x+c))

psal$lnY <- log(psal$PSA+0)   # no off-set included as PSA has no zeros anywhere.
psal$iDAT <- 1/(psal$DAT+10)   # so, it is not undefined at 1/(x+c)
pt <- psal[psal$NSFTV.ID == 'NSFTV_99',]  #1767
ggplot(data = pt, aes(x=iDAT, y=lnY)) + geom_line(aes(colour=Exp), linewidth=1)

# Fitting a simple regression
mym <- lm(lnY~iDAT, data=pt)
summary(mym)

# Other benefits of transformation? 
hist(psal$PSA)
hist(psal$lnY)
boxplot(PSA~DAT,data=psal)
boxplot(lnY~DAT,data=psal)
boxplot(lnY~iDAT,data=psal)

# Identifying low obs (outliers)
psal$lnY[psal$Plant.ID == 495] <- NA
psal$lnY[psal$Plant.ID == 685 & psal$Time == 6] <- NA

##########################################
# Random Regression here

# Single genotype model
# lnY = alpha + beta*iDAT + e # Basic
# Expanded to a model per genotype
# lnY = (alpha + a) + (beta + b)*iDAT + e  

# NOTE. The plants were grown in different Experiments & Reps
table(psal$Exp, psal$Rep)
# We are going to consider Exp:Rep as a correction for intercept (mean)

# RReg with independent random effects
# (Note: iDAT is a continuous covariate)
rreg1 <- asreml(fixed = lnY ~ 1 + Exp:Rep + iDAT,
                random =~NSFTV.ID + NSFTV.ID:iDAT,
                residual =~idv(units),
                data=psal)
summary(rreg1)$varcomp

# RReg with correlated random effects
# str() vectors on top of each other!
length(levels(psal$NSFTV.ID))
rreg2 <- asreml(fixed = lnY~ 1 + Exp:Rep + iDAT,
              random =~str(~NSFTV.ID + NSFTV.ID:iDAT, ~corgh(2):id(357)),
              residual =~idv(units),
              data=psal)
rreg2 <- update(rreg2)
summary(rreg2)$varcomp
# Comparing models
lrt.asreml(rreg1, rreg2, boundary=FALSE)

# Lets understand the correlated nature of the data
# Model: yijk = mu + rep_k + beta*x_j + a_i + b_i*x_j + e_ijk
# i: group, j: time, k: replicate
# cor(yijk, yij'k) = cov(yijk, yij'k)/sqrt(Var(yijk)*Var(yij;k)) 
# cov(yijk, yij'k) = cov(a_i + b_i*x_j + e_ijk, a_i + b_i*x_j' + e_ij'k)
#                  = cov(a_i, a_i) + cov(b_i*x_j, b_i*x_j') + 
#                       2*cov(a_i, b_i*x_j) + 2*cov(a_i, b_i*x_j') +  
#                       + cov(e_ijk,e_ij'k)
#                  = Var(a) + Var(b)*x_j*x_j' + 2*Cov(a,b)*(x_j + x_j') + 0 <> 0
# Var(yijk) = Var(a) + Var(b)*x_j*x_j + 2*Cov(a,b)*x_j + Var(e)
# Hence cor is not zero... and it has patterns that depend on x_j and x_j'

# Even that we have already modelled correlation (between ys)
# can we model additional autocorrelation on the errors?

psal <- psal[order(psal$Plant.ID, decreasing = FALSE),]
psal <- psal[order(psal$Time, decreasing = FALSE),]
initR <- c(0.8, 0.06)
rreg2a <- asreml(fixed = lnY~ 1 + Exp:Rep + iDAT,
                 random =~str(~NSFTV.ID + NSFTV.ID:iDAT, ~corgh(2):id(357)),
                 residual =~ar1v(Time, init=initR):Plant.ID,
                 data=psal)
rreg2a <- update(rreg2a)
summary(rreg2a)$varcomp
lrt.asreml(rreg2, rreg2a, boundary=FALSE)
plot(rreg2a)

# This can be unstable (too much correlation modelling)
# Still note some structure on the residuals

# To identify outliers
res <- resid(rreg2a)
which.min(res)
psal[which.min(res),]

########################################################
# SELECTED MODEL 
#######################################################

# RReg with correlated random effects (autocorrelated errors)
# recall : iDAT = 1/(DAT+10) 
rreg2a <- asreml(fixed = lnY~ 1 + Exp:Rep + iDAT,
                 random =~str(~NSFTV.ID + NSFTV.ID:iDAT, ~corgh(2):id(357)),
                 residual =~ar1v(Time, init=initR):Plant.ID,
                 data=psal)
summary(rreg2a)$varcomp

# Lets see the BLUEs
BLUE <- summary(rreg2a, coef=TRUE)$coef.fixed
BLUE

# Overall Intercept
1/(0+10)
intX <- predict.asreml(rreg2a, classify='(Intercept):iDAT', levels=list(iDAT=0))$pvals
intX # 9.6633

# Overall Slope
BLUE
slopeX <- BLUE[7,1]

# Lets check BLUP values
BLUP <- summary(rreg2a, coef=TRUE)$coef.random
dim(BLUP)
BLUP_a <- as.data.frame(BLUP[1:357,])
BLUP_b <- as.data.frame(BLUP[358:714,])
RRcoef <- data.frame(gen = rownames(BLUP_a), BLUP_a = BLUP_a$solution, BLUP_b = BLUP_b$solution)

# Intercept and Slope by Genotype
RRcoef$int <- intX$predicted.value + RRcoef$BLUP_a
RRcoef$slope <- slopeX + RRcoef$BLUP_b
head(RRcoef)

# Additional BLUP parameters (harvest = 100-110 / 125-130 / 155-160 DAT (short, medium, long duration)
iHDAT <- 1/(100+10) # iDAT = 1/(DAT + 10)
predH <- predict.asreml(rreg2a, classify='NSFTV.ID:iDAT', levels=list(iDAT=iHDAT))$pvals
RRcoef$Harv <- exp(predH$predicted.value)-0             # Harvesting value (extrap.)
RRcoef$DATmax_slope <- -3*RRcoef$slope/(2*RRcoef$int)-10  # DAT Maximum slope
head(RRcoef)
View(RRcoef)

summary(psal$PSA) # 3.29 -> 1126.8

# Plotting the different curves we can make selections
# or we can define a point to select 

# Lets get predictions for all (measured) days
ct <- unique(psal$iDAT)
ct <- 1/(seq(12,32,1)+10)
preds <- predict.asreml(rreg2a, classify='NSFTV.ID:iDAT', levels=list(iDAT=ct))$pvals
preds <- as.data.frame(preds)
preds$DAT <- round(1/preds$iDAT - 10,0)
preds$PSA_est <- exp(preds$predicted.value)
head(preds,20)

# Lets plot a few genotypes
dd <- preds[preds$NSFTV.ID == 'NSFTV_85' | preds$NSFTV.ID == 'NSFTV_10' 
            | preds$NSFTV.ID == 'NSFTV_99' , ]
head(dd)
ggplot(data = dd, aes(x=DAT, y=PSA_est, group=NSFTV.ID)) + 
  geom_line(linewidth=1, aes(color=NSFTV.ID))+
  ylim(0,500)+ylab("PSA")+xlab("DAT")

# Lets average (or sum) the records for the first 7 days!
preds7 <- preds[preds$DAT <= 18,] # first 7 days 12-18 days
head(preds7,10)

mweek1 <- aggregate(PSA_est~NSFTV.ID, FUN=mean, data=preds7)
head(mweek1)
#View(mweek1)
head(mweek1[order(mweek1$PSA_est, decreasing=TRUE),],10) # Top genotypes

#####################################
# Top at DAT = 32 (end of the study)

preds32 <- preds[preds$DAT == '32',] 
head(preds32,10)
head(preds32[order(preds32$PSA_est, decreasing=TRUE),],10)
# Comparing with mean first 7 days
head(mweek1[order(mweek1$PSA_est, decreasing=TRUE),],10) # Top genotypes

# What happens if we only analyze DAT = 32?
sstp <- psal[psal$DAT == 32,]  
sstp <- sstp[order(sstp$Exp),]
sstp <- sstp[order(sstp$Time),]
head(sstp)

# Heterog. errors (original response) 
r32 <- asreml(fixed= PSA ~ 1 + Exp:Rep,
                random=~NSFTV.ID,
                residual=~dsum(~units|Exp),
                data=sstp)
plot(r32)
summary(r32)$varcomp
(H2<-vpredict(r32,H2~V1/(V1+V2/3+V3/3+V4/3)))

pred.s32 <- predict.asreml(r32, classify='NSFTV.ID')$pvals
head(pred.s32[order(pred.s32$predicted.value, decreasing=TRUE),],10)

cor(preds32$PSA_est, pred.s32$predicted.value)
plot(preds32$PSA_est, pred.s32$predicted.value)

########################################################
# REGRESSION WITH SPLINES 
#######################################################

# RReg with correlated random effects (multiple errors)
psal <- psal[order(psal$Plant.ID, decreasing = FALSE),]
psal <- psal[order(psal$Time, decreasing = FALSE),]
aggregate(PSA~DAT, var, data=psal)
initR <- c(0.8, 29, 73, 191, 468, 1015, 2101, 4207, 7795, 14581, 25626)
rspl <- asreml(fixed = PSA ~ 1 + Exp:Rep + DAT,
               random =~NSFTV.ID+NSFTV.ID:spl(DAT, k = 5),
               #residual =~ar1v(Time, init=c(0.8, 800)):Plant.ID,
               residual =~ar1h(Time, init=initR):Plant.ID,
               data=psal)
rspl <- update.asreml(rspl)
summary(rspl)$varcomp
plot(rspl) # Invalid as we are mixing all time points!

preds <- predict.asreml(rspl, classify='NSFTV.ID:DAT', levels=list(DAT=seq(14,32,2)))$pvals
preds <- as.data.frame(preds)
head(preds,20)

# A few genotypes
dd <- preds[preds$NSFTV.ID == 'NSFTV_85' | preds$NSFTV.ID == 'NSFTV_10' 
            | preds$NSFTV.ID == 'NSFTV_99' , ]
head(dd)
ggplot(data = dd, aes(x=DAT, y=predicted.value, group=NSFTV.ID)) + 
  geom_line(linewidth=1, aes(color=NSFTV.ID))+
  ylim(-8,270)+ylab("PSA")+xlab("DAT")
