#' Barley SNP Marker Matrix
#'
#' @description
#' This matrix contains SNP genotype data for 478 barley (\emph{Hordeum
#' vulgare}) lines across 3,490 markers, coded as 0, 1, or 2 (number of
#' copies of the reference allele). Row names correspond to line identifiers
#' matching \code{pheno.barley} and \code{adj_barley}. The data are used to
#' construct genomic relationship matrices and for genomic prediction analyses.
#'
#' @docType data
#'
#' @usage geno.barley
#'
#' @format matrix
#'
#' @keywords datasets
#'
#' @seealso \code{\link{pheno.barley}}, \code{\link{barley.adj}}, \code{\link{gmat.barley}}
#'
#' @examples
#' geno.barley[1:5, 1:5]
#'
#' @name geno.barley
#'
#' @references
#' Oakey, H., Cullis, B., Thompson, R., Comadran, J., Halpin, C., and R. Waugh.
#' 2016. Genomic selection in multi-environment crop trials.
#' \emph{G3 Genes|Genomes|Genetics} 6:1313-1326
#' \doi{10.1534/g3.116.027524}
NULL
