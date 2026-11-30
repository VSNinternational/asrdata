## Script to load datasets from data-raw/Extra_Data/ and save as .rda in data/
## Run from the package root directory.
## Skipped: RATPUP and SEMICOND (already in package), MV (no data file).
##
## Naming convention: exported data objects use dots (e.g. barley.adj), while
## the .rda files use underscores (e.g. data/barley_adj.rda), matching the man/
## documentation and the rest of the package. Multi-word objects are therefore
## saved under their dotted name into the underscore-named file.

path <- "data-raw/Extra_Data"

# Alfalfa_Rep: Alfalfa repeated harvests - multi-environment trial -------
pheno_alfalfa_rep <- read.csv(file.path(path, "Alfalfa_Rep/data_alfafa_ER.csv"))
pheno_alfalfa_rep$Harvest <- as.factor(pheno_alfalfa_rep$Harvest)
pheno_alfalfa_rep$Pres    <- as.factor(pheno_alfalfa_rep$Pres)
pheno_alfalfa_rep$Family  <- as.factor(pheno_alfalfa_rep$Family)
pheno_alfalfa_rep$GEN     <- as.factor(pheno_alfalfa_rep$GEN)
pheno_alfalfa_rep$Plot    <- as.factor(pheno_alfalfa_rep$Plot)
names(pheno_alfalfa_rep) <- tolower(names(pheno_alfalfa_rep))
pheno.alfalfa.rep <- pheno_alfalfa_rep
save(pheno.alfalfa.rep, file = "data/pheno_alfalfa_rep.rda", compress = "xz")

# Barley: Barley raw phenotypic data (height, two environments) ----------
pheno_barley <- read.csv(file.path(path, "Barley/Phenot_Barley_Raw.csv"),
                         fileEncoding = "latin1")
pheno_barley$lines <- as.factor(pheno_barley$lines)
pheno_barley$site  <- as.factor(pheno_barley$site)
pheno_barley$rep   <- as.factor(pheno_barley$rep)
pheno_barley$potno <- as.factor(pheno_barley$potno)
names(pheno_barley) <- tolower(names(pheno_barley))
pheno.barley <- pheno_barley
save(pheno.barley, file = "data/pheno_barley.rda", compress = "xz")

# Barley: Barley adjusted means across two environments (2010, 2011) -------
# Duplicate column name SEM_pred renamed to sem_pred10 and sem_pred11
barley_adj <- read.csv(file.path(path, "Barley/Barley_Adj.csv"),
                       fileEncoding = "latin1")
barley_adj <- barley_adj[, names(barley_adj) != "IDSORT"]
names(barley_adj) <- c("lines", "hadj10", "sem_pred10", "hadj11", "sem_pred11")
barley_adj$lines <- as.factor(barley_adj$lines)
barley.adj <- barley_adj
save(barley.adj, file = "data/barley_adj.rda", compress = "xz")

# Barley: Barley SNP marker matrix (478 lines x 3490 markers, 0/1/2) ------
geno_barley <- read.csv(file.path(path, "Barley/Genot_Barley.csv"),
                        row.names = 1, check.names = FALSE)
geno_barley <- as.matrix(geno_barley)
geno.barley <- geno_barley
save(geno.barley, file = "data/geno_barley.rda", compress = "xz")

# Barley: Barley blended genomic relationship matrix (G_blend) ------------
# Loaded directly from existing RData file
local({
  e <- new.env()
  load(file.path(path, "Barley/GAmat_Barley.RData"), envir = e)
  gmat.barley <- e$G_blend
  save(gmat.barley, file = "data/gmat_barley.rda", compress = "xz")
})

# BCA: Binomial disease incidence in a wheat trial -----------------------------
bca <- read.table(file.path(path, "BCA/BCA.TXT"), header = TRUE)
bca$ID        <- as.factor(bca$ID)
bca$VARIETY   <- as.factor(bca$VARIETY)
bca$FUNGICIDE <- as.factor(bca$FUNGICIDE)
bca$BCA       <- as.factor(bca$BCA)
bca$BLOCK     <- as.factor(bca$BLOCK)
bca$DPLOT     <- as.factor(bca$DPLOT)
names(bca) <- tolower(names(bca))
save(bca, file = "data/bca.rda", compress = "xz")

