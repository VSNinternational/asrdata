#' Multi-Center Clinical Trial - Randomised Complete Block Design
#'
#' @description
#' This dataset originates from a multi-center trial aimed at comparing
#' 4 treatments (\code{trt}: T1, T2, T3, and T4) applied to volunteer
#' patients across 9 centers (\code{location}). Within each center, treatments
#' were assigned following a randomised complete block design with 3 blocks
#' (\code{block}). The response variable (\code{resp}) records the outcome
#' measured for each patient. This corresponds to a multi-level model where
#' blocks and patients within blocks are nested within location.
#'
#' @docType data
#'
#' @usage multicenter
#'
#' @format A \code{data.frame} with 108 rows and 4 columns:
#' \describe{
#'   \item{\code{location}}{Center/location identifier (factor).}
#'   \item{\code{block}}{Block within location (factor).}
#'   \item{\code{trt}}{Treatment: T1, T2, T3, or T4 (factor).}
#'   \item{\code{resp}}{Response variable (numeric).}
#' }
#'
#' @keywords datasets
#'
#' @examples
#' multicenter |> head()
#'
#' @name multicenter
#'
#' @references
#' Littell, R.C., et al. SAS for Mixed Models. 2nd Edition. 2006.
#' SAS Institute. Cary, NC.
NULL
