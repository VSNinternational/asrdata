#' Eucalyptus pellita Phenotypic Data - Multi-Site Trial
#'
#' @description
#' This dataset contains phenotypic measurements from a \emph{Eucalyptus
#' pellita} multi-site clonal trial. Trees (\code{genid}) are identified by
#' their DNA identifier (\code{dnaid}), family (\code{famid}), female parent
#' (\code{femaleid}), and male parent (\code{maleid}). Each tree is located
#' within a site (\code{site}), replicate (\code{rep}), and plot (\code{plot})
#' at a given row (\code{row}) position. Traits measured include diameter at
#' breast height (\code{dbha}), kraft pulp yield (\code{kpya}), tree height
#' (\code{hta}), and stem volume (\code{vola}). The data are used alongside
#' \code{geno.epelilla} and \code{ped.epelilla} for genomic prediction and
#' HBLUP analyses.
#'
#' @docType data
#'
#' @usage pheno.epelilla
#'
#' @format A \code{data.frame} with 9,352 rows and 14 columns:
#' \describe{
#'   \item{\code{genid}}{Genotype identifier (factor).}
#'   \item{\code{dnaid}}{DNA sample identifier (factor).}
#'   \item{\code{site}}{Trial site identifier (factor).}
#'   \item{\code{rep}}{Replicate within site (factor).}
#'   \item{\code{plot}}{Plot identifier (factor).}
#'   \item{\code{row}}{Row position within plot (integer).}
#'   \item{\code{tree}}{Tree number within plot (integer).}
#'   \item{\code{famid}}{Family identifier (factor).}
#'   \item{\code{femaleid}}{Female parent identifier (factor).}
#'   \item{\code{maleid}}{Male parent identifier (factor).}
#'   \item{\code{dbha}}{Diameter at breast height in cm (numeric).}
#'   \item{\code{kpya}}{Kraft pulp yield as a percentage (numeric).}
#'   \item{\code{hta}}{Tree height in m (numeric).}
#'   \item{\code{vola}}{Stem volume in m\eqn{^3} (numeric).}
#' }
#'
#' @keywords datasets
#'
#' @seealso \code{\link{geno.epelilla}}, \code{\link{ped.epelilla}}
#'
#' @examples
#' pheno.epelilla |> head()
#'
#' @name pheno.epelilla
#'
#' @references
#' Saravanan Thavamanikumar, Roger J Arnold, Jianzhong Luo, Bala R Thumma,
#' Genomic Studies Reveal Substantial Dominant Effects and Improved Genomic
#' Predictions in an Open-Pollinated Breeding Population of Eucalyptus pellita,
#' \emph{G3 Genes|Genomes|Genetics}, Volume 10, Issue 10, 1 October 2020, Pages 3751–3763,
#' \doi{https://doi.org/10.1534/g3.120.401601}
NULL
