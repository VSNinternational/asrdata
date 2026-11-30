###############################
##  E.pellita
##  Pedigree & ssGBLUP analysis
###############################

rm(list=ls()) 
setwd("C:/Users/sgeza/OneDrive/Desktop/Webinars/Webinar_Euca/Demo")
library(asreml)
list.files()

# Reading Phenotypic Data
euc <- read.csv( "Data_Epellita.csv", header = TRUE)
head(euc)

euc$genID <- as.factor(euc$genID)
euc$site <- as.factor(euc$site)
euc$rep <- as.factor(euc$rep)
euc$plot <- as.factor(euc$plot)
euc$row <- as.factor(euc$row)
euc$famID <- as.factor(euc$famID)
euc$femaleID <- as.factor(euc$femaleID)
euc$maleID <- as.factor(euc$maleID)
str(euc)

# Some EDA
hist(euc$DBHa) 
boxplot(Hta ~ site, euc)

# Reading pedigree
list.files()
ped <- read.csv(file='Ped_Epellita.csv', header=TRUE)
head(ped)
Ainv.sparse <- ainverse(ped)
head(Ainv.sparse)

# Reading Hinverse (sparse format) 
load(file = 'Hinv.RData')
head(Hinv.sparse)

# Subset DATA
TUlev <- levels(euc$site)
TUlev

#############
# SITE 1

sset <- euc[euc$site == TUlev[1],]  # Site Dongmen

# It is messy data
# Not spatial coordinates
table(sset$famID,sset$rep) 
table(sset$row,sset$rep)

# SITE 1

# Fitting Simple Animal Model
modp <- asreml(fixed = Hta ~ 1 + rep,  
               random = ~ rep:plot + vm(genID, Ainv.sparse),  # rep:row
               residual = ~ units,  # ar1(row):idv(col)
               data=sset)
#modp <- update.asreml(modp)
plot(modp)
summary(modp)$varcomp
vpredict(modp,h2~V2/(V1+V2+V3))

# Is here anything spatial we can add?
# Adding Family term? (OP)

###########
# SITE 2

sset <- euc[euc$site == TUlev[2],] # Yulin - STP

# It is messy data
# Not spatial coordinates
table(sset$famID,sset$rep) 
table(sset$row,sset$rep)  # different lengths by rep

# Fitting Simple Animal Model
modp <- asreml(fixed = Hta ~ 1 + rep,  
               random = ~ vm(genID, Ainv.sparse) + rep:row,
               residual = ~ units,  
               data=sset)
#modp <- update.asreml(modp)
plot(modp)
summary(modp)$varcomp
vpredict(modp,h2~V2/(V1+V2+V3))

# Is here anything spatial we can add?
# Adding Family term? (OP)

########################
# Assess trials

library(ASRtriala)
aud <- audit.met(data = euc, trial = "site",
                 gen = "famID", resp = "Hta")
aud$gen.inc
aud$gen.inc.perc
aud$met.stats # note is re-scaled.

# Lets try a simple MET
# genotype + genotype:site
modMET0 <- asreml(fixed = Hta ~ 1 + site + site:rep,  
                random = ~ at(site,1):rep:plot + at(site,2):rep:row + 
                  vm(genID, Ainv.sparse) + vm(genID, Ainv.sparse):idv(site), 
                na.action = na.method(x = "include",y = "include"),
                residual = ~ dsum(~units|site), 
                data=euc)
modMET0 <- update.asreml(modMET0)
plot(modMET0)
summary(modMET0)$varcomp
vpredict(modMET0, r2A~V3/(V3+V4))

# genotype:corgh(site)
modMET <- asreml(fixed = Hta ~ 1 + site + site:rep,  
                 random = ~ at(site,1):rep:plot + at(site,2):rep:row + 
                   vm(genID, Ainv.sparse):corgh(site), 
                 na.action = na.method(x = "include",y = "include"),
                 residual = ~ dsum(~units|site), 
                 data=euc)
modMET <- update.asreml(modMET)
plot(modMET)
summary(modMET)$varcomp

# Some goodness-of-fit stats.
summary(modMET0)$loglik
summary(modMET)$loglik # better
summary(modMET0)$aic[1]
summary(modMET)$aic[1]  # better

# Lets try wit Hinv.sparse
modMETH <- asreml(fixed = Hta ~ 1 + site + site:rep,  
                 random = ~ at(site,1):rep:plot + at(site,2):rep:row + 
                   vm(genID, Hinv.sparse):corgh(site), 
                 na.action = na.method(x = "include",y = "include"),
                 residual = ~ dsum(~units|site), 
                 data=euc)
summary(modMET)$loglik
summary(modMETH)$loglik # better
summary(modMETH)$varcomp

# The challenge of calculating heritability
vpredict(modMET, h2D~(V4)/(V2+V4+V6))
vpredict(modMET, h2Y~(V5)/(V1+V5+V7))
vpredict(modMET, h2~(V4+V5)/(V1+V2+V4+V5+V6+V7))

# Extracting results! BLUPs
BLUP <- summary(modMETH,coef=TRUE)$coef.random # these need to be fitered
BLUP <- as.data.frame(BLUP[6133:25594,])
View(BLUP)
