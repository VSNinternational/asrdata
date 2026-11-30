#' Strawberry Genomic Relationship Matrix
#'
#' @description
#' This matrix contains the genomic relationship matrix for 570 strawberry
#' (\emph{Fragaria x ananassa}) entries. Row and column names correspond to
#' entry identifiers (\code{EntryID}) matching \code{pheno.straw}. The matrix
#' is used in clonal genomic selection models alongside \code{pheno.straw} and
#' \code{ped.straw}.
#'
#' @docType data
#'
#' @usage gmat.straw
#'
#' @format matrix
#'
#' @keywords datasets
#'
#' @seealso \code{\link{pheno.straw}}, \code{\link{ped.straw}}
#'
#' @examples
#' gmat.straw[1:5, 1:5]
#'
#' @name gmat.straw
#'
#' @references
#' Feldmann, M.J., Pincot, D.D.A., Cole, G.S. \emph{et al.} (2024) Genetic gains
#' underpinning a little-known strawberry Green Revolution.
#' \emph{Nature Communications}, 15, 2468.
#' \doi{10.1038/s41467-024-46421-6}
NULL
