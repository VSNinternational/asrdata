#' Phenotypic data for apple dataset
#'
#' @description
#' Phenotypic data on 247 clonally replicated apple clones (\emph{i.e.},
#' genotypes) of \emph{Malus} \eqn{\times} \emph{domestica} drawn from 17
#' full-sib families. Each clone was scored for six fruit quality traits
#' (weight, greasiness, firmness, crispness, juiciness and flavour intensity)
#' at two New Zealand sites, Hawke's Bay (HB) and Motueka (MOT). Dataset
#' obtained from supplementary material in Kumar \emph{et al.} (2015).
#'
#' @docType data
#'
#' @usage pheno.apple
#'
#' @format A \code{data.frame} with 247 rows and 17 columns. The first columns
#' identify each clone and its pedigree; the remaining columns hold six fruit
#' quality traits measured at Hawke's Bay (\code{_HB}) and Motueka (\code{_MOT}):
#' \describe{
#'   \item{\code{IDSORT}}{Sorting/record identifier (integer).}
#'   \item{\code{INDIV}}{Apple clone (genotype) identifier (character).}
#'   \item{\code{Family}}{Full-sib family (character).}
#'   \item{\code{Mother}}{Female parent (character).}
#'   \item{\code{Father}}{Male parent (character).}
#'   \item{\code{WT_HB}}{Average individual fruit weight at Hawke's Bay, in g.}
#'   \item{\code{GRE_HB}}{Greasiness at Hawke's Bay (score 0-9).}
#'   \item{\code{FF_HB}}{Flesh firmness at Hawke's Bay, in kg/cm^2.}
#'   \item{\code{CRI_HB}}{Crispness at Hawke's Bay (score 0-9).}
#'   \item{\code{JUI_HB}}{Juiciness at Hawke's Bay (score 0-9).}
#'   \item{\code{FIN_HB}}{Flavour intensity at Hawke's Bay (score 0-9).}
#'   \item{\code{WT_MOT}}{Average individual fruit weight at Motueka, in g.}
#'   \item{\code{GRE_MOT}}{Greasiness at Motueka (score 0-9).}
#'   \item{\code{FF_MOT}}{Flesh firmness at Motueka, in kg/cm^2.}
#'   \item{\code{CRI_MOT}}{Crispness at Motueka (score 0-9).}
#'   \item{\code{JUI_MOT}}{Juiciness at Motueka (score 0-9).}
#'   \item{\code{FIN_MOT}}{Flavour intensity at Motueka (score 0-9).}
#' }
#'
#' @keywords datasets
#'
#' @seealso \code{\link{geno.apple}}
#'
#' @references
#' Kumar S., Molloy C., Muñoz P., Daetwyler H., Chagné D., and Volz R. 2015.
#' Genome-enabled estimates of additive and nonadditive genetic variances and
#' prediction of apple phenotypes across environments. G3 Genes, Genomes,
#' Genetics 5:2711–2718.
#'
#' @examples
#' pheno.apple |> head()
#'
#' @name pheno.apple
NULL
