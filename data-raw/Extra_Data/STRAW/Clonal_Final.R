#############################################################
## Partitioning A+D+I genetic effects using an Animal Model
##                 Salvador A. Gezan
##                 VSN International
#############################################################

rm(list=ls())
setwd("C:/Users/sgeza/OneDrive/Desktop/Webinars/Webinar_nonadd/Presentation")

library(asreml)      # https://asreml.kb.vsni.co.uk/asreml-r-4-download/

library(ASRgenomics)
library(AGHmatrix)
library(stringr)
library(dplyr)

#######################################################################
#  Phenotypic data (574 genotypes, 2 years) - Strawberry in California
#  Feldmann, MJ , Pincot, DDA, Cole, GS, et al. Nat Commun 15, 2468 (2024)

# Only 2017-2018 data (1 year)
clonal <- read.csv("PhenoStrawY1.csv", header=TRUE)

# Eliminating some detected outliers (year 2017-2018)
clonal$Count[clonal$IDD == 728] <- NA
clonal$Weight[clonal$IDD == 354] <- NA
clonal$Weight[clonal$IDD == 944] <- NA
clonal$Weight[clonal$IDD == 171] <- NA
clonal$Weight[clonal$IDD == 1371] <- NA
clonal$Weight[clonal$IDD == 1718] <- NA

# Defining Factors
clonal$Block <- as.factor(clonal$Block)  
clonal$MotherID <- as.factor(clonal$MotherID)
clonal$FatherID <- as.factor(clonal$FatherID)
clonal$FamID <- as.factor(clonal$FamID)
clonal$EntryID <- as.factor(clonal$EntryID)
str(clonal)

# Some EDA (connectivity)
head(clonal)
tt <- clonal %>% group_by(FamID, MotherID, FatherID) %>% summarize(count=n())
head(tt,20)
View(tt)
# Some Plotting
hist(clonal$Yield/100)
plot(clonal[,4:6])

#############################################################
# Fitting Simple Clonal Model 
# y = mu + Block + Genot + e

clonalm <- asreml(fixed = Yield/100 ~ Block,
                random = ~EntryID,
                residual = ~idv(units),
                data = clonal)
plot(clonalm)
summary(clonalm)$varcomp
(H2 <- vpredict(clonalm, H2~V1/(V1+V2)))  # 0.8174061
TGV <- as.data.frame(summary(clonalm, coef=TRUE)$coef.random)
TGV$EntryID <- str_sub(rownames(TGV), start=9)
head(TGV)

preds <- predict.asreml(clonalm, classify='EntryID')$pvals
head(preds)

#############################################################
# Reading and checking pedigree (parents+offspring)

pedind <- read.csv("Pedigree_ck.csv", header=TRUE)
head(pedind)

Am <- AGHmatrix::Amatrix(data = pedind[,1:3])
At <- Am[pedind$Data == 1, pedind$Data == 1]
kk <- ASRgenomics::kinship.heatmap(K = At, dendrogram = FALSE)

ainv <- asreml::ainverse(pedind)
head(ainv, 10)

#############################################################
# Fitting Full Clonal Model - Animal Partition
# y = mu + Block + Additive + Dominant + Epistasis + e

head(clonal)
clonal$EntryAdd <- clonal$EntryID  # Duplicate to facilitate fitting

clonalf <- asreml(fixed = Yield/100 ~ Block,
                  random = ~vm(EntryAdd,ainv) + FamID + idv(EntryID),
                  residual = ~idv(units),
                  data = clonal)
plot(clonalf)
summary(clonalf)$varcomp

(H2 <- vpredict(clonalf, H2~(V1+V2+V3)/(V1+V2+V3+V4)))
(h2 <- vpredict(clonalf, h2~V3/(V1+V2+V3+V4)))
(d2 <- vpredict(clonalf, d2~4*V1/(V1+V2+V3+V4)))
(i2 <- vpredict(clonalf, i2~(V2-3*V1)/(V1+V2+V3+V4))) 

BLUPf <- summary(clonalf, coef=TRUE)$coef.random
View(BLUPf)

# Comments:
# - Important interpretation of this partition
# - Each of the genetic effects has something of (potential) interest
# - BLUPs are useful, but we need to be careful with predictions ('LSmeans')

#############################################################
# Basic Animal Model (drop non-additive effects)
# y = mu + Block + Additive + e

clonala <- asreml(fixed = Yield/100 ~ Block,
                  random = ~vm(EntryAdd,ainv),
                  residual = ~idv(units),
                  data = clonal)
summary(clonalf)$varcomp  # full model
summary(clonala)$varcomp  # only additive effects

