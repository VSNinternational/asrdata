#' Strawberry Clonal Trial - Phenotypic Data (Year 1)
#'
#' @description
#' This dataset contains phenotypic measurements from a strawberry
#' (\emph{Fragaria x ananassa}) clonal breeding trial in the first harvest
#' year (2017-18). Entries (\code{entryid}) are arranged in blocks
#' (\code{block}) and identified by their mother (\code{motherid}), father
#' (\code{fatherid}), and family (\code{famid}). Traits measured include
#' yield (\code{yield}), fruit count (\code{count}), and average fruit weight
#' (\code{weight}). The dataset is used alongside \code{gmat.straw} and
#' \code{ped.straw} for clonal genomic selection analyses.
#'
#' @docType data
#'
#' @usage pheno.straw
#'
#' @format A \code{data.frame} with 1,725 rows and 9 columns:
#' \describe{
#'   \item{\code{entryid}}{Entry/genotype identifier (factor).}
#'   \item{\code{block}}{Block identifier (factor).}
#'   \item{\code{yield}}{Fruit yield (numeric).}
#'   \item{\code{count}}{Fruit count per plant (numeric).}
#'   \item{\code{weight}}{Average fruit weight in g (numeric).}
#'   \item{\code{year}}{Harvest year (character).}
#'   \item{\code{motherid}}{Mother parent identifier (factor).}
#'   \item{\code{fatherid}}{Father parent identifier (factor).}
#'   \item{\code{famid}}{Family identifier (factor).}
#' }
#'
#' @keywords datasets
#'
#' @seealso \code{\link{gmat.straw}}, \code{\link{ped.straw}}
#'
#' @examples
#' pheno.straw |> head()
#'
#' @name pheno.straw
#'
#' @references
#' Feldmann, M.J., Pincot, D.D.A., Cole, G.S. \emph{et al.} (2024)
#' Genetic gains underpinning a little-known strawberry Green Revolution.
#' \emph{Nature Communications} 15, 2468.
#' \doi{10.1038/s41467-024-46421-6}
NULL