# DOSE - selenium: Selenium dose-response trial ---------------------------------------
selenium <- read.table(file.path(path, "DOSE/SELENIUM.TXT"),
                       header = TRUE, sep = "\t")
selenium$TYPE <- as.factor(selenium$TYPE)
names(selenium) <- tolower(names(selenium))
save(selenium, file = "data/selenium.rda", compress = "xz")

# Epelilla: Eucalyptus pellita phenotypic data (multi-site, multi-trait)----
pheno_epelilla <- read.csv(file.path(path, "Epelilla/Data_Epellita.csv"))
pheno_epelilla$genID    <- as.factor(pheno_epelilla$genID)
pheno_epelilla$site     <- as.factor(pheno_epelilla$site)
pheno_epelilla$rep      <- as.factor(pheno_epelilla$rep)
pheno_epelilla$plot     <- as.factor(pheno_epelilla$plot)
pheno_epelilla$famID    <- as.factor(pheno_epelilla$famID)
pheno_epelilla$femaleID <- as.factor(pheno_epelilla$femaleID)
pheno_epelilla$maleID   <- as.factor(pheno_epelilla$maleID)
pheno_epelilla <- pheno_epelilla[, names(pheno_epelilla) != "IDD"]
names(pheno_epelilla) <- tolower(names(pheno_epelilla))
pheno.epelilla <- pheno_epelilla
save(pheno.epelilla, file = "data/pheno_epelilla.rda", compress = "xz")

# Epelilla: E. pellita SNP marker matrix (423 genotypes x 2023 markers) ----
geno_epelilla <- read.csv(file.path(path, "Epelilla/Genp_Epellita.csv"),
                          row.names = 1, check.names = FALSE)
geno_epelilla <- as.matrix(geno_epelilla)
geno.epelilla <- geno_epelilla
save(geno.epelilla, file = "data/geno_epelilla.rda", compress = "xz")

# Epelilla: E. pellita pedigree --------------------------------------------
ped_epelilla <- read.csv(file.path(path, "Epelilla/Ped_Epellita.csv"))
ped_epelilla$indID   <- as.factor(ped_epelilla$indID)
ped_epelilla$femalID <- as.factor(ped_epelilla$femalID)
ped_epelilla$maleID  <- as.factor(ped_epelilla$maleID)
ped_epelilla$famID   <- as.factor(ped_epelilla$famID)
ped_epelilla$type    <- as.factor(ped_epelilla$type)
names(ped_epelilla) <- tolower(names(ped_epelilla))
ped.epelilla <- ped_epelilla
save(ped.epelilla, file = "data/ped_epelilla.rda", compress = "xz")

# GRIP: Hand-grip strength crossover trial -------------------------------------
grip <- read.table(file.path(path, "GRIP/GRIP.TXT"), header = TRUE, sep = "\t")
grip$ID <- as.factor(grip$ID)
grip$SUBJECT <- as.factor(grip$SUBJECT)
grip$TRT     <- as.factor(grip$TRT)
grip$GENDER  <- as.factor(grip$GENDER)
grip$PERIOD  <- as.factor(grip$PERIOD)
names(grip) <- tolower(names(grip))
save(grip, file = "data/grip.rda", compress = "xz")

# HEADACHE: Headache treatment - unbalanced repeated measures ------------------
# HEADACHE.TXT header uses mixed separators; read with whitespace sep
headache <- read.table(file.path(path, "HEADACHE/HEADACHE.TXT"), header = TRUE)
headache$ID <- as.factor(headache$ID)
headache$TYPE <- as.factor(headache$TYPE)
headache$TRT  <- as.factor(headache$TRT)
names(headache) <- tolower(names(headache))
save(headache, file = "data/headache.rda", compress = "xz")

# LIZARD: Side-blotched lizard - animal model with colour morphs ---------------
lizard <- read.table(file.path(path, "LIZARD/LIZARD.TXT"),
                     header = TRUE, sep = "\t", na.strings = "NA")
lizard$IDSORT <- as.factor(lizard$IDSORT)
lizard$INDIV  <- as.factor(lizard$INDIV)
lizard$DAM    <- as.factor(lizard$DAM)
lizard$SIRE   <- as.factor(lizard$SIRE)
lizard$COHORT <- as.factor(lizard$COHORT)
lizard$GEN    <- as.factor(lizard$GEN)
lizard$SEX    <- as.factor(lizard$SEX)
lizard$MORPH  <- as.factor(lizard$MORPH)
names(lizard) <- tolower(names(lizard))
save(lizard, file = "data/lizard.rda", compress = "xz")

