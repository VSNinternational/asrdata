#' Raw multi-environment phenotypic data for wheat dataset
#'
#' @description
#' Multi-environment trial data from the preliminary yield trial (PYT) of the
#' University of Nebraska winter wheat breeding program (2012-2015). Around 270
#' experimental lines, together with replicated check cultivars, were evaluated
#' in an augmented incomplete-block design grown as one or two replicates at
#' eight Nebraska locations. The response variable is grain yield, recorded in
#' bushels/acre. Dataset obtained from supplementary material in Belamkar
#' \emph{et al.} (2018).
#'
#' A few modifications were made to the original data: three locations without
#' phenotypic information were removed (Mead, Kansas, and Westbred); the check
#' variable (originally \code{Entryc}) was recoded into a binary indicator
#' separating test entries from check cultivars; and the variable \code{new}
#' was removed.
#'
#' @docType data
#'
#' @usage pheno.wheat
#'
#' @format A \code{data.frame} with 2700 rows and 8 columns:
#' \describe{
#'   \item{\code{location}}{Trial location (factor).}
#'   \item{\code{rep}}{Replicate within location (factor).}
#'   \item{\code{ibk}}{Incomplete block within replicate (factor).}
#'   \item{\code{check}}{Indicator (line or check entry) (factor).}
#'   \item{\code{gen}}{Genotype identifier (factor).}
#'   \item{\code{col}}{Field column position of the plot (factor).}
#'   \item{\code{row}}{Field row position of the plot (factor).}
#'   \item{\code{yield}}{Grain yield in bushels/acre (numeric).}
#' }
#'
#' @keywords datasets
#'
#' @seealso \code{\link{pheno.wheat.preds}}
#'
#' @references
#' Belamkar, V., Guttieri M.J., Hussain W., Jarquin D., El-basyoni I.,
#' \emph{et al.} (2018). Genomic selection in preliminary yield trials in a
#' winter wheat breeding program.
#' \emph{G3 Genes, Genomes, Genet.} 8(8):2735-2747.
#' \doi{10.1534/g3.118.200415}
#'
#' @examples
#' pheno.wheat |> head()
#'
#' @name pheno.wheat
NULL
