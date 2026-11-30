####################################
##  Genomic Selection             ##
##    Library: ASReml-R           ##
##    Barley                      ##
####################################

rm(list=ls()) 
setwd("C:/Users/sgeza/OneDrive/Desktop/Webinar_xGBLUP/CaseA")
library(asreml)

# Reading Phenotypic data
list.files()
datag <- read.csv(file='Phenot_Barley_Raw.csv', header=TRUE)
head(datag)
str(datag)

# Reading AHAT inverse (sparse format) 
load(file='GAmat_Barley.RData')

# Checking Ginverse
head(Ginv.blend)
head(attr(Ginv.blend, "rowNames"))
head(attr(Ginv.blend, "colNames"))
attr(Ginv.blend, "INVERSE")

# Matching data
library(ASRgenomics)
check <- match.kinship2pheno(K=G_blend, pheno.data=datag,
                             indiv='lines', clean=FALSE, mism=TRUE)
check$mismatchesP # Indivs with data but not genotyping
unique(datag[check$mismatchesP,]$lines) # These are the ones not genotyped

# Filtering phenotypic data
dim(datag)  # 4695 x 8
datag <- datag[check$matchesP,]
dim(datag)  # 4610 x 8

# Setting factors
datag$lines <- as.factor(datag$lines)
datag$site <- as.factor(datag$site)
datag$rep <- as.factor(datag$rep)
datag$column <- as.factor(datag$column)
datag$row <- as.factor(datag$row)

# Some EDA
head(datag)
table(datag$lines, datag$rep)
hist(datag$height)
aggregate(height~site,FUN=mean, data=datag)
aggregate(height~site,FUN=sd, data=datag)

########################
# Fitting GBLUP Model in ASReml-R

# Eliminating some outliers
datag$height[datag$ID == 1742] <- NA
datag$height[datag$ID == 453] <- NA
datag$height[datag$ID == 14] <- NA
datag$height[datag$ID == 1618] <- NA
datag$height[datag$ID == 870] <- NA
datag$height[datag$ID == 433] <- NA
datag$height[datag$ID == 1619] <- NA
datag$height[datag$ID == 286] <- NA
datag$height[datag$ID == 4458] <- NA

###########################################
###########################################
# Single-site GBLUP with Spatial Analysis

datas <- datag[datag$site == '10',]
head(datas)

# Base model - GBLUP
mod10 <- asreml(fixed = height~rep,
                random = ~vm(lines,Ginv.blend) + idv(lines),
                workspace = 128e06,
                # residual = ~ar1v(column):ar1(row), # missing data, to complete
                data = datas)
#mod10 <- update.asreml(mod10)
plot(mod10)
summary(mod10)$varcomp

# Spatial - GBLUP in the G matrix
mod10sp <- asreml(fixed = height~rep, # + pol(row,2) + pol(column,2),
                random = ~vm(lines,Ginv.blend) + idv(lines) +
                  ar1v(column):ar1(row),
                workspace = 128e06,
                residual = ~units,
                data = datas)
#mod10sp <- update.asreml(mod10sp)
plot(mod10sp)
summary(mod10sp)$varcomp
#wald.asreml(mod10sp, ssType='incremental', denDF='numeric')$Wald

lrt.asreml(mod10, mod10sp, boundary=FALSE)

# GEBVs
BLUP <- summary(mod10sp, coef=TRUE)$coef.random
head(BLUP)
tail(BLUP)
GEBV <- BLUP[grep('vm', rownames(BLUP)),]
head(GEBV)

###########################################
###########################################
# MET GBLUP with Spatial Analysis (2-sites)

head(datag) # all-ready sorted by site
# Starting Values
i.vm <- c(0.5, 44.7, 30.4)
i.id <- c(0.5, 21.8, 22.4)

modMET <- asreml(fixed = height ~ site + site:rep,
                random = ~vm(lines, Ginv.blend):corgh(site, init=i.vm) +
                  id(lines):corgh(site, init=i.id)+
                  at(site, 1):ar1v(column):ar1(row)+
                  at(site, 2):ar1v(column):ar1(row),
                workspace = 128e06,
                residual = ~dsum(~units|site),
                data = datag)
#modMET <- update.asreml(modMET)
plot(modMET)
summary(modMET)$varcomp

# EBVs (needs filtering)
BLUP <- summary(modMET,coef=TRUE)$coef.random
head(BLUP)
BV <- BLUP[grep('vm', rownames(BLUP)),]
head(BV)
NAD <- BLUP[grep('lines_', rownames(BLUP)),]
head(NAD)
