#' Treatment vs. placebo on the number of epileptic seizures
#'
#' @description
#' This dataset is from a clinical trial that was investigating the effect of a
#' new treatment for epilepsy (\code{trt}; active treatment and placebo)
#' involving 59 patients (\code{patient}). The number of epileptic seizures was
#' counted over an 8-week period prior to treatment as baseline (\code{base}),
#' and then following the treatment (\code{seizure}) over four 2-week periods
#' (\code{time}). A logarithmic transformation (\code{lbase}) was performed over
#' the baseline data (Brown and Prescott 2006).
#'
#' @docType data
#'
#' @usage epilepsy
#'
#' @format A \code{data.frame} with 236 rows and 6 columns:
#' \describe{
#'   \item{\code{patient}}{Patient identifier; 59 patients (factor).}
#'   \item{\code{time}}{Two-week period following treatment, from 1 to 4 (factor).}
#'   \item{\code{trt}}{Treatment received, active treatment or placebo (factor).}
#'   \item{\code{seizure}}{Number of epileptic seizures counted in the 2-week period following treatment (integer).}
#'   \item{\code{base}}{Baseline number of epileptic seizures counted over the 8-week period prior to treatment (integer).}
#'   \item{\code{lbase}}{Logarithmic transformation of the baseline seizure count (numeric).}
#' }
#'
#' @keywords datasets
#'
#' @examples
#' epilepsy |> head()
#'
#' @name epilepsy
#'
#' @references
#' Brown, H., and R. Prescott. 2006. Applied mixed models in medicine.
#' John Wiley & Sons. 476 p.
#'
NULL
