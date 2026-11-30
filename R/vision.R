#' Visual Acuity - Response Time Under Different Lens Powers
#'
#' @description
#' This dataset originates from a study that evaluated the response times of
#' volunteers when a light was flashed into each eye through lenses of
#' different powers. Each of the 7 subjects (\code{subject}) had their left
#' and right eye (\code{eye}) measured once for each of four lens powers
#' (\code{strength}: 6/6, 6/18, 6/36, and 6/60). The response variable
#' (\code{resp}) corresponds to response time measured in milliseconds.
#' The variable \code{meas} identifies the measurement number within each
#' eye-strength combination.
#'
#' @docType data
#'
#' @usage vision
#'
#' @format A \code{data.frame} with 56 rows and 6 columns:
#' \describe{
#'   \item{\code{id}}{Sequential observation identifier (factor).}
#'   \item{\code{subject}}{Subject identifier (factor).}
#'   \item{\code{eye}}{Eye measured: L = left, R = right (factor).}
#'   \item{\code{meas}}{Measurement number within eye and lens strength (integer).}
#'   \item{\code{strength}}{Lens power: 6/6, 6/18, 6/36, or 6/60 (factor).}
#'   \item{\code{resp}}{Response time in milliseconds (numeric).}
#' }
#'
#' @keywords datasets
#'
#' @examples
#' vision |> head()
#'
#' @name vision
#'
#' @references
#' Der, G. and Everitt, B.S. (2002). A Handbook of Statistical Analyses using
#' SAS. Chapman & Hall / CRC.
NULL
