#' Oxide layers on silicon wafers
#'
#' @description
#' In this dataset, the measurements correspond to thickness (\code{thick}) of
#' the oxide layer on silicon wafers. The wafers (\code{wafer}) were randomly
#' selected from eight different lots (\code{lot}), each having 25 wafers in
#' total. After the layer of oxide was deposited, the layer’s thickness was
#' assessed at 3 randomly selected sites (\code{site}) within each wafer.
#' In addition, two different sources (\code{source}) of material are available
#' and can be compared statistically.
#'
#' @docType data
#'
#' @usage semicond
#'
#' @format A \code{data.frame} with 72 rows and 5 columns:
#' \describe{
#'   \item{\code{source}}{Source of material: 1 or 2 (integer).}
#'   \item{\code{lot}}{Lot identifier (integer).}
#'   \item{\code{wafer}}{Wafer identifier within lot (integer).}
#'   \item{\code{site}}{Measurement site within wafer: 1, 2, or 3 (integer).}
#'   \item{\code{thick}}{Oxide layer thickness in Angstroms (integer).}
#' }
#'
#' @keywords datasets
#'
#' @examples
#' semicond |> head()
#'
#' @name semicond
#'
#' @references
#' Littell et al. (2006, p.81). SAS for Linear Mixed Models, 2nd Edition.
NULL
