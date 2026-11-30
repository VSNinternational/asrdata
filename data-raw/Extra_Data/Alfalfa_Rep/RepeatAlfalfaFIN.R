######################################
## Managing Repeated Measures in the
## Analysis of Breeding Trials
##        Salvador A. Gezan
##        VSN International
######################################

##########################################################################
# Alfalfa Dataset - E.Rios (University of Florida)
# Filho, CCF, Andrade, MHML, Nunes, JAR, Jarquin, DH and Rios, EF. 2023.
#   Genomic prediction for complex traits across multiples harvests in 
#   alfalfa (Medicago sativa L.) is enhanced by enviromics.
#   The Plant Genome, e20306
##########################################################################

# Read data
rm(list=ls())
setwd("C:/Users/sgeza/OneDrive/Desktop/Webinar_RepM/RepM")

# Loading libraries
library(asreml)
library(ggplot2)
asreml.options(maxit=15)

# Reading data
alf <- read.csv("data_alfafa_ER.csv", header=TRUE)
head(alf)
dim(alf)

# Defining factors
alf$Harvest <- as.factor(alf$Harvest)
alf$Row <- as.factor(alf$Row)
alf$Column <- as.factor(alf$Column)
alf$GEN <- as.factor(alf$GEN)
alf$Plot <- as.factor(alf$Plot)
alf$DMY <- alf$DMY/1000  #' divided for simplicity' (from kg/ha to tons/ha)

# Exploratory Data Analysis
(tdays<- aggregate(Time~Harvest, mean, data=alf))
table(alf$GEN, alf$Harvest)
(meanT <- aggregate(DMY~Harvest, mean, data=alf))
(varT <- aggregate(DMY~Harvest, var, data=alf))
meanst <- aggregate(DMY~GEN+Harvest, mean, data=alf)

Int.Plot<-ggplot(data=meanst, aes(x=Harvest, y=DMY, group=GEN))+
  geom_line(linewidth=0.1, aes(color=Harvest)) + ylab("DMY") + xlab("Harvest")
Int.Plot

# Analysis Single Harvest
str(alf)
HS <- alf[alf$Harvest == '11',]

# Single point measurement analysis
# DMY = mu + Row + Column + ID + e
modelSingle <- asreml(DMY ~ 1,
                      random = ~Row + Column + GEN,
                      residual = ~units,
                      data = HS)  
plot(modelSingle)
summary(modelSingle)$varcomp
vpredict(modelSingle, H2~V3/(V1+V2+V3+V4))

preds <- predict(modelSingle, classify='GEN')$pvals
head(preds)

# Eliminating some residuals
res <- resid(modelSingle)
which.max(res)
HS[which.max(res),]

alf$DMY[445] <- NA # H1
alf$DMY[351] <- NA # H1
alf$DMY[512] <- NA # H2
alf$DMY[799] <- NA # H2
alf$DMY[1653] <- NA # H4
alf$DMY[2172] <- NA # H5
alf$DMY[1879] <- NA # H5
alf$DMY[1876] <- NA # H5
alf$DMY[2324] <- NA # H6
alf$DMY[3068] <- NA # H7
alf$DMY[3516] <- NA # H8
alf$DMY[4116] <- NA # H10
alf$DMY[4926] <- NA # H11
alf$DMY[4562] <- NA # H11

########################
# Repeated Measures Model

alf <- alf[order(alf$Plot, alf$Harvest),] # Make sure it is in order
alf <- alf[order(alf$Harvest, alf$Plot),] # Make sure it is in order

# Fit all data - no repeated - heterogeneous errors

# DMY = mu + Row + Column + GEN + e  (single Harvest)
# DMY = mu + Harvest + Harvest:Row + Harvest:Column + GEN + GEN:Harvest + e  (single Harvest)
modind <- asreml(DMY ~ Harvest + GEN + Harvest:GEN,
                  random = ~at(Harvest):Row + at(Harvest):Column,
                  residual = ~dsum(~units|Harvest),
                  data = alf)  
plot(modind)
summary(modind)$varcomp

# Simple correlation structure - CS - heterog. errors
# Plot models correlation
alf[alf$Plot == 11,]
modCS <- asreml(DMY ~ Harvest + GEN + Harvest:GEN,
                    random = ~at(Harvest):Row + at(Harvest):Column + Plot,
                    residual = ~dsum(~units|Harvest),
                    data = alf)
modCS <- update.asreml(modCS)
summary(modCS)$varcomp
vpredict(modCS, Plot ~ V23)

# Autocorrelation of order 1 - homogeneous (no plot effect)
modARH1 <- asreml(DMY ~ Harvest + GEN + Harvest:GEN,
                    random = ~at(Harvest):Row + at(Harvest):Column, # + Plot,
                    residual = ~ar1h(Harvest):id(Plot),
                    data = alf)  
modARH1 <- update.asreml(modARH1)
summary(modARH1)$varcomp

# Autocorrelation of order 1 - homogeneous + Plot (AR1 + CS)
modARH1P <- asreml(DMY ~ Harvest + GEN + Harvest:GEN,
                  random = ~at(Harvest):Row + at(Harvest):Column + Plot,
                  residual = ~ar1h(Harvest):id(Plot),
                  data = alf)  
modARH1P <- update.asreml(modARH1P)
summary(modARH1P)$varcomp

lrt.asreml(modARH1, modARH1P, boundary=TRUE)

