################################################
## Complex Multi-trait & Multi-Environment    ##
##               Salvador A. Gezan            ##
##               VSN International            ##
################################################

rm(list=ls()) 
setwd("C:/Users/sgeza/OneDrive/Desktop/Webinar_Complex/Demo")
list.files()

library(asreml)

### DATA ###
# 4 environments (same year, 2016) for 95 genotypes measured for 3 traits
# Maize (subset) data from Texas AgriLife Corn Performance Trials.
# Responses =  earheight (cm), plantheight (cm), moisture (%)
# (library agridat) 
# Barrero et al. (2013). A multi-environment trial analysis shows
# slight grain yield improvement in Texas commercial maize. 
# Field Crops Research, 149:167-176.

# Reading data - MET structure
list.files()
datag <- read.csv("MAIZE_MET.csv", header = TRUE)
head(datag)
tail(datag)

# Some EDA
table(datag$gen, datag$loc)
plot(datag$plantheight, datag$earheight)
hist(datag$moisture)

# Some preparation
str(datag)
datag$IDEU <- as.factor(datag$IDEU) ## Each EU 
datag$loc <- as.factor(datag$loc)
datag$rep <- as.factor(datag$rep)
datag$gen <- as.factor(datag$gen)
str(datag)

###############################################
#### MODEL for Multi-Trait - Single Site ######

# Select 1 site: PR
datPR <- datag[datag$loc == "PR",]
head(datPR)

summary(datPR) # Different scales might create problems
#datPR$moisture <- datPR$moisture*100

#                       f    r
# Univariate: y = mu + rep + gen + e

# Start with CORGH
initG <- c(rep(0.2,3), rep(20,3))
modMT <- asreml(fixed = cbind(earheight, moisture, plantheight)~trait + trait:rep,
                 random = ~gen:corgh(trait, init=initG),
                 residual = ~id(units):corgh(trait), 
                 workspace = 1e08,
                 data = datPR)
modMT <- update.asreml(modMT)
plot(modMT)
summary(modMT)$varcomp

# Approximate with FA (1 in this case)
modMT <- asreml(fixed = cbind(earheight, moisture, plantheight)~trait + trait:rep,
                random = ~gen:fa(trait,1),
                residual = ~id(units):corgh(trait), 
                workspace = 1e08,
                data = datPR)
modMT <- update.asreml(modMT)
plot(modMT)
summary(modMT)$varcomp

vc <- summary(modMT)$varcomp
(R <- vc$component[1:3])
(L <- vc$component[4:6])
(VG <- L%*%t(L) + diag(R))
(CG <- cov2cor(VG))

###############################################
### MODEL for Multi-Trait - Multiple Sites ####

# Lets thing about extending the model from above to multiple sites!

modMT <- asreml(fixed = cbind(y1, y2, y3)~trait + trait:loc + trait:loc:rep,
                random = ~gen:corgh(trait):corgh(loc),      # Issues here! I96 x G3 x G4
                residual = ~dsum(~id(units):corgh(trait)|loc),  # This is also complex
                workspace = 1e08,
                data = datag)

# Note that the Gm = I96 x G3 x G4 has several issues:
# One of them has to be a correlation matrix (redundancy), like corg()
# Also, the same variances for all environments? Not very clear
# And common correlation for all processes (we estimate v = 12 var.comp)
# The R matrix is more reasonable... independent blocks by location.

##################
# Read data in different format (traits stacked)

list.files()
datag <- read.csv("MAIZE_MTME.csv", header = TRUE)
head(datag)
tail(datag)
View(datag)

# Some EDA
table(datag$var, datag$loc)
table(datag$gen, datag$loc)
table(datag$IDEU, datag$loc)
plot(datag$resp[datag$var == 'plantheight'], datag$resp[datag$var == 'moisture'] )
hist(datag$resp[datag$var == 'plantheight'])

### Some data Manipulation
# Create the column 'group' and set necessary vectors as factors
# we have 12 groups (3x4) for 12 combinations of variable-location

str(datag)
datag$IDEU <- as.factor(datag$IDEU) ## Each EU 
datag$gen <- as.factor(datag$gen)
datag$rep <- as.factor(datag$rep)
datag$loc <- as.factor(datag$loc)
datag$var <- as.factor(datag$var)
datag$group <- paste(datag$var, datag$loc, sep = "_")
datag$group <- as.factor(datag$group)
str(datag)
levels(datag$group)

# Ordering data : the data need to be ordered as specified by the residual term 
datag <- datag[order(datag$var),]
datag <- datag[order(datag$IDEU),]
datag <- datag[order(datag$loc),]
head(datag)

# The key will be to treat each of the other trait as additional 'locations'
# But still respecting their independence, and also, modelling
# the correlation between residuals as required.

# Model with FA3 (safer as we have a 12x12 matrix)
MTME <- asreml(fixed = resp~group + group:rep,
                random = ~gen:fa(group,3),
                residual = ~dsum(~IDEU:corgh(var)|loc), 
                workspace = 1e08, maxiter = 20,
                data = datag)
MTME <- update.asreml(MTME)
MTME <- update.asreml(MTME)
plot(MTME) # Not correct... only 4 plots! (done by section)
summary(MTME)$varcomp

## Site to site genetic correlations
vc <- summary(MTME)$varcomp
R  <- vc$component[1:12]
L1 <- vc$component[13:24]
L2 <- vc$component[25:36]
L3 <- vc$component[37:48]
L  <- cbind(L1, L2, L3)

VG <- L%*%t(L) + diag(R)
rownames(VG) <- levels(datag$group)
colnames(VG) <- levels(datag$group)
CG <- cov2cor(VG)
round(VG,4)
round(CG,4)  

# Several types of summary can be obtained from these analyses.
library(ASRgenomics)
ASRgenomics::kinship.heatmap(K = CG, dendrogram = TRUE, col.label = TRUE)

# Predictions
pred <- predict(MTME, classify = 'gen:group', 
                pworkspace = 1e08)$pvals
head(pred,12)
View(pred)

# Not so easy if we want the average across all sites by trait
# earheight
pred_eh <- predict(MTME, classify = 'gen', pworkspace = 1e08, 
                average = list(group = c(1/4, 1/4, 1/4, 1/4, 0, 0, 0, 0, 0, 0, 0, 0)))$pvals
head(pred_eh)
# moisture
pred_mo <- predict(MTME, classify='gen', pworkspace = 1e08, 
                   average = list(group = c(0, 0, 0, 0, 1/4, 1/4, 1/4, 1/4, 0, 0, 0, 0)))$pvals
head(pred_mo)

