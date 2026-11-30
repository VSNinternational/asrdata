######################################
##  Genomic Selection               ##
##  Obtaining AHAT and its inverse  ##
##                                  ##
##    Barley                        ##
######################################

rm(list=ls()) 
setwd("C:/Users/sgeza/OneDrive/Desktop/Webinar_xGBLUP/CaseA")
library(ASRgenomics)

# Reading full marker data
list.files()
markerFULL <- read.csv("Genot_Barley.csv",header=TRUE)  # No missing values, same order of individuals as data
markerFULL[1:5,1:5]
# Some preparation
rownames(markerFULL) <- markerFULL[,1]
markerFULL <- markerFULL[,-1]
markerFULL <- as.matrix(markerFULL)
dim(markerFULL)  # 478 x 3490

##############################
# Obtaining M (under QC)

# Filtering Marker Data (not imputed)
M_filter <- qc.filtering(M=markerFULL, base=FALSE, ref=NULL, maf=0.05, marker.callrate=0.2,
                         ind.callrate=0.20, 
                         impute=FALSE, na.string=NA, plots=TRUE)
M_filter$M.clean[1:5,1:5]
dim(M_filter$M.clean) # 478 x 3490

M_filter$plot.heteroz
M_filter$plot.maf
M_filter$plot.missing.ind
M_filter$plot.missing.SNP
M_filter$plot.heteroz
M_filter$plot.Fis

##############################
# Obtaining AHAT

# Methods: VanRaden, Yang
G <- G.matrix(M=markerFULL, method='VanRaden', na.string=NA)$G
#G <- G.matrix(M=M_filter$M.clean, method='VanRaden', na.string=NA)$G
G[1:5, 1:5]

#################################
# Diagnostics on the Kinship Matrix

check_G <- kinship.diagnostics(K=G, diagonal.thr.large = 2.7)
ls(check_G)
check_G$list.diagonal
check_G$plot.diag
check_G$plot.offdiag  
check_G$list.duplicate

# Some duplicates & a few large diagonals 
# Eliminating those above
elim <- c(check_G$list.duplicate$Indiv.A, check_G$list.duplicate$Indiv.B,
          rownames(check_G$list.diagonal)[1])

markerFULL[1:5,1:5]
c <- rownames(markerFULL) %in% elim
markerFULL2 <- markerFULL[!c,]
dim(markerFULL2) # 470 x 3490

# Repeating Obtaining AHAT

# Methods: VanRaden, Yang
G <- G.matrix(M=markerFULL2, method='VanRaden', na.string=NA)$G
#G <- G.matrix(M=M_filter$M.clean, method='VanRaden', na.string=NA)$G
G[1:5, 1:5]

#################################
# Diagnostics on the Kinship Matrix

check_G <- kinship.diagnostics(K=G, diagonal.thr.large = 2.7)
ls(check_G)
check_G$list.diagonal
check_G$plot.diag
check_G$plot.offdiag  
check_G$list.duplicate

#################################
# Tunning a Genomic-based Kinship Matrix

# Trying Blending
G_blend <- G.tuneup(G=G, blend=TRUE, pblend=0.05)$Gb

check_G_blend <- kinship.diagnostics(K=G_blend, diagonal.thr.large = 2.7)
check_G_blend$plot.diag
check_G_blend$plot.offdiag
check_G_blend$list.duplicate

#################################
# Verification with the G-inverse

# Using G_blend
Ginv.blend <- G.inverse(G=G_blend, sparseform=TRUE)$Ginv

head(Ginv.blend)
head(attr(Ginv.blend, "rowNames"))
head(attr(Ginv.blend, "colNames"))
attr(Ginv.blend, "INVERSE")

# Plotting G_bend Matrix
kinship.heatmap(G_blend)

# Saving Matrices
save(G_blend, Ginv.blend, file = "../GAmat_Barley.RData")

