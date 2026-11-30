#' Disease Resistance
#'
#' @description
#' This trial investigates the resistance of 12 varieties of a plant to a soil
#' borne disease. The trial was done in a glasshouse based on a randomized
#' complete block design (RCBD) with 10 blocks (\code{block}). Each of these
#' blocks consisted in 24 pots (\code{pot}), with a single plant per pot, which
#' had randomly assigned one of the 12 varieties (\code{variety}) and one of the
#' two types (\code{disease}) of soil: healthy (H) or infected (D). Therefore,
#' we have a 12 x 2 factorial experiment with the two treatment (\code{trt})
#' factors: disease and variety. In this study, the response variable
#' corresponds to total leaf area (\code{leafarea}) of each plant (in cm).
#'
#' @docType data
#'
#' @usage leafarea
#'
#' @format A \code{data.frame} with 240 rows and 7 columns:
#' \describe{
#'   \item{\code{id}}{Plot identifier (integer).}
#'   \item{\code{block}}{Block identifier (integer).}
#'   \item{\code{pot}}{Pot identifier within block (integer).}
#'   \item{\code{variety}}{Plant variety (character).}
#'   \item{\code{disease}}{Soil type: H = healthy, D = infected (character).}
#'   \item{\code{trt}}{Treatment combination of variety and disease (character).}
#'   \item{\code{leafarea}}{Total leaf area per plant in cm (numeric).}
#' }
#'
#' @keywords datasets
#'
#' @examples
#' leafarea |> head()
#'
#' @name leafarea
#'
NULL
