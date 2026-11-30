#' Biological Control Agent Effect on White Rot in Onions
#'
#' @description
#' This dataset originates from a study established to evaluate the effect of
#' onion variety (\code{variety}), fungicide application (\code{fungicide}),
#' and the use of a biological control agent (\code{bca}) on the incidence of
#' white rot. Plots (\code{dplot}) were arranged in blocks (\code{block}).
#' For each treatment combination, the number of diseased plants (\code{diseased})
#' out of the total number of emerged plants (\code{emerged}) was recorded,
#' yielding a binomial response. As the response follows a binomial distribution,
#' a generalised linear model (GLM) with a logit link is required.
#'
#' @docType data
#'
#' @usage bca
#'
#' @format A \code{data.frame} with 60 rows and 8 columns:
#' \describe{
#'   \item{\code{id}}{Plot identifier (factor).}
#'   \item{\code{block}}{Block identifier (factor).}
#'   \item{\code{dplot}}{Plot identifier within block (factor).}
#'   \item{\code{variety}}{Onion variety (factor).}
#'   \item{\code{fungicide}}{Fungicide application: Yes or No (factor).}
#'   \item{\code{bca}}{Biological control agent application: Yes or No (factor).}
#'   \item{\code{emerged}}{Total number of emerged plants per plot (integer).}
#'   \item{\code{diseased}}{Number of diseased plants per plot (integer).}
#' }
#'
#' @keywords datasets
#'
#' @examples
#' bca |> head()
#'
#' @name bca
#'
#' @references
#' Welham et al. 2014. Statistical Methods in Biology: Design and Analysis of
#' Experiments and Regression. Chapman and Hall/CRC.
NULL
