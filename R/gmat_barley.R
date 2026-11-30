#' Barley Blended Genomic Relationship Matrix
#'
#' @description
#' This matrix (470 rows x 470 columns) contains the blended genomic
#' relationship matrix (G_blend) for barley (\emph{Hordeum vulgare}) lines.
#' Blending combines the genomic relationship matrix derived from SNP markers
#' with the pedigree-based numerator relationship matrix to ensure positive
#' definiteness and compatibility with pedigree-based analyses. Row and column
#' names correspond to line identifiers matching \code{pheno.barley} and
#' \code{adj_barley}.
#'
#' @docType data
#'
#' @usage gmat.barley
#'
#' @format matrix
#'
#' @keywords datasets
#'
#' @seealso \code{\link{pheno.barley}}, \code{\link{barley.adj}}, \code{\link{geno.barley}}
#'
#' @examples
#' gmat.barley[1:5, 1:5]
#'
#' @name gmat.barley
#'
#' @references
#' Oakey, H., Cullis, B., Thompson, R., Comadran, J., Halpin, C., and R. Waugh.
#' 2016. Genomic selection in multi-environment crop trials.
#' \emph{G3 Genes|Genomes|Genetics} 6:1313-1326
#' \doi{10.1534/g3.116.027524}
NULL
