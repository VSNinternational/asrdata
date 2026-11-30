To report bugs and new features, please send a message to
*salvador.gezan@vsni.co.uk*

# ASRdata 0.0.5  - November 25th, 2026

##### Changes:

* Now requires R >= 4.1.0, as the examples use the native pipe `|>`.

* `geno.sealice` is now a `matrix`, consistent with the other `geno.*`
datasets.

* All data files are now compressed with `xz`, reducing the package size.

* Added tests covering all datasets.

* Added a vignette with a catalogue of all datasets (description, class and
dimensions).

##### Bug Fixes:

* `maize.hybrids`: removed the empty column `X`.

* `leafarea`: fixed the documented format (7 columns, including `id`).

* Removed the duplicated data file `besag.elbatan.rda` and the obsolete
`ASRdata.Rd` help file.

* Fixed dataset names in the 0.0.3 entry of this file.

# ASRdata 0.0.4  - June 4th, 2026

##### New Features:

* Added 8 new datasets: `alzheimer`, `archbold`, `atp`,
`durban`, `epilepsy`, `maize.hybrids`, `oats`, and `pressure`.

* `alzheimer`: Repeated-measures clinical trial of lecithin versus placebo in
the treatment of Alzheimer's disease (Der & Everitt, 2002).

* `archbold`: Split-split-plot trial of apple trees with different spacing,
rootstock, and cultivar over a 4-year period (Archbold *et al.*, 1987).

* `atp`: Repeated-measures experiment on the effect of preserving liquids on
the enzyme content of dog hearts (Payne *et al.*, 2022).

* `durban`: Row-column field experiment of 272 spring barley varieties
(Durban *et al.*, 2003).

* `epilepsy`: Clinical trial comparing an active treatment with placebo on the
number of epileptic seizures (Brown & Prescott, 2006).

* `maize.hybrids`: Adjusted means of five root-morphology traits for maize
hybrids under nitrogen stress (Vidotti *et al.*, 2019).

* `oats`: Classic split-plot experiment with oat varieties and nitrogen
fertilizer levels (Yates, 1935).

* `pressure`: Factorial experiment on the combination of drug, biofeedback,
and diet treatments for hypertension (Landau & Everitt, 2004).

# ASRdata 0.0.3  - June 1st, 2026

##### New Features:

* Added 27 new datasets:

* **Simple datasets:** `bca`, `selenium`, `grip`, `headache`, `lizard`,
`lung`, `lvet`, `stroke`, `multicenter`, `rcbddr`, `sids`, `sleepdep`,
`vision`, `psa`.

* **Multi-file datasets (phenotypic/genomic/pedigree):**
  - Alfalfa repeated harvests: `pheno.alfalfa.rep`.
  - Barley: `pheno.barley`, `barley.adj`, `geno.barley`, `gmat.barley`.
  - *Eucalyptus pellita*: `pheno.epelilla`, `geno.epelilla`, `ped.epelilla`.
  - Maize MET: `maize.met`, `maize.mtme`.
  - Strawberry: `pheno.straw`, `gmat.straw`, `ped.straw`.

* `bca`: Binomial disease incidence in a wheat trial with fungicide and
variety treatments.

* `selenium`: Selenium dose-response trial with binomial response.

* `grip`: Hand-grip strength crossover clinical trial with baseline
covariate and gender.

* `headache`: Headache pain scores from an unbalanced repeated measures trial.

* `lizard`: Side-blotched lizard morphological data with pedigree for animal
model heritability analyses.

* `lung`: Rat lung function measurements before and after treatment.

* `lvet`: Left ventricular ejection time from a crossover trial with
carry-over effects (Jones & Kenward, 2003).

* `stroke`: Summary statistics from a stroke rehabilitation meta-analysis
(9 studies).

* `multicenter`: Multi-center incomplete block clinical trial.

* `rcbddr`: Randomised complete block design with doctor and patient nested
random effects.

* `sids`: Matched case-control study of sudden infant death syndrome.

* `sleepdep`: Sleep deprivation reaction time data for random regression
models (Belenky *et al.*, 2003).

* `vision`: Visual acuity repeated measures with nested and crossed random
effects within eye.

* `psa`: Plant shoot area longitudinal phenotyping data for random regression
and genomic prediction (Campbell *et al.*, 2018).

* `pheno.alfalfa.rep`: Alfalfa repeated-harvest multi-environment trial for
genomic prediction of longitudinal traits (Filho *et al.*, 2023).

* `pheno.barley`, `barley.adj`, `geno.barley`, `gmat.barley`: Barley
phenotypic, adjusted means, SNP marker, and blended genomic relationship
matrix datasets.

* `pheno.epelilla`, `geno.epelilla`, `ped.epelilla`: *Eucalyptus
pellita* multi-site phenotypic, SNP marker, and pedigree datasets for
HBLUP analyses.

* `maize.met`, `maize.mtme`: Maize multi-environment trial in
wide and long (multi-trait) formats.

* `pheno.straw`, `gmat.straw`, `ped.straw`: Strawberry clonal trial
phenotypic, genomic relationship matrix, and pedigree datasets
(Pincot *et al.*, 2024).

# ASRdata 0.0.2  - November 4th

##### New Features:

* Package created with data from ASRgenomics, ASRtriala, and ASRgwas.

* Phenotypic and genomic data of rainbow trout added from
Rodríguez *et al.* (2019).

* Phenotypic and genomic data of Atlantic salmon challenged with sea lice
added from Tsai *et al.* (2017).
