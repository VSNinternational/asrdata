#' Lung Capacity in Rats Exposed to Ozone
#'
#' @description
#' This dataset originates from a study motivated by evidence that moderate
#' exposure to ozone increases lung capacity in long distance runners. A total
#' of 12 rats (\code{rat}) were exposed to ozone at 2 parts per million over
#' a period of 30 days. Lung capacity (ml; \code{resp}) was measured for each
#' subject at the beginning of the study and after 30 days of exposure
#' (\code{time}: Before and After). As each rat contributes two measurements,
#' observations are not independent and this dependency must be accounted for
#' in the model.
#'
#' @docType data
#'
#' @usage lung
#'
#' @format A \code{data.frame} with 24 rows and 4 columns:
#' \describe{
#'   \item{\code{idsort}}{Sequential observation identifier (factor).}
#'   \item{\code{rat}}{Rat identifier (factor).}
#'   \item{\code{time}}{Measurement time point: Before or After ozone exposure (factor).}
#'   \item{\code{resp}}{Lung capacity in ml (numeric).}
#' }
#'
#' @keywords datasets
#'
#' @examples
#' lung |> head()
#'
#' @name lung
#'
#' @references
#' McClave, J.T. and Sincich, T. (2012). Statistics,12th Edition. Prentice Hall.
#' Upper Saddle River, NJ.
NULL
