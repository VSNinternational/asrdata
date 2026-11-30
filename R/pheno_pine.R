#' Phenotypic data for loblolly pine dataset
#'
#' Deregressed estimated breeding values (DEBV) for the trait diameter at breast
#' height (DBH) at 6 years of age from trees grown at site Nassau.
#' The dataset contains a total of 861 genotypes of loblolly pine
#' (\emph{Pinus taeda} L.).
#' Dataset obtained from supplementary material in Resende \emph{et al.} (2012).
#'
#' For more information refer to the original publication.
#'
#' @docType data
#'
#' @usage pheno.pine
#'
#' @format A \code{data.frame} with 861 rows and 4 columns:
#' \describe{
#'   \item{\code{Genotype}}{Genotype identifier (integer).}
#'   \item{\code{Mother}}{Mother identifier (integer).}
#'   \item{\code{Father}}{Father identifier (integer).}
#'   \item{\code{DBH_Adj}}{Deregressed estimated breeding value for diameter at breast height at 6 years (numeric).}
#' }
#'
#' @keywords datasets
#'
#' @seealso \code{\link{geno.pine655}}, \code{\link{geno.pine926}}, \code{\link{ped.pine}}
#'
#' @references
#' Resende M.F.R., Munoz P., Resende M.D.V., Garrick D.J., Fernando R.L.,
#' Davis J.M., Jokela E.J., Martin T.A., Peter G.F., and Kirst M. 2012.
#' Accuracy of genomic selection methods in a standard data set of
#' loblolly pine (\emph{Pinus taeda} L.).
#' \emph{Genetics} 190:1503-1510.
#' \doi{10.1534/genetics.111.137026}
#'
#' @examples
#' pheno.pine |> head()
#'
#' @name pheno.pine
NULL
