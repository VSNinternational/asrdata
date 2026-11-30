######################################################
## Fitting a Multi-trait Model with ASReml-R
##               Salvador A. Gezan
##               VSN International
######################################################

rm(list=ls())
setwd("C:/Users/sgeza/OneDrive/Desktop/Webinar_MV")

library(asreml)      # https://asreml.kb.vsni.co.uk/asreml-r-4-download/

######################################################
#  Phenotypic dataset (251 genotypes) - Maize in Texas

library(agridat)
? barrero.maize
data(barrero.maize)
dd <- barrero.maize[barrero.maize$env == '2010WE',] # Only env 2010WE
dd <- dd[,-c(1:4,10,13)]

# Defining factors
dd$rep <- as.factor(as.character(dd$rep))
dd$gen <- as.factor(as.character(dd$gen))

# Some EDA
head(dd)
summary(dd)
table(dd$gen, dd$rep)

round(cor(dd[,3:8], use="pairwise.complete.obs"),3)
ASRgenomics::kinship.heatmap(K=cor(dd[,3:8]))

# Function to see histograms
panel.hist <- function(x, ...) {
  usr <- par("usr")
  on.exit(par(usr))
  par(usr = c(usr[1:2], 0, 1.5))
  his <- hist(x, plot = FALSE)
  breaks <- his$breaks
  nB <- length(breaks)
  y <- his$counts
  y <- y/max(y)
  rect(breaks[-nB], 0, breaks[-1], y, col = rgb(0, 1, 1, alpha = 0.5), ...)
  # lines(density(x), col = 2, lwd = 2) # Uncomment to add density lines
}

# Creating the scatter plot matrix
pairs(dd[,3:8],
      upper.panel = NULL,         # Disabling the upper panel
      diag.panel = panel.hist)    # Adding the histograms

# Do we need a transformation?
# Anything to make relationships more linear?
# Should we make scales more similar?

sapply(dd[,3:8], mean)
sapply(dd[,3:8], sd)

#################################
# Strategy ... starts with Univariate models

# Univariate Model
# Model: y = rep + gen + e

dd$y <- dd$daystoflower
#dd$y <- dd$plantheight
#dd$y <- dd$earheight
#dd$y <- dd$lodged  # transformation? log(y+10)?
#dd$y <- dd$moisture
#dd$y <- dd$yield

# ASReml model
modu <- asreml(fixed=y~rep,
               random=~gen, 
               residual=~idv(units),
               data=dd)
plot(modu)
summary(modu)$varcomp
vpredict(modu,herit~V1/(V1+V2))
preds <- predict.asreml(modu, classify = 'gen')$pvals
head(preds)

# Eliminating 
res <- resid(modu)
which.min(res)
dd[which.min(res),]
which.max(res)
dd[which.max(res),]

dd$moisture[229] <- NA
dd$yield[83] <- NA

# Store some varcomp (initial values)
init.g <- c(3.1,  71.1, 49.6, 23.7, 1.7, 1.8)
init.r <- c(5.1, 109.7, 76.5, 32.6, 0.2, 0.4)

################################
# Start (softly) with a bivariate

# Bivariate Model
# y(1) = rep(1) + gen(1) + e(1)
# y(2) = rep(2) + gen(2) + e(2)
# y = [y(1)' y(2)']', rep = [rep(1)' rep(2)']'
# Complex is the G and R structure for gen and e

# No starting values
modb <- asreml(fixed= cbind(daystoflower, yield) ~ trait + trait:rep,
               random= ~corgh(trait):gen, 
               residual= ~id(units):corgh(trait),
               data=dd)
summary(modb)$varcomp

# Some starting values
initG <- c(0.175, 3.1, 1.8) # 0.175?
initR <- c(0.175, 5.1, 0.4) # 0.175?
modb <- asreml(fixed= cbind(daystoflower, yield) ~ trait + trait:rep,
               random= ~corgh(trait, init=initG):gen, 
               residual= ~id(units):corgh(trait, init=initR),
               data=dd)
summary(modb)$varcomp

# Can we calculate a heritability?
vpredict(modb,herit_1~V2/(V2+V6))
vpredict(modb,herit_2~V3/(V3+V7))

preds.bv <- predict.asreml(modb, classify = 'trait:gen')$pvals
head(preds.bv) # Note the reduction on SEM (for days to flower).. why?

