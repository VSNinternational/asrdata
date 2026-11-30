#' Rat pup weight
#'
#' @description
#' This dataset contains the birth weights of pups (\code{weight}) from litters
#' (\code{litter}) born to female rats that received different doses of an
#' experimental compound. The treatments (\code{treatment}) corresponded to the
#' doses: high, low and control. The data consisted originally of 30 female
#' rats with litter sizes (\code{lsize}) that vary widely. The variable
#' \code{sex} identifies the corresponding sex of each pup.
#'
#' @docType data
#'
#' @usage ratpup
#'
#' @format A \code{data.frame} with 322 rows and 5 columns:
#' \describe{
#'   \item{\code{weight}}{Birth weight of the pup in grams (numeric).}
#'   \item{\code{sex}}{Sex of the pup: Male or Female (character).}
#'   \item{\code{litter}}{Litter identifier (integer).}
#'   \item{\code{lsize}}{Litter size (integer).}
#'   \item{\code{treatment}}{Treatment dose received by the dam: Control, Low, or High (character).}
#' }
#'
#' @keywords datasets
#'
#' @examples
#' ratpup |> head()
#'
#' @name ratpup
#'
#' @references
#' Pinheiro & Bates (2000, p.424). Mixed Effects Models in S and S-plus.
NULL