# LUNG: Lung function in rats - before/after repeated measures -----------------
lung <- read.table(file.path(path, "LUNG/LUNG.txt"), header = TRUE, sep = "\t")
lung$IDSORT <- as.factor(lung$IDSORT)
lung$RAT  <- as.factor(lung$RAT)
lung$TIME <- as.factor(lung$TIME)
names(lung) <- tolower(names(lung))
# Drop IDSORT sorting column
#lung <- lung[, names(lung) != "idsort"]
save(lung, file = "data/lung.rda", compress = "xz")

# LVET: Left ventricular ejection time - crossover trial -----------------------
lvet <- read.table(file.path(path, "LVET/LVET.TXT"), header = TRUE, sep = "\t")
lvet$ID <- as.factor(lvet$ID)
lvet$PATIENT <- as.factor(lvet$PATIENT)
lvet$PERIOD  <- as.factor(lvet$PERIOD)
lvet$TRT     <- as.factor(lvet$TRT)
lvet$CARRY   <- as.factor(lvet$CARRY)
names(lvet) <- tolower(names(lvet))
#lvet <- lvet[, names(lvet) != "id"]
save(lvet, file = "data/lvet.rda", compress = "xz")

# MAIZE_MET: Maize multi-environment trial - wide format (3 traits) ------
maize_met <- read.csv(file.path(path, "MAIZE_MET/MAIZE_MET.csv"))
maize_met$loc <- as.factor(maize_met$loc)
maize_met$rep <- as.factor(maize_met$rep)
maize_met$gen <- as.factor(maize_met$gen)
maize_met <- maize_met[, names(maize_met) != "IDEU"]
maize.met <- maize_met
save(maize.met, file = "data/maize_met.rda", compress = "xz")

# MAIZE_MET: Maize multi-environment trial - long format (multi-trait) ----
maize_mtme <- read.csv(file.path(path, "MAIZE_MET/MAIZE_MTME.csv"))
maize_mtme$loc <- as.factor(maize_mtme$loc)
maize_mtme$rep <- as.factor(maize_mtme$rep)
maize_mtme$gen <- as.factor(maize_mtme$gen)
maize_mtme$var <- as.factor(maize_mtme$var)
maize_mtme <- maize_mtme[, !names(maize_mtme) %in% c("ID", "IDEU")]
maize.mtme <- maize_mtme
save(maize.mtme, file = "data/maize_mtme.rda", compress = "xz")

# METAA - stroke: Stroke rehabilitation meta-analysis ----------------------------------
# Header has an extra blank tab-field; read manually with correct column names
stroke <- read.table(file.path(path, "METAA/STROKE.TXT"), header = FALSE,
                     skip = 1, sep = "\t", fill = TRUE,
                     col.names = c("study", "source", "n.sc", "mean.sc", "sd.sc",
                                   "n.rm", "mean.rm", "sd.rm"))
stroke$source <- as.factor(stroke$source)
save(stroke, file = "data/stroke.rda", compress = "xz")

# MULTICENTER: Multi-center trial - incomplete block design --------------------
multicenter <- read.table(file.path(path, "MULTICENTER/MULTICENTER.TXT"),
                          header = TRUE, sep = "\t")
multicenter$LOCATION <- as.factor(multicenter$LOCATION)
multicenter$BLOCK    <- as.factor(multicenter$BLOCK)
multicenter$TRT      <- as.factor(multicenter$TRT)
names(multicenter) <- tolower(names(multicenter))
save(multicenter, file = "data/multicenter.rda", compress = "xz")

# PSA: Plant shoot area - random regression longitudinal data ------------------
# File has UTF-8 BOM header
psa <- read.csv(file.path(path, "PSA/PSA.long.csv"), fileEncoding = "UTF-8-BOM")
psa$NSFTV.ID <- as.factor(psa$NSFTV.ID)
psa$Exp      <- as.factor(psa$Exp)
psa$Rep      <- as.factor(psa$Rep)
names(psa) <- tolower(gsub("\\.", "_", names(psa)))
save(psa, file = "data/psa.rda", compress = "xz")

