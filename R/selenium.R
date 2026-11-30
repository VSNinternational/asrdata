#' Selenium Toxicity Dose-Response in Flies
#'
#' @description
#' This dataset originates from a study on flies performed to compare the
#' toxicity of four different forms of the trace element selenium. Selenium
#' can be used for pest control as it repels insects, reduces their growth,
#' or causes toxic effects, while also having positive effects on plant
#' growth. The four selenium forms evaluated (\code{type}) are: T1) selenate,
#' T2) selenite, T3) selenomethionine, and T4) selenocysteine. Each form was
#' tested across an array of concentrations (\code{conc}) on groups of
#' approximately 150 flies. The variables \code{ns} and \code{nd} record the
#' total number of flies per group and the number showing a mortality response,
#' respectively.
#'
#' @docType data
#'
#' @usage selenium
#'
#' @format A \code{data.frame} with 25 rows and 4 columns:
#' \describe{
#'   \item{\code{type}}{Selenium form: T1 = selenate, T2 = selenite, T3 = selenomethionine, T4 = selenocysteine (factor).}
#'   \item{\code{conc}}{Selenium concentration applied (integer).}
#'   \item{\code{ns}}{Total number of flies per group (integer).}
#'   \item{\code{nd}}{Number of deaths observed per group (integer).}
#' }
#'
#' @keywords datasets
#'
#' @examples
#' selenium |> head()
#'
#' @name selenium
#'
#' @references
#' Jeske et. al. (2016). Testing for the equality of EC50 values in the presence
#' of unequal slopes with application to toxicity of selenium types.
#' Journal of Agricultural, Biological and Environmental Statistics 14(4): 469-483
NULL
