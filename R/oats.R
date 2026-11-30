#' Split-plot design of oats varieties
#'
#' @description
#' Yield of oats (\code{yield}) from a field experiment with 3 varieties
#' (\code{variety}) and 4 levels of nitrogen fertilizer (factor: \code{nitrogen};
#' numeric: \code{nrate}) (Yates 1935). The experiment followed a split-plot
#' design with 6 blocks (\code{block}) of 3 main plots (varieties; \code{wplot}),
#' each split into 4 sub-plots (nitrogen; \code{subplot}). In other words, each
#' block is separated into 3 plots and in each of these plots there is only one
#' variety; a plot corresponds to 4 individuals, which are all assigned a
#' different level of nitrogen. The dataset is available from the \code{asreml}
#' package (Gilmour et al. 1995).
#'
#' @docType data
#'
#' @usage oats
#'
#' @format A \code{data.frame} with 72 rows and 9 columns:
#' \describe{
#'   \item{\code{block}}{Block; 6 blocks (factor).}
#'   \item{\code{nitrogen}}{Nitrogen fertilizer level, with 4 levels (factor).}
#'   \item{\code{subplot}}{Sub-plot within the whole plot, to which a nitrogen level is assigned; 4 sub-plots (factor).}
#'   \item{\code{variety}}{Oat variety; 3 varieties (factor).}
#'   \item{\code{wplot}}{Whole (main) plot, to which a variety is assigned; 3 per block (factor).}
#'   \item{\code{yield}}{Yield of oats (integer).}
#'   \item{\code{column}}{Field column position of the plot (factor).}
#'   \item{\code{row}}{Field row position of the plot (factor).}
#'   \item{\code{nrate}}{Nitrogen fertilizer rate, as a numeric value (numeric).}
#' }
#'
#' @keywords datasets
#'
#' @examples
#' oats |> head()
#'
#' @name oats
#'
#' @references
#' Yates, F. 1935. Complex experiments. Supplement to the Journal of the Royal
#' Statistical Society. 2(2):181–247.
#'
NULL