# Lets try a trivariate
modb <- asreml(fixed=cbind(yield,daystoflower, lodged)~trait+trait:rep,
               random=~corgh(trait):gen, 
               residual=~id(units):corgh(trait),
               data=dd)
summary(modb)$varcomp

############################
# Multi-trait Model 

head(dd)
# All variables now
# traits: daystoflower, plantheight, earheight, lodged, moisture, yield

# Start with a diagonal
init.g <- c(3.1,  71.1, 49.6, 23.7, 1.7, 1.8)
init.r <- c(5.1, 109.7, 76.5, 32.6, 0.2, 0.4)
modmv <- asreml(fixed = cbind(daystoflower, plantheight, earheight, lodged, moisture, yield) 
                   ~ trait + trait:rep,
                random= ~diag(trait, init=init.g):gen, 
                residual= ~id(units):diag(trait, init=init.r),
                data=dd)
summary(modmv)$varcomp

# Lets get more realistic (is this a gamble?)
round(cor(dd[,3:8], use="pairwise.complete.obs"),3)

init.g <- c(rep(0.2, 15), 3.1,  71.1, 49.6, 23.7, 1.7, 1.8)
init.r <- c(rep(0.2, 15), 5.1, 109.7, 76.5, 32.6, 0.2, 0.4)
modmv2 <- asreml(fixed = cbind(daystoflower, plantheight, earheight, lodged, moisture, yield) 
                  ~ trait + trait:rep,
                 random= ~corgh(trait, init=init.g):gen, 
                 residual= ~id(units):corgh(trait, init=init.r),
                 data=dd)
summary(modmv2)$varcomp
wald.asreml(modmv2) 


# Look for strange things, for red messages, for B on 'bound', for large values on %ch
modmv2 <- update.asreml(modmv2) 

# Some exploring
plot(modmv2)  # Not very useful.. but we did look at them before
summary(modmv2)$varcomp
vc <- summary(modmv2)$varcomp
G.corr <- diag(1, nrow=6, ncol=6)
G.corr[upper.tri(G.corr)] <- vc$component[1:15]
G.corr[lower.tri(G.corr)] <- vc$component[1:15]
R.corr <- diag(1, nrow=6, ncol=6)
R.corr[upper.tri(R.corr)] <- vc$component[23:37]
R.corr[lower.tri(R.corr)] <- vc$component[23:37]
round(G.corr,3)
round(R.corr,3)

# See predictions again
preds.mv <- predict.asreml(modmv2, classify = 'trait:gen')$pvals
head(preds.mv,10) # Even more reduction on SED fro days to flower!!

#####################################
# If corgh() or us() fails, then FA

# FA order k=2, for genetic effects 
modmv.fa <- asreml(fixed = cbind(daystoflower, plantheight, earheight, lodged, moisture, yield) 
                   ~ trait + trait:rep,
                   random= ~fa(trait, 2):gen, 
                   residual= ~id(units):corgh(trait, init=init.r),
                   data=dd)
modmv.fa <- update.asreml(modmv.fa)
summary(modmv.fa)$varcomp
vc <- summary(modmv.fa)$varcomp

(R  <- vc$component[1:6])
(L1 <- vc$component[7:12])
(L2 <- vc$component[13:18])
(L <- cbind(L1,L2))

(V<-L%*%t(L)+diag(R))
cov2cor(V)
G.corr  # Not bad approximation with 2 factors (p = 18), (corgh, p = 21)
# and.. it will almost always converge.

#####################
# And if we want replicates random!!

init.g <- c(rep(0.2, 15), 3.1,  71.1, 49.6, 23.7, 1.7, 1.8)
init.r <- c(rep(0.2, 15), 5.1, 109.7, 76.5, 32.6, 0.2, 0.4)
modmv2R <- asreml(fixed = cbind(daystoflower, plantheight, earheight, lodged, moisture, yield) 
                 ~ trait,
                 random= ~corgh(trait, init=init.g):gen + corgh(trait):rep, 
                 residual= ~id(units):corgh(trait, init=init.r),
                 data=dd)
summary(modmv2R)$varcomp

# It has singularity issues!
# Lets try simplifying the model, and see where the issue is: try diag() instead of corgh()?

#####################
# What is next?

# What to do with these predictions? Selection Index, but we need tools
# Is there any optimal tools to better select individuals in a multi-variate way?
# Can we optimize our sampling? Do we need to measure everything?
# If we combine with GS, then do we need to measure all traits?