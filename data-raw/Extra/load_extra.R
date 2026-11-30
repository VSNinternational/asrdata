## Script to load datasets from data-raw/Extra/ and save as .rda in data/
## Run from the package root directory.

path <- "data-raw/Extra"

# alzheimer: Alzheimer clinical trial - repeated measures ----------------------
alzheimer <- read.table(file.path(path, "ALZHEIMER.txt"), header = TRUE)
alzheimer$trt   <- as.factor(alzheimer$trt)
alzheimer$id    <- as.factor(alzheimer$id)
alzheimer$visit <- as.factor(alzheimer$visit)
save(alzheimer, file = "data/alzheimer.rda", compress = "xz")

# archbold: Archbold apple spacing trial ---------------------------------
archbold <- read.table(file.path(path, "ARCHBOLD_APPLE.txt"),
                             header = TRUE, sep = "\t")
archbold$rep     <- as.factor(archbold$rep)
archbold$spacing <- as.factor(archbold$spacing)
archbold$stock   <- as.factor(archbold$stock)
archbold$gen     <- as.factor(archbold$gen)
archbold$trt     <- as.factor(archbold$trt)
save(archbold, file = "data/archbold.rda", compress = "xz")

# atp: ATP levels in rat hearts - repeated measures ----------------------------
atp <- read.table(file.path(path, "ATP.txt"), header = TRUE, sep = "\t")
atp$heart <- as.factor(atp$heart)
atp$A     <- as.factor(atp$A)
atp$B     <- as.factor(atp$B)
save(atp, file = "data/atp.rda", compress = "xz")

# durban: Durban row-column field trial ---------------------------------
durban <- read.table(file.path(path, "DURBAN_ROWCOL.txt"),
                            header = TRUE, sep = "\t")
durban$row <- as.factor(durban$row)
durban$bed <- as.factor(durban$bed)
durban$rep <- as.factor(durban$rep)
durban$gen <- as.factor(durban$gen)
save(durban, file = "data/durban.rda", compress = "xz")

# epilepsy: Epilepsy clinical trial - seizure counts ---------------------------
epilepsy <- read.table(file.path(path, "EPILEPSY.txt"), header = TRUE)
epilepsy$patient <- as.factor(epilepsy$patient)
epilepsy$time    <- as.factor(epilepsy$time)
epilepsy$trt     <- as.factor(epilepsy$trt)
save(epilepsy, file = "data/epilepsy.rda", compress = "xz")

# maize_hybrids: Maize hybrid root morphology trial ----------------------------
maize_hybrids <- read.table(file.path(path, "MAIZE_HYBRIDS.txt"),
                            header = TRUE, sep = "\t")
maize_hybrids$X     <- NULL  # empty column in the source file
maize_hybrids$indiv <- as.factor(maize_hybrids$indiv)
maize_hybrids$dam   <- as.factor(maize_hybrids$dam)
maize_hybrids$sire  <- as.factor(maize_hybrids$sire)
save(maize_hybrids, file = "data/maize_hybrids.rda", compress = "xz")

# oats: Oats nitrogen split-plot trial -----------------------------------------
oats <- read.table(file.path(path, "OATS.txt"), header = TRUE, sep = "\t")
oats$block    <- as.factor(oats$block)
oats$nitrogen <- as.factor(oats$nitrogen)
oats$subplot  <- as.factor(oats$subplot)
oats$variety  <- as.factor(oats$variety)
oats$wplot    <- as.factor(oats$wplot)
save(oats, file = "data/oats.rda", compress = "xz")

# pressure: Blood pressure - drug, biofeedback and diet factorial --------------
pressure <- read.table(file.path(path, "PRESSURE.txt"), header = TRUE)
pressure$drug    <- as.factor(pressure$drug)
pressure$biofeed <- as.factor(pressure$biofeed)
pressure$diet    <- as.factor(pressure$diet)
save(pressure, file = "data/pressure.rda", compress = "xz")

#------------------------------------------------------------------------------#
#TODO --------------------------------------------------------------------------
#------------------------------------------------------------------------------#
#
## assay: Biological assay - serial dilutions -----------------------------------
#assay <- read.table(file.path(path, "ASSAY.txt"), header = TRUE)
#assay$block  <- as.factor(assay$block)
#assay$sample <- as.factor(assay$sample)
#assay$dilut  <- as.factor(assay$dilut)
#save(assay, file = "data/assay.rda", compress = "xz")
#
## glucose: Glucose tolerance - repeated measures -------------------------------
#glucose <- read.table(file.path(path, "GLUCOSE.txt"), header = TRUE, sep = "\t")
#glucose$subject <- as.factor(glucose$subject)
#glucose$date    <- as.factor(glucose$date)
#save(glucose, file = "data/glucose.rda", compress = "xz")
#
## sales: Regional sales data - nested design -----------------------------------
#sales <- read.table(file.path(path, "SALES.txt"), header = TRUE)
#sales$region <- as.factor(sales$region)
#sales$dist   <- as.factor(sales$dist)
#save(sales, file = "data/sales.rda", compress = "xz")
#
## shf: Spring harvest field trial - row-column design --------------------------
#shf <- read.table(file.path(path, "SHF.txt"), header = TRUE, sep = "\t")
#shf$rep      <- as.factor(shf$rep)
#shf$rowblk   <- as.factor(shf$rowblk)
#shf$colblk   <- as.factor(shf$colblk)
#shf$row      <- as.factor(shf$row)
#shf$column   <- as.factor(shf$column)
#shf$variety  <- as.factor(shf$variety)
#save(shf, file = "data/shf.rda", compress = "xz")
#
## traffic: Traffic observation - nested random effects -------------------------
#traffic <- read.table(file.path(path, "TRAFFIC.txt"), header = TRUE)
#traffic$observer <- as.factor(traffic$observer)
#traffic$city     <- as.factor(traffic$city)
#traffic$type     <- as.factor(traffic$type)
#save(traffic, file = "data/traffic.rda", compress = "xz")
#
