#' Row-column experiment of spring barley varieties
#'
#' @description
#' Spring barley variety trial of 272 varieties (\code{gen}) with 544
#' observations, grown at the Scottish Crop Research Institute in 1998
#' (Durban et al. 2003). The experiment followed a row-column design with 2
#' reps (\code{rep}), arranged as 16 rows (\code{row}) by 34 beds (\code{bed}).
#' The plot yields (\code{yield}) were converted to tonnes per hectare. This
#' dataset is available from the \code{agridat} package (Wright 2023).
#'
#' @docType data
#'
#' @usage durban
#'
#' @format A \code{data.frame} with 544 rows and 5 columns:
#' \describe{
#'   \item{\code{row}}{Row position in the field; 16 rows (factor).}
#'   \item{\code{bed}}{Bed (column) position in the field; 34 beds (factor).}
#'   \item{\code{rep}}{Replicate; 2 reps (factor).}
#'   \item{\code{gen}}{Spring barley variety; 272 varieties (factor).}
#'   \item{\code{yield}}{Plot yield, converted to tonnes per hectare (numeric).}
#' }
#'
#' @keywords datasets
#'
#' @examples
#' durban |> head()
#'
#' @name durban
#'
#' @references
#' Durban, M., C. A. Hackett, J. W. McNicol, A. C. Newton, W. T. Thomas, and
#' I. D. Currie. 2003. The practical use of semiparametric models in field trials.
#' Journal of Agricultural, Biological, and Environmental Statistics. 8(1):48–66.
#'
NULL
