#' Maize Multi-Environment Trial - Long Format (Multi-Trait)
#'
#' @description
#' This dataset is a subset of the Texas AgriLife Corn Performance Trials
#' containing observations for 95 maize (\emph{Zea mays}) genotypes
#' (\code{gen}) evaluated across 4 environments (\code{loc}) in the same
#' year (2016), with replicated designs (\code{rep}). Three traits were
#' measured: ear height, grain moisture at harvest, and plant height. Data
#' are in long format with one row per plot-trait combination; the trait
#' identifier (\code{var}) indicates which trait corresponds to the response
#' value (\code{resp}). This format is used for multi-trait multi-environment
#' (MTME) mixed model analyses. The wide-format version is available as
#' \code{\link{maize.met}}.
#'
#' @docType data
#'
#' @usage maize.mtme
#'
#' @format A \code{data.frame} with 2,592 rows and 5 columns:
#' \describe{
#'   \item{\code{loc}}{Environment/location identifier (factor).}
#'   \item{\code{rep}}{Replicate within location (factor).}
#'   \item{\code{gen}}{Genotype identifier (factor).}
#'   \item{\code{resp}}{Trait observation value (numeric).}
#'   \item{\code{var}}{Trait identifier: earheight, moisture, or plantheight (factor).}
#' }
#'
#' @keywords datasets
#'
#' @seealso \code{\link{maize.met}}
#'
#' @examples
#' maize.mtme |> head()
#'
#' @name maize.mtme
#'
#' @references
#' Barrero, Ivan D. et al. (2013). A multi-environment trial analysis shows
#' slight grain yield improvement in Texas commercial maize.
#' \emph{Field Crops Research}, 149, Pages 167-176.
#' \doi{https://doi.org/10.1016/j.fcr.2013.04.017}
NULL
