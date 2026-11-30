#' Left Ventricular Ejection Time - Four-Period Crossover Trial
#'
#' @description
#' This dataset originates from a study involving 14 patients (\code{patient})
#' designed to assess the effect of four treatments on cardiac output, measured
#' by the left ventricular ejection time (LVET; \code{lvet}). The treatments
#' (\code{trt}) consisted of three drugs (A, C, and D) and a placebo (B).
#' Each treatment was administered for a 7-day period, followed by a 7-day
#' wash-out period, and the response was measured at the end of each treatment
#' period (\code{period}). The carry-over effect from the previous treatment
#' (\code{carry}) is also recorded.
#'
#' @docType data
#'
#' @usage lvet
#'
#' @format A \code{data.frame} with 56 rows and 6 columns:
#' \describe{
#'   \item{\code{id}}{Sequential observation identifier (factor).}
#'   \item{\code{patient}}{Patient identifier (factor).}
#'   \item{\code{period}}{Treatment period number (factor).}
#'   \item{\code{trt}}{Treatment administered: A, B (placebo), C, or D (factor).}
#'   \item{\code{lvet}}{Left ventricular ejection time in ms (numeric).}
#'   \item{\code{carry}}{Carry-over treatment from the previous period; 0 for first period (factor).}
#' }
#'
#' @keywords datasets
#'
#' @examples
#' lvet |> head()
#'
#' @name lvet
#'
#' @references
#' Brown, H. and R. Prescott (2006). Applied Mixed Models in Medicine.
#' Second Edition. John Wiley & Sons Ltd, England.
NULL
