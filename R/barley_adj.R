#' Barley Adjusted Means - Two Environments
#'
#' @description
#' This dataset contains adjusted means for plant height in barley
#' (\emph{Hordeum vulgare}) across two growing seasons (2010 and 2011).
#' For each line (\code{lines}), the adjusted means (\code{hadj10},
#' \code{hadj11}) and their associated standard errors of prediction
#' (\code{sem_pred10}, \code{sem_pred11}) are provided. These values were
#' derived from mixed model analyses of \code{pheno.barley} and are used
#' as inputs for genomic prediction models with \code{geno.barley} and
#' \code{gmat.barley}.
#'
#' @docType data
#'
#' @usage barley.adj
#'
#' @format A \code{data.frame} with 478 rows and 5 columns:
#' \describe{
#'   \item{\code{lines}}{Barley line name (factor).}
#'   \item{\code{hadj10}}{Adjusted mean plant height in 2010 (numeric).}
#'   \item{\code{sem_pred10}}{Standard error of prediction for adjusted mean in 2010 (numeric).}
#'   \item{\code{hadj11}}{Adjusted mean plant height in 2011 (numeric).}
#'   \item{\code{sem_pred11}}{Standard error of prediction for adjusted mean in 2011 (numeric).}
#' }
#'
#' @keywords datasets
#'
#' @seealso \code{\link{pheno.barley}}, \code{\link{geno.barley}}, \code{\link{gmat.barley}}
#'
#' @examples
#' barley.adj |> head()
#'
#' @name barley.adj
#'
#' @references
#' Oakey, H., Cullis, B., Thompson, R., Comadran, J., Halpin, C., and R. Waugh.
#' 2016. Genomic selection in multi-environment crop trials.
#' \emph{G3 Genes|Genomes|Genetics} 6:1313-1326
#' \doi{10.1534/g3.116.027524}
NULL
