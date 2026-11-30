#' Barley Raw Phenotypic Data - Two Environments
#'
#' @description
#' This dataset contains raw phenotypic measurements of plant height
#' (\code{height}) from a barley (\emph{Hordeum vulgare}) trial conducted
#' across two environments (\code{site}). Lines (\code{lines}) were evaluated
#' in replicated designs (\code{rep}) with spatial layout recorded by
#' \code{column}, \code{row}, and pot number (\code{potno}). The data are
#' used alongside \code{geno.barley} and \code{gmat.barley} to illustrate
#' genomic-assisted mixed model analyses.
#'
#' @docType data
#'
#' @usage pheno.barley
#'
#' @format A \code{data.frame} with 4,695 rows and 8 columns:
#' \describe{
#'   \item{\code{id}}{Observation identifier (integer).}
#'   \item{\code{lines}}{Barley line name (factor).}
#'   \item{\code{site}}{Environment/site identifier (factor).}
#'   \item{\code{rep}}{Replicate within site (factor).}
#'   \item{\code{column}}{Column position in the field layout (integer).}
#'   \item{\code{row}}{Row position in the field layout (integer).}
#'   \item{\code{potno}}{Pot number identifier (factor).}
#'   \item{\code{height}}{Plant height in cm (numeric).}
#' }
#'
#' @keywords datasets
#'
#' @seealso \code{\link{barley.adj}}, \code{\link{geno.barley}}, \code{\link{gmat.barley}}
#'
#' @examples
#' pheno.barley |> head()
#'
#' @name pheno.barley
#'
#' @references
#' Oakey, H., Cullis, B., Thompson, R., Comadran, J., Halpin, C., and R. Waugh.
#' 2016. Genomic selection in multi-environment crop trials.
#' \emph{G3 Genes|Genomes|Genetics} 6:1313-1326
#' \doi{10.1534/g3.116.027524}
NULL
