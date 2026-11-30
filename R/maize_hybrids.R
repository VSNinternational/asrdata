#' Maize Hybrid Root Morphology Trial
#'
#' @description
#' These RCBD experiments were conducted over two seasons in 2016 and 2017,
#' under greenhouse conditions, at the Allogamous Plant Breeding Laboratory,
#' "Luiz de Queiroz" College of Agriculture, University of São Paulo, Brazil
#' (Vidotti et al. 2019). The researchers used three replications per season and
#' two treatments (N stress for control, and N stress plus \emph{A. brasilense}
#' inoculation). The dataset presented here consists of adjusted means for one
#' of the two treatments. For each hybrid (\code{indiv}), it provides the
#' parental information (\code{dam} and \code{sire}) and the means for five
#' response variables: root dry mass (\code{rdm}), root volume (\code{rv}), root
#' average diameter (\code{rad}), specific root length (\code{srl}), and
#' specific root surface area (\code{srsa}).
#'
#' @docType data
#'
#' @usage maize.hybrids
#'
#' @format A \code{data.frame} with 118 rows and 8 columns:
#' \describe{
#'   \item{\code{indiv}}{Maize hybrid identifier; 118 hybrids (factor).}
#'   \item{\code{dam}}{Female parent of the hybrid (factor).}
#'   \item{\code{sire}}{Male parent of the hybrid (factor).}
#'   \item{\code{rdm}}{Adjusted mean root dry mass (numeric).}
#'   \item{\code{rv}}{Adjusted mean root volume (numeric).}
#'   \item{\code{rad}}{Adjusted mean root average diameter (numeric).}
#'   \item{\code{srl}}{Adjusted mean specific root length (numeric).}
#'   \item{\code{srsa}}{Adjusted mean specific root surface area (numeric).}
#' }
#'
#' @keywords datasets
#'
#' @examples
#' maize.hybrids |> head()
#'
#' @name maize.hybrids
#'
#' @references
#' Vidotti, M. S., F. I. Matias, F. C. Alves, P. Perez-Rodriguez,
#' G. A. Beltran, J. Burgueno, J. Crossa, and R. Fritsche-Neto. 2019.
#' Maize responsiveness to azospirillum brasilense: Insights into genetic
#' control, heterosis and genomic prediction. PloS one. 14(6):e0217571.
#'
NULL
