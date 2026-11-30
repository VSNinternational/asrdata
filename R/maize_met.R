#' Maize Multi-Environment Trial - Wide Format
#'
#' @description
#' This dataset is a subset of the Texas AgriLife Corn Performance Trials
#' containing observations for 95 maize (\emph{Zea mays}) genotypes
#' (\code{gen}) evaluated across 4 environments (\code{loc}) in the same
#' year (2016), with replicated designs (\code{rep}). Three traits were
#' measured per plot: ear height (\code{earheight}), grain moisture at harvest
#' (\code{moisture}), and plant height (\code{plantheight}). Data are in wide
#' format with one row per plot. The long-format multi-trait version of this
#' dataset is available as \code{\link{maize.mtme}}.
#'
#' @docType data
#'
#' @usage maize.met
#'
#' @format A \code{data.frame} with 864 rows and 6 columns:
#' \describe{
#'   \item{\code{loc}}{Environment/location identifier (factor).}
#'   \item{\code{rep}}{Replicate within location (factor).}
#'   \item{\code{gen}}{Genotype identifier (factor).}
#'   \item{\code{earheight}}{Ear height in cm (numeric).}
#'   \item{\code{moisture}}{Grain moisture at harvest as a percentage (numeric).}
#'   \item{\code{plantheight}}{Plant height in cm (numeric).}
#' }
#'
#' @keywords datasets
#'
#' @seealso \code{\link{maize.mtme}}
#'
#' @examples
#' maize.met |> head()
#'
#' @name maize.met
#'
#' @references
#' Barrero, Ivan D. et al. (2013). A multi-environment trial analysis shows
#' slight grain yield improvement in Texas commercial maize.
#' \emph{Field Crops Research}, 149, Pages 167-176.
#' \doi{https://doi.org/10.1016/j.fcr.2013.04.017}
NULL
