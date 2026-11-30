#' Pedigree data for Atlantic salmon dataset
#'
#' Pedigree data of 1,481 Atlantic salmon samples.
#' Missing parental information coded as 0.
#' Dataset obtained from supplementary material in Robledo \emph{et al.} (2018).
#'
#' For more information refer to the original publication.
#'
#' @docType data
#'
#' @usage ped.salmon
#'
#' @format A \code{data.frame} with 1,481 rows and 3 columns:
#' \describe{
#'   \item{\code{ID}}{Individual identifier (factor).}
#'   \item{\code{Father_ID}}{Father identifier; 0 if missing (factor).}
#'   \item{\code{Mother_ID}}{Mother identifier; 0 if missing (factor).}
#' }
#'
#' @keywords datasets
#'
#' @seealso \code{\link{geno.salmon}}, \code{\link{pheno.salmon}}
#'
#' @references
#' Robledo D., Matika O., Hamilton A., and Houston R.D. 2018.
#' Genome-wide association and genomic selection for resistance
#' to amoebic gill disease in Atlantic salmon.
#' G3 Genes, Genomes, Genetics 8:1195-1203.
#'
#' @examples
#' ped.salmon |> head()
#'
#' @name ped.salmon
NULL
