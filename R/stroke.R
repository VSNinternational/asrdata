#' Stroke Hospitalisation Length of Stay - Meta-Analysis
#'
#' @description
#' This dataset corresponds to 9 independent trials (\code{study}, \code{source})
#' comparing the length of hospitalization stay (measured in days) for stroke
#' patients under two treatments: specialist care (SC) and routine/conventional
#' management (RM). For each study, the number of patients (\code{n.sc},
#' \code{n.rm}), mean length of stay (\code{mean.sc}, \code{mean.rm}), and
#' standard deviation (\code{sd.sc}, \code{sd.rm}) are provided for each
#' treatment arm. The data are used to illustrate meta-analytic mixed models.
#'
#' @docType data
#'
#' @usage stroke
#'
#' @format A \code{data.frame} with 9 rows and 8 columns:
#' \describe{
#'   \item{\code{study}}{Study number (integer).}
#'   \item{\code{source}}{Study name/location (factor).}
#'   \item{\code{n.sc}}{Number of patients in the specialist care arm (integer).}
#'   \item{\code{mean.sc}}{Mean length of stay (days) in the specialist care arm (numeric).}
#'   \item{\code{sd.sc}}{Standard deviation of length of stay in the specialist care arm (numeric).}
#'   \item{\code{n.rm}}{Number of patients in the routine management arm (integer).}
#'   \item{\code{mean.rm}}{Mean length of stay (days) in the routine management arm (numeric).}
#'   \item{\code{sd.rm}}{Standard deviation of length of stay in the routine management arm (numeric).}
#' }
#'
#' @keywords datasets
#'
#' @examples
#' stroke |> head()
#'
#' @name stroke
#'
#' @references
#' Normand, S.T. (1999). Meta-analysis: Formulating, evaluating, combining, and
#' reporting. Statistics in Medicine 18: 321-359.
NULL
