#' Eucalyptus pellita Pedigree
#'
#' @description
#' This dataset contains the pedigree for a \emph{Eucalyptus pellita}
#' population. Each row represents an individual (\code{indid}) with its
#' female parent (\code{femalid}) and male parent (\code{maleid}), family
#' identifier (\code{famid}), and individual type (\code{type}: Parent or
#' Offspring). Founder individuals have parents coded as 0. The pedigree is
#' used alongside \code{pheno.epelilla} and \code{geno.epelilla} to build
#' the numerator relationship matrix and for HBLUP analyses.
#'
#' @docType data
#'
#' @usage ped.epelilla
#'
#' @format A \code{data.frame} with 9,731 rows and 5 columns:
#' \describe{
#'   \item{\code{indid}}{Individual identifier (factor).}
#'   \item{\code{femalid}}{Female parent identifier; 0 for founders (factor).}
#'   \item{\code{maleid}}{Male parent identifier; 0 for founders (factor).}
#'   \item{\code{famid}}{Family identifier (factor).}
#'   \item{\code{type}}{Individual type: Parent or Offspring (factor).}
#' }
#'
#' @keywords datasets
#'
#' @seealso \code{\link{pheno.epelilla}}, \code{\link{geno.epelilla}}
#'
#' @examples
#' ped.epelilla |> head()
#'
#' @name ped.epelilla
#'
#' @references
#' Saravanan Thavamanikumar, Roger J Arnold, Jianzhong Luo, Bala R Thumma,
#' Genomic Studies Reveal Substantial Dominant Effects and Improved Genomic
#' Predictions in an Open-Pollinated Breeding Population of Eucalyptus pellita,
#' \emph{G3 Genes|Genomes|Genetics}, Volume 10, Issue 10, 1 October 2020, Pages 3751–3763,
#' \doi{https://doi.org/10.1534/g3.120.401601}
NULL
