#' Grip Strength in Rheumatoid Arthritis Patients
#'
#' @description
#' This dataset originates from a randomised double-blind trial evaluating
#' grip strength (mmHg; \code{grip}) in patients with rheumatoid arthritis
#' under two treatments of interest (\code{trt}: T1 and T2). The dataset
#' contains 67 subjects (\code{subject}), each with up to four visits
#' (\code{period}): one baseline visit at the start of the study
#' (\code{baseline}) and three visits during the treatment period. The data
#' are unbalanced as some patients were not assessed at all visits.
#'
#' Grip strength is expected to be higher in males than females, so gender
#' (\code{gender}) is included as a covariate. The interaction between
#' treatment and gender is of interest to examine whether treatment differences
#' vary by gender.
#'
#' @docType data
#'
#' @usage grip
#'
#' @format A \code{data.frame} with 201 rows and 7 columns:
#' \describe{
#'   \item{\code{id}}{Sequential observation identifier (factor).}
#'   \item{\code{subject}}{Patient identifier (factor).}
#'   \item{\code{baseline}}{Pre-trial baseline grip strength measurement (integer).}
#'   \item{\code{trt}}{Treatment assigned: T1 or T2 (factor).}
#'   \item{\code{gender}}{Sex of the patient: M or F (factor).}
#'   \item{\code{period}}{Visit period: 1 = baseline, 2--4 = treatment visits (factor).}
#'   \item{\code{grip}}{Grip strength measurement in mmHg (integer).}
#' }
#'
#' @keywords datasets
#'
#' @examples
#' grip |> head()
#'
#' @name grip
#'
#' @references
#' Littell, R.C., et al. SAS for Mixed Models. 2nd Edition. 2006.
#' SAS Institute. Cary, NC.
NULL