# RCDB_DR: Randomised complete block design - doctor/patient nested ------------
rcbd_dr <- read.table(file.path(path, "RCDB_DR/RCBD_DR.txt"),
                      header = TRUE, sep = "\t")
rcbd_dr$Doctor  <- as.factor(rcbd_dr$Doctor)
rcbd_dr$Patient <- as.factor(rcbd_dr$Patient)
rcbd_dr$Trt     <- as.factor(rcbd_dr$Trt)
names(rcbd_dr) <- tolower(names(rcbd_dr))
rcbddr <- rcbd_dr
save(rcbddr, file = "data/rcbd_dr.rda", compress = "xz")

# SIDS: Sudden infant death syndrome - matched case-control --------------------
sids <- read.table(file.path(path, "SIDS/SIDS.TXT"), header = TRUE, sep = "\t")
sids$ID <- as.factor(sids$ID)
sids$SET    <- as.factor(sids$SET)
sids$GROUP  <- as.factor(sids$GROUP)
sids$SEX    <- as.factor(sids$SEX)
sids$SEASON <- as.factor(sids$SEASON)
sids$DEPCAT <- as.factor(sids$DEPCAT)
names(sids) <- tolower(names(sids))
#sids <- sids[, names(sids) != "id"]
save(sids, file = "data/sids.rda", compress = "xz")

# SLEEP: Sleep deprivation - reaction time repeated measures -------------------
sleep_dep <- read.table(file.path(path, "SLEEP/SLEEP.TXT"),
                    header = TRUE, sep = "\t")
sleep_dep$SUBJECT <- as.factor(sleep_dep$SUBJECT)
sleep_dep$DAY     <- as.factor(sleep_dep$DAY)
names(sleep_dep) <- tolower(names(sleep_dep))
sleepdep <- sleep_dep
save(sleepdep, file = "data/sleep_dep.rda", compress = "xz")

# STRAW: Strawberry clonal trial - phenotypic data (Year 1) --------------
# File has UTF-8 BOM header
pheno_straw <- read.csv(file.path(path, "STRAW/PhenoStrawY1.csv"),
                        fileEncoding = "UTF-8-BOM")
pheno_straw$EntryID  <- as.factor(pheno_straw$EntryID)
pheno_straw$Block    <- as.factor(pheno_straw$Block)
pheno_straw$MotherID <- as.factor(pheno_straw$MotherID)
pheno_straw$FatherID <- as.factor(pheno_straw$FatherID)
pheno_straw$FamID    <- as.factor(pheno_straw$FamID)
pheno_straw <- pheno_straw[, names(pheno_straw) != "IDD"]
names(pheno_straw) <- tolower(names(pheno_straw))
pheno.straw <- pheno_straw
save(pheno.straw, file = "data/pheno_straw.rda", compress = "xz")

# STRAW: Strawberry genomic relationship matrix (570 x 570) ---------------
gmat_straw <- read.csv(file.path(path, "STRAW/Gmatrix570.csv"),
                       row.names = 1, check.names = FALSE)
gmat_straw <- as.matrix(gmat_straw)
gmat.straw <- gmat_straw
save(gmat.straw, file = "data/gmat_straw.rda", compress = "xz")

# STRAW: Strawberry pedigree -----------------------------------------------
ped_straw <- read.csv(file.path(path, "STRAW/Pedigree_ck.csv"))
names(ped_straw) <- c("offspring", "parent_a", "parent_b", "data")
ped_straw$offspring <- as.factor(ped_straw$offspring)
ped_straw$parent_a  <- as.factor(ped_straw$parent_a)
ped_straw$parent_b  <- as.factor(ped_straw$parent_b)
ped.straw <- ped_straw
save(ped.straw, file = "data/ped_straw.rda", compress = "xz")

# VISION: Visual acuity - repeated measures within eye -------------------------
vision <- read.table(file.path(path, "VISION/VISION.TXT"),
                     header = TRUE, sep = "\t")
vision$ID <- as.factor(vision$ID)
vision$SUBJECT  <- as.factor(vision$SUBJECT)
vision$EYE      <- as.factor(vision$EYE)
vision$STRENGTH <- as.factor(vision$STRENGTH)
names(vision) <- tolower(names(vision))
#vision <- vision[, names(vision) != "id"]
save(vision, file = "data/vision.rda", compress = "xz")
