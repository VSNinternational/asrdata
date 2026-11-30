#####################################
##  Genomic Selection              ##
##  Obtaining AHAT and its inverse ##
##    E. pellita                   ##
#####################################

rm(list=ls()) 
setwd("C:/Users/sgeza/OneDrive/Desktop/Webinars/Webinar_Euca/Demo")
library(ASRgenomics)

list.files()

markerFULL<-read.csv("Genp_Epellita.csv",h=TRUE) 
rownames(markerFULL) <- markerFULL[,1]
markerFULL <- markerFULL[,-1]
dim(markerFULL) # 316 x 2994
markerFULL[1:10, 1:10]

##############################
# Obtaining M (under QC)

# Reading full marker data
markerFULL <- as.matrix(markerFULL)  
M_filter <- qc.filtering(M=markerFULL, base=FALSE, ref=NULL, maf=0.05, marker.callrate=0.2,
                         ind.callrate=0.3, heterozygosity = 0.45, Fis = 0.99,
                         impute=TRUE, na.string='-NA', plots=TRUE)
M_filter$M.clean[1:5,1:5]
dim(M_filter$M.clean) # 316 x 2870 (even smaller!)

M_filter$plot.maf
M_filter$plot.missing.ind
M_filter$plot.missing.SNP
M_filter$plot.heteroz
M_filter$plot.Fis

# Saving imputed, filtered M matrix
write.table(M_filter$M.clean, file='Mclean.txt')

##############################
# Obtaining AHAT

G <- G.matrix(M=round(M_filter$M.clean,0), method='VanRaden', na.string=NA)$G
G[1:8, 1:8]
dim(G)

# Diagnostics on the Kinship Matrix

check_G <- kinship.diagnostics(K=G, diagonal.thr.large = 1.9,
                               diagonal.thr.small = 0.8, duplicate.thr = 0.90)
ls(check_G)
check_G$list.diagonal
check_G$plot.diag
check_G$plot.offdiag  
check_G$list.duplicate

## Tunning a Genomic-based Kinship Matrix

# Using 10% blend for peace of mind!
G_blend <- G.tuneup(G=G, blend=TRUE, pblend=0.05)$Gb
G[1:8, 1:8]
G_blend[1:8, 1:8]

check_G_blend <- kinship.diagnostics(K=G_blend,
                                     diagonal.thr.large = 1.9,
                                     diagonal.thr.small = 0.8, duplicate.thr = 0.90)
check_G_blend$plot.diag
check_G_blend$plot.offdiag

#################################
## Verification with the G-inverse

Ginv.blend <- G.inverse(G=G_blend, sparseform=TRUE)$Ginv

# Plotting G_blend Matrix
kinship.heatmap(G_blend)

# Saving Matrices
save(G_blend, Ginv.blend, file = "Gmat.RData")

#################################
# Checking Pedigree

ped <- read.csv("Ped_Epellita.csv",h=TRUE)
ped <- ped[,1:3]
ped$femalID[is.na(ped$femalID)] <- 0
ped$maleID[is.na(ped$maleID)] <- 0
head(ped)
A <- AGHmatrix::Amatrix(data = ped[,1:3])

A[1:5, 1:5]
G_blend[1:5, 1:5]

# Matching GRM to A matrix
dim(A)
dim(G_blend)
G2A <- match.G2A(A = A, G = G_blend, clean = TRUE, ord = TRUE, mism = TRUE, RMdiff = TRUE)
ls(G2A)
dim(G2A$Aclean)
dim(G2A$Gclean)
G2A$Aclean[343:347, 343:347]
G2A$Gclean[343:347, 343:347]

# Some comparison of GRM to A values
G2A$plotG2A

# A simple alignment
G_align <- G.tuneup(G = G2A$Gclean, A = G2A$Aclean, align = TRUE)$Gb
G2A$Gclean[343:347, 343:347]
G_align[343:347, 343:347]

# Generating/Exploring a Hybrid Genomic Matrix (H)
## Ginv <- G.inverse(G = G_align, sparseform = FALSE)$Ginv
## Hinv.sparse <- H.inverse(A = A, G = Ginv, lambda = 0.90, sparseform = TRUE)
head(Hinv.sparse)

# Saving Matrices
save(Hinv.sparse, file = "Hinv.RData")

# A bit of an exploration of the Hmatrix
## H <- H.matrix(A = A, Ginv = Ginv, lambda = 0.90, sparseform = FALSE)
A[25:30, 25:30]
H[25:30, 25:30]
A[605:610, 605:610]
H[605:610, 605:610]
dim(H)

## save.image("Hinv_Session.RData")
load("Hinv_Session.RData")
restore.session(file="Hinv.RSession")