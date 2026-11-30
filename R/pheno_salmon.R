#' Phenotypic data for Atlantic salmon dataset
#'
#' Phenotypic data on 1,481 Atlantic salmon individuals.
#' All fish were phenotyped for mean gill score (mean of the left
#' gill and right gill scores) and amoebic load (qPCR values using
#' \emph{Neoparamoeba perurans} specific primers, amplified from one of the
#' gills). Dataset obtained from supplementary material in Robledo \emph{et al.}
#' (2018).
#'
#' For more information refer to the original publication.
#'
#' @docType data
#'
#' @usage pheno.salmon
#'
#' @format A \code{data.frame} with 1,481 rows and 3 columns:
#' \describe{
#'   \item{\code{ID}}{Individual identifier (factor).}
#'   \item{\code{mean_gill_score}}{Mean gill score (mean of left and right gill scores; numeric).}
#'   \item{\code{amoebic_load}}{Amoebic load measured as qPCR value (numeric).}
#' }
#'
#' @keywords datasets
#'
#' @seealso \code{\link{geno.salmon}}, \code{\link{ped.salmon}}
#'
#' @references
#' Robledo D., Matika O., Hamilton A., and Houston R.D. 2018.
#' Genome-wide association and genomic selection for resistance
#' to amoebic gill disease in Atlantic salmon.
#' \emph{G3 Genes|Genomes|Genetics} 8:1195-1203.
#'
#' @examples
#' pheno.salmon |> head()
#'
#' @name pheno.salmon
NULL