(h2 <- vpredict(clonalf, h2~V3/(V1+V2+V3+V4)))
(h2 <- vpredict(clonala, h2~V1/(V1+V2+V3)))

clonalf$loglik
clonala$loglik
lrt.asreml(clonalf, clonala, boundary=TRUE)

#############################################################
# Animal + Non-Add - Another approximation
# y = mu + Block + Additive + Non_Additive + e

clonalna <- asreml(fixed = Yield/100 ~ Block,
                   random = ~vm(EntryAdd,ainv) + idv(EntryID),
                   residual = ~idv(units),
                   data = clonal)
summary(clonala)$varcomp  # only additive effects
summary(clonalf)$varcomp  # full model
summary(clonalna)$varcomp # non-additive combined

(H2 <- vpredict(clonalna, H2~(V1+V2)/(V1+V2+V3)))
(h2 <- vpredict(clonalna, h2~V2/(V1+V2+V3)))
(na2 <- vpredict(clonalna, na2~V1/(V1+V2+V3)))

clonala$loglik     # only additive effects
clonalf$loglik     # full model
clonalna$loglik    # non-additive combined
lrt.asreml(clonalf, clonalna, boundary=TRUE) 

summary(clonala)$aic[1]
summary(clonalf)$aic[1] # best (smaller)
summary(clonalna)$aic[1]

summary(clonala)$bic[1]
summary(clonalf)$bic[1] 
summary(clonalna)$bic[1] # best (smaller)


#############################################################
#############################################################
# Back to: Full Clonal Model - Animal Partition

clonalf <- asreml(fixed = Yield/100 ~ Block,
                  random = ~vm(EntryAdd,ainv) + FamID + idv(EntryID),
                  residual = ~idv(units),
                  data = clonal)
summary(clonalf)$varcomp

(H2 <- vpredict(clonalf, H2~(V1+V2+V3)/(V1+V2+V3+V4)))
(h2 <- vpredict(clonalf, h2~V3/(V1+V2+V3+V4)))
(d2 <- vpredict(clonalf, d2~4*V1/(V1+V2+V3+V4)))
(i2 <- vpredict(clonalf, i2~(V2-3*V1)/(V1+V2+V3+V4)))  

# Extracting genetic values
vc <- summary(clonalf)$varcomp
BLUP <- as.data.frame(summary(clonalf, coef=TRUE)$coef.random)

# Overall mean
predict.asreml(clonalf, classify="(Intercept)")$pvals  # 5.345035

# Breeding Values (2*GCA)
BV <- BLUP[grep('EntryAdd', rownames(BLUP)),]
BV$reliab <- 1 - BV$std.error^2/vc$component[3]
BV$Entry <- str_sub(rownames(BV), start=20)
head(BV)
tail(BV)
View(BV)

# Dominance/family effects (SCA)
FamSCA <- BLUP[grep('FamID', rownames(BLUP)),]
FamSCA$FamID <- str_sub(rownames(FamSCA), start=7)
head(FamSCA)

# Epistatic effects (i) (only clones with data!)
Epps <- BLUP[grep('EntryID', rownames(BLUP)),]
Epps$EntryID <- str_sub(rownames(Epps), start=9)
head(Epps)

# Best EXISTING Families
FamSCAB <- merge.data.frame(tt[,1:3], FamSCA, by='FamID', all.y=TRUE)
FamSCAB <- FamSCAB[,1:4]
colnames(FamSCAB)[4] <- 'BLUP_FamID'
# Adding BVs
FamSCAC <- merge.data.frame(FamSCAB, BV, by.x='MotherID', by.y='Entry', all.x=TRUE)
FamSCAC <- FamSCAC[,1:5]
colnames(FamSCAC)[5] <- 'BV_MotherID'
FamSCAC <- merge.data.frame(FamSCAC, BV, by.x='FatherID', by.y='Entry', all.x=TRUE)
FamSCAC <- FamSCAC[,1:6]
colnames(FamSCAC)[6] <- 'BV_FatherID'

#                            GCA_f          +         GCA_m         +        SCA
#                          female/2         +         male/2        +        fam
FamSCAC$BLUP_Cross <- FamSCAC$BV_MotherID/2 + FamSCAC$BV_FatherID/2 + FamSCAC$BLUP_FamID
head(FamSCAC)
View(FamSCAC) # and we can rank the families

