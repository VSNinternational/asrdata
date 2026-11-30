#' Preserving liquids effects on dog hearts' enzyme content
#'
#' @description
#' Data from an experiment to study the effects of preserving liquids on the
#' enzyme content of dog hearts (Payne et al. 2022). There were 23 hearts
#' (\code{heart}) and 2 treatment factors (\code{A} and \code{B}), each at two
#' levels. Measurements were made as a percentage of total enzyme in the heart
#' (\code{ATP}), at 1 and 2 hourly intervals (\code{time}) during a 12-hour
#' period following initial preservation.
#'
#' @docType data
#'
#' @usage atp
#'
#' @format A \code{data.frame} with 230 rows and 5 columns:
#' \describe{
#'   \item{\code{heart}}{Dog heart identifier; 23 hearts (factor).}
#'   \item{\code{time}}{Time of measurement in hours (integer).}
#'   \item{\code{A}}{First treatment factor, at two levels (factor).}
#'   \item{\code{B}}{Second treatment factor, at two levels (factor).}
#'   \item{\code{ATP}}{Enzyme content measured as a percentage of total enzyme in the heart (numeric).}
#' }
#'
#' @keywords datasets
#'
#' @examples
#' atp |> head()
#'
#' @name atp
#'
#' @references
#' Payne, R., S. Welham, and S. Harding. 2022. A guide to REML in GenStat.
#' VSN International. 392 p.
#'
NULL
