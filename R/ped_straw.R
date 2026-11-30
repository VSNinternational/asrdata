#' Strawberry Pedigree
#'
#' @description
#' This dataset contains the pedigree for a strawberry (\emph{Fragaria x
#' ananassa}) breeding population. Each row represents an individual
#' (\code{offspring}) with its two parents (\code{parent_a}, \code{parent_b}).
#' The \code{data} column indicates whether phenotypic data are available for
#' that individual. Founder individuals have parents coded as 0. The pedigree
#' is used alongside \code{pheno.straw} and \code{gmat.straw} for pedigree-
#' and genomic-assisted selection models.
#'
#' @docType data
#'
#' @usage ped.straw
#'
#' @format A \code{data.frame} with 15,656 rows and 4 columns:
#' \describe{
#'   \item{\code{offspring}}{Individual identifier (factor).}
#'   \item{\code{parent_a}}{First parent identifier; 0 for founders (factor).}
#'   \item{\code{parent_b}}{Second parent identifier; 0 for founders (factor).}
#'   \item{\code{data}}{Indicator of whether phenotypic data are available: 0 or 1 (integer).}
#' }
#'
#' @keywords datasets
#'
#' @seealso \code{\link{pheno.straw}}, \code{\link{gmat.straw}}
#'
#' @examples
#' ped.straw |> head()
#'
#' @name ped.straw
#'
#' @references
#' Pincot \emph{et al.} (2024). Genetic architecture and genomic prediction
#' of fruit quality and yield traits in strawberry.
#' \emph{Nature Communications}, 15, 2477.
NULL
