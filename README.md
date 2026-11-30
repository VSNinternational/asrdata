# ASRdata <img src="man/figures/logo.png" align="right" height="40" alt="ASRdata logo" />

<!-- badges: start -->
[![R](https://img.shields.io/badge/R-%3E%3D%204.1.0-blue.svg)](https://www.r-project.org/)
[![GitHub release](https://img.shields.io/github/v/release/VSNinternational/asrdata?include_prereleases&sort=semver)](https://github.com/VSNinternational/asrdata/releases)
<!-- badges: end -->

**Datasets for the ASR package family**

## Description

`ASRdata` provides the datasets used in the examples, vignettes and tests of
the ASR package family (e.g. `ASRgenomics`, `ASRtriala` and `ASRgwas`). The
datasets have been collected from publications and present meaningful
structures to test phenotypic and genomic analyses. They include field trials,
clinical studies and genomic data (phenotypes, SNP markers, pedigrees and
relationship matrices).

## Installation

You can install `ASRdata` from [GitHub](https://github.com/) with:

``` r
# install.packages("remotes")
remotes::install_url("https://github.com/VSNinternational/asrdata/releases/latest/download/ASRdata_latest.tar.gz")
```

### Dependencies

`ASRdata` depends only on **R (>= 4.1.0)**.

## Loading the package

Once installed, load the package as usual:

``` r
library(ASRdata)
```

## Overview

`ASRdata` uses `LazyData`, which means the datasets are available once the
package is loaded. There is no need to call `data()` to access them. For
example, to see the first rows of the apple dataset:

``` r
pheno.apple |> head()
```

To list all available datasets:

``` r
data(package = "ASRdata")
```

Each dataset has its own help page describing its variables and source, for
example `?pheno.apple`.

## Citation

The datasets in `ASRdata` come from published studies. If you use one of them,
please cite the original publication listed in its help page.

## Contact

Maintained by the VSN International team. For questions, bug reports or feature requests,
please open an issue on GitHub or contact:

- **General support** — [support@vsni.co.uk](mailto:support@vsni.co.uk)

## License

`ASRdata` is released under the [MIT License](LICENSE.md).
Copyright © 2026 VSN International.
