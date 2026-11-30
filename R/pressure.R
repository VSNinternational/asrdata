#' Combination of three types of treatments on hypertension
#'
#' @description
#' This dataset is associated with a study in which the effects of three types
#' of treatments for hypertension were investigated (Landau and Everitt 2004).
#' The three treatments correspond to a medication (\code{drug}; medication X,
#' Y, or Z), a psychological feedback (\code{biofeed}; present or absent), and a
#' diet (\code{diet}; given or not given). All 12 combinations of the three
#' treatments were included in a design. Seventy-two subjects suffering from
#' hypertension were recruited to the study, with 6 being randomly allocated to
#' each of the 12 treatment combinations. Blood pressure measurements were made
#' on each subject after treatments (\code{pressure}).
#'
#' @docType data
#'
#' @usage pressure
#'
#' @format A \code{data.frame} with 72 rows and 4 columns:
#' \describe{
#'   \item{\code{drug}}{Medication administered: X, Y or Z (factor).}
#'   \item{\code{biofeed}}{Psychological feedback treatment, present or absent (factor).}
#'   \item{\code{diet}}{Diet treatment, given or not given (factor).}
#'   \item{\code{pressure}}{Blood pressure measured on each subject after treatment (integer).}
#' }
#'
#' @keywords datasets
#'
#' @examples
#' pressure |> head()
#'
#' @name pressure
#'
#' @references
#' Landau, S., and B. S. Everitt. 2004. A handbook of statistical analyses using
#' SPSS. Chapman & Hall/CRC. 351 p.
#'
NULL