# Exponential (or Power) Model - heterogeneous (with plot effect)
head(alf)
# TRICK: use Time in smaller units for exp()
alf$TimeM <- round(alf$Time/30.5,2)
# Looking at time
unique(alf$Time)
round(unique(alf$Time)/30.5,1)

modEXPH <- asreml(DMY ~ Harvest + GEN + Harvest:GEN,
                 random = ~at(Harvest):Row + at(Harvest):Column + Plot,
                 residual = ~exph(TimeM):Plot,
                 data = alf)  
modEXPH <- update.asreml(modEXPH)
summary(modEXPH)$varcomp # rho = 0.701 (jump in 1 unit)

summary(modARH1P)$varcomp # rho = 0.675 (jump in 1 level)

##############
# Comparing some models (AIC, BIC: smaller better; logLik: larger better)
summary(modind)$loglik
summary(modCS)$loglik
summary(modARH1)$loglik 
summary(modARH1P)$loglik # better
summary(modEXPH)$loglik

# BIC
summary(modARH1)$bic[1] 
summary(modARH1P)$bic[1] # better
summary(modEXPH)$bic[1]

# AIC
summary(modARH1)$aic[1] 
summary(modARH1P)$aic[1] # better
summary(modEXPH)$aic[1]

#############################
# We will focus on ARH1+Plot 
#############################

# We need to clarify what the FINAL output we want from our
# analyses. GEN is fixed, so it makes sense to have:
# 1. An ANOVA table to conclude significance
# 2. An overall GEN value across Harvests
# 3. A value of GEN per Harvest, to later decide how to
#    average them (or pick portions).
# 4. Just focus on variance components (e.g., correlations, herit.)

#wald.asreml(modARH1P, denDF='numeric', ssType='incremental')  # Type I
wald.asreml(modARH1P)  # Type 1

predALL <- predict(modARH1P, classify='GEN')$pvals
head(predALL)

predH <- predict(modARH1P, classify='GEN:Harvest', pworkspace=1e08)$pvals
head(predH, 11)
tail(predH, 11)

#######################################
# We might want genotypes to be random!! BLUPs

# But, how do we model the GEN effects across time?
# corgh(), fa(), us(), ar1h().
# We assume genetic effects are correlated across time
# In all models we use ARH1+Plot for errors 

# arh1 for genotypes
modARG <- asreml(DMY ~ Harvest,
                  random = ~at(Harvest):Row + at(Harvest):Column + Plot
                       + ar1h(Harvest):GEN,
                  residual = ~ar1h(Harvest):id(Plot),
                  data = alf)  
modARG <- update.asreml(modARG)
summary(modARG)$varcomp
vpredict(modARG, CorrG ~ V24)

# But more flexible can be a corgh or fa (using fa of order 3)
modfa <- asreml(DMY ~ Harvest,
                  random = ~at(Harvest):Row + at(Harvest):Column + Plot
                       + fa(Harvest,3):GEN,
                  residual = ~ar1h(Harvest):id(Plot),
                  data = alf)  
modfa <- update.asreml(modfa)
modfa <- update.asreml(modfa)
summary(modfa)$varcomp

# Obtaining matrices Var(G) and Corr(G)
vc <- summary(modfa)$varcomp

(R  <- vc$component[23:33])
(L1 <- vc$component[34:44])
(L2 <- vc$component[45:55])
(L3 <- vc$component[56:66])
(L  <- cbind(L1,L2,L3))

VG <- L%*%t(L) + diag(R)
CG <- cov2cor(VG)
round(VG,4)
round(CG,4)  
rownames(CG) <- levels(alf$Harvest)
colnames(CG) <- levels(alf$Harvest)

library(ASRgenomics)
ASRgenomics::kinship.heatmap(K = CG, dendrogram = FALSE)

# Comparing some models (AIC, BIC: smaller better; logLik: larger better)
summary(modARG)$loglik 
summary(modfa)$loglik  # better

# BIC
summary(modARG)$bic[1] # better 
summary(modfa)$bic[1]  

# AIC
summary(modARG)$aic[1] 
summary(modfa)$aic[1]  # better

# So, we use modfa of FA3 (for now, we can try higher orders too)

# Getting predictions

predALL <- predict(modfa, classify='GEN')$pvals
head(predALL)

predH <- predict(modfa, classify='GEN:Harvest', pworkspace=1e08)$pvals
head(predH,11)
tail(predH,11)

# Predictions as wide table
head(predH)
p.wide= reshape(data = predH[,1:3], idvar= "GEN",
                v.names= c("predicted.value"),
                timevar= "Harvest",
                direction = "wide")
colnames(p.wide) <- c("GEN", paste('Harv', 1:11, sep="."))
head(p.wide)

# Some plots of predictions
Int.Plot <- ggplot(data=predH, aes(x=Harvest, y=predicted.value, group=GEN))+
  geom_line(linewidth=0.1, aes(color=Harvest))+
  ylab("DMY")+xlab("Harvest")
Int.Plot

# Calculating Heritability
vc <- summary(modfa)$varcomp
varg <- diag(VG)

hh <- matrix(NA, ncol=1, nrow=11)
for (i in 1:11) {
  H2_Harv <- varg[i]/(varg[i]+vc[23,1]+vc[i,1]+vc[i+11,1]+vc[i+69,1])
  hh[i] <- round(H2_Harv,3)
}
rownames(hh) <- rownames(CG)
hh
