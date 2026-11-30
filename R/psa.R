#' Plant Shoot Area - Random Regression Longitudinal Data
#'
#' @description
#' This dataset contains plant projected shoot area (PSA) measurements (\code{psa})
#' from a large-scale high-throughput phenotyping experiment. Rice accessions
#' (\code{nsftv_id}) were evaluated across three experiments (\code{exp}) with
#' replicates (\code{rep}) and measured at multiple time points (\code{time}).
#' The \code{plant_id} identifies each individual plant. The data are used to
#' illustrate random regression and longitudinal mixed models for genomic
#' prediction of dynamic traits.
#'
#' @docType data
#'
#' @usage psa
#'
#' @format A \code{data.frame} with 24,180 rows and 6 columns:
#' \describe{
#'   \item{\code{plant_id}}{Individual plant identifier (integer).}
#'   \item{\code{nsftv_id}}{Rice accession identifier (factor).}
#'   \item{\code{exp}}{Experiment identifier: E1, E2, or E3 (factor).}
#'   \item{\code{rep}}{Replicate within experiment (factor).}
#'   \item{\code{time}}{Time point of measurement (integer).}
#'   \item{\code{psa}}{Plant projected shoot area in pixels (numeric).}
#' }
#'
#' @keywords datasets
#'
#' @examples
#' psa |> head()
#'
#' @name psa
#'
#' @references
#' Campbell \emph{et al.} (2018). Utilizing random regression models for
#' genomic prediction of a longitudinal trait derived from high-throughput
#' phenotyping. \emph{Plant Direct}, 2, e00080.
#' \doi{10.1002/pld3.80}
NULL