# Best EXISTING Clones
colnames(Epps)[1] <- 'BLUP_Epps'
Etemp <- merge.data.frame(clonal[clonal$Block==1,], Epps, by='EntryID', all.y=TRUE, no.dups=TRUE)
Etemp <- Etemp[,c(1,8:10,12)]
Etemp2 <- merge.data.frame(Etemp, FamSCA, by='FamID', all.x=TRUE)
Etemp2 <- Etemp2[,1:6]
colnames(Etemp2)[6] <- 'BLUP_FamID'
# Adding BVs
Etemp2 <- merge.data.frame(Etemp2, BV, by.x='MotherID', by.y='Entry', all.x=TRUE)
Etemp2 <- Etemp2[,1:7]
colnames(Etemp2)[7] <- 'BV_MotherID'
Etemp2 <- merge.data.frame(Etemp2, BV, by.x='FatherID', by.y='Entry', all.x=TRUE)
Etemp2 <- Etemp2[,1:8]
colnames(Etemp2)[8] <- 'BV_FatherID'
head(Etemp2)

#                   GCA_f          +         GCA_m        +        SCA        +       I
#                 female/2         +         male/2       +        fam        +    epistasis
Etemp2$TGV <- Etemp2$BV_MotherID/2 + Etemp2$BV_FatherID/2 + Etemp2$BLUP_FamID + Etemp2$BLUP_Epps
head(Etemp2)
View(Etemp2) # and we can RANK clones

# Comparing with Clonal Model: clonalm
head(TGV) # From clonal analysis
comp <- merge.data.frame(Etemp2, TGV, by='EntryID', all.x=TRUE)
colnames(comp)[10] <- 'TGV_Clonal'
plot(comp$TGV, comp$TGV_Clonal)
cor(comp$TGV, comp$TGV_Clonal, use="complete.obs")

# Comments:
# - Now, we can select best: Parents, Families and/or Clones!
# - Full model is statistically better
# - Some differences on TGV between models.


#############################################################
#############################################################
# Expanding to Genomic Matrix (GBLUP)

# Only 4 genotypes are not genotyped!! So, easy to drop...

# Reading/Preparing Gmatrix (previously calculated)
GA <- read.csv('Gmatrix570.csv', header=TRUE)
rownames(GA) <- GA[,1]
GA <- as.matrix(GA[,-1])
colnames(GA) <- rownames(GA)
GA[1:5,1:5]

# Subsetting Phenotypic cata
ck <- ASRgenomics::match.kinship2pheno(K=GA, pheno.data=clonal, indiv='EntryID', mism=TRUE)
length(ck$matchesP)
clonal.subset <- clonal[ck$matchesP,]
clonal.subset$EntryID <- as.factor(as.character(clonal.subset$EntryID))
clonal.subset$EntryAdd <- as.factor(as.character(clonal.subset$EntryAdd))

# A simple blending for stability
Gblend <- G.tuneup(G=GA, blend=TRUE, pblend=0.02)$Gb
Ginv <- G.inverse(G=Gblend, sparseform=TRUE)$Ginv.sparse
head(Ginv)

# Ready to fit full A+D+I model
(H2 <- vpredict(clonalf, H2~(V1+V2+V3)/(V1+V2+V3+V4)))
(h2 <- vpredict(clonalf, h2~V3/(V1+V2+V3+V4)))
(d2 <- vpredict(clonalf, d2~4*V1/(V1+V2+V3+V4)))
(i2 <- vpredict(clonalf, i2~(V2-3*V1)/(V1+V2+V3+V4)))  
summary(clonalf)$varcomp

# GBLUP
clonalfg <- asreml(fixed = Yield/100 ~ Block,
                    random = ~vm(EntryAdd,Ginv) + FamID + idv(EntryID),
                    residual = ~idv(units),
                    data = clonal.subset)
summary(clonalfg)$varcomp  # changes of order
# Interesting differences
clonalf$loglik
clonalfg$loglik  # better (but not totally comparable)

(H2 <- vpredict(clonalfg, H2~(V1+V2+V3)/(V1+V2+V3+V4)))
(h2 <- vpredict(clonalfg, h2~V2/(V1+V2+V3+V4)))
(d2 <- vpredict(clonalfg, d2~4*V1/(V1+V2+V3+V4)))
(i2 <- vpredict(clonalfg, i2~(V3-3*V1)/(V1+V2+V3+V4)))  

# Can we extend to use Genomic Matrices for A, D and I?
clonalgenom <- asreml(fixed = Yield/100 ~ Block,
                   random = ~vm(EntryAdd,Ginv) + vm(EntryD,Dinv) 
                           + vm(EntryAA, AAinv) + vm(EntryAD, ADinv) + vm(EntryDD, AAinv) + ...,
                   residual = ~idv(units),
                   data = clonal.subset)

# EOF #

