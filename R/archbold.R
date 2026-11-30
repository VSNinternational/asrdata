#' Split-split-plot design of two apple cultivars
#'
#' @description
#' Split-split-plot experiment of apple trees with different spacing
#' (\code{spacing}), rootstock (\code{stock}), and cultivars (\code{gen}). The
#' yield (\code{yield}) of apple in kg/tree was recorded over a 4-year period.
#' The design of the experiment included 5 blocks (\code{rep}) of 3 rows
#' (\code{row}). In each rep there were 3 different tree spacings (note that in
#' several instances one type of spacing spanned across 2 rows). For each
#' spacing level there were 4 types of rootstock, and finally, each type of
#' rootstock had 2 different varieties (Archbold et al. 1987).
#'
#' @docType data
#'
#' @usage archbold
#'
#' @format A \code{data.frame} with 120 rows and 8 columns:
#' \describe{
#'   \item{\code{rep}}{Block; 5 blocks (factor).}
#'   \item{\code{row}}{Orchard row, with 3 rows per block (integer).}
#'   \item{\code{pos}}{Position within the row (integer).}
#'   \item{\code{spacing}}{Tree spacing, the whole-plot treatment with 3 levels (factor).}
#'   \item{\code{stock}}{Rootstock, the sub-plot treatment with 4 levels (factor).}
#'   \item{\code{gen}}{Cultivar (variety), the sub-sub-plot treatment with 2 levels (factor).}
#'   \item{\code{yield}}{Apple yield in kg/tree, recorded over a 4-year period (numeric).}
#'   \item{\code{trt}}{Treatment combination of spacing, rootstock and cultivar (factor).}
#' }
#'
#' @keywords datasets
#'
#' @examples
#' archbold |> head()
#'
#' @name archbold
#'
#' @references
#' Archbold, D., G. Brown, and P. Cornelius. 1987.
#' Rootstock and in-row spacing effects on growth and yield of spur-type
#' “delicious” and “golden delicious” apple.
#' \emph{Journal of the American Society for Horticultural Science.} 112(2):219–222.
#' \doi{10.21273/JASHS.112.2.219}
#'
NULL
