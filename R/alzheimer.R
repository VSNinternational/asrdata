#' Use of lecithin in the treatment of Alzheimer's disease
#'
#' @description
#' The data arise from an investigation of the use of lecithin in the treatment
#' of Alzheimer's disease (Der and Everitt 2002). Patients (\code{id}) suffering
#' from Alzheimer's disease were randomly allocated to receive either lecithin
#' or placebo (\code{trt}) for a 6-month period. A cognitive test score
#' (\code{score}), giving the number of words recalled from a previously given
#' standard list, was recorded monthly for 5 months (visit).
#'
#' @docType data
#'
#' @usage alzheimer
#'
#' @format A \code{data.frame} with 235 rows and 4 columns:
#' \describe{
#'   \item{\code{trt}}{Treatment received, lecithin or placebo (factor).}
#'   \item{\code{id}}{Patient identifier (factor).}
#'   \item{\code{visit}}{Monthly assessment occasion, from month 1 to month 5 (factor).}
#'   \item{\code{score}}{Cognitive test score: number of words recalled from a previously given standard list (integer).}
#' }
#'
#' @keywords datasets
#'
#' @examples
#' alzheimer |> head()
#'
#' @name alzheimer
#'
#' @references
#' Der, G., and B. S. Everitt. 2002.
#' A handbook of statistical analyses using SAS. Chapman & Hall/CRC. 392 p.
#'
NULL
