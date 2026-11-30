#' Randomised Complete Block Design - Doctors as Blocks
#'
#' @description
#' This dataset contains responses (\code{response}) from a study evaluating
#' 3 treatments (\code{trt}: A, B, and C) across 14 doctors (\code{doctor}),
#' each with 3 patients (\code{patient}). Each doctor was assigned all 3
#' treatment levels randomly to their patients, making doctors the blocks in a
#' randomised complete block design (RCBD). Because doctors represent a sample
#' from a larger population, this factor is treated as a random effect in the
#' model.
#'
#' @docType data
#'
#' @usage rcbddr
#'
#' @format A \code{data.frame} with 42 rows and 4 columns:
#' \describe{
#'   \item{\code{doctor}}{Doctor identifier, used as block (factor).}
#'   \item{\code{patient}}{Patient identifier nested within doctor (factor).}
#'   \item{\code{trt}}{Treatment assigned: A, B, or C (factor).}
#'   \item{\code{response}}{Response variable (numeric).}
#' }
#'
#' @keywords datasets
#'
#' @examples
#' rcbddr |> head()
#'
#' @name rcbddr
#'
#' @references
#' NCSS. 2019. Statistical Software, NCSS, LLC. Kaysville, Utah, USA.
NULL
