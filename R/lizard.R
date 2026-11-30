#' Colour Inheritance in Tawny Dragon Lizards
#'
#' @description
#' This dataset contains information on 98 tawny dragon lizards comprising
#' 40 parents and 58 offspring, studied to evaluate the level of inheritance
#' of colour expression on their throats. The proportions of orange
#' (\code{p_orange}), yellow (\code{p_yellow}), and grey (\code{p_grey})
#' colouration were measured on each individual's throat. Additional
#' information on cohort (\code{cohort}), generation (\code{gen}), and sex
#' (\code{sex}) is available and relevant to the analysis. Pedigree
#' information — sire (\code{sire}) and dam (\code{dam}) — is available for
#' the 58 offspring individuals. The data are used to fit an Animal Model
#' incorporating pedigree to estimate the heritability of throat colour traits.
#'
#' @docType data
#'
#' @usage lizard
#'
#' @format A \code{data.frame} with 98 rows and 12 columns:
#' \describe{
#'   \item{\code{idsort}}{Sequential observation identifier (factor).}
#'   \item{\code{indiv}}{Individual identifier (factor).}
#'   \item{\code{dam}}{Dam (mother) identifier; 0 for founders (factor).}
#'   \item{\code{sire}}{Sire (father) identifier; 0 for founders (factor).}
#'   \item{\code{hatch_date}}{Hatch date of the individual (character).}
#'   \item{\code{cohort}}{Birth cohort identifier (factor).}
#'   \item{\code{gen}}{Generation number (factor).}
#'   \item{\code{sex}}{Sex of the individual: M or F (factor).}
#'   \item{\code{morph}}{Colour morph category (factor).}
#'   \item{\code{p_orange}}{Proportion of orange colouration on the throat (numeric).}
#'   \item{\code{p_yellow}}{Proportion of yellow colouration on the throat (numeric).}
#'   \item{\code{p_grey}}{Proportion of grey colouration on the throat (numeric).}
#' }
#'
#' @keywords datasets
#'
#' @examples
#' lizard |> head()
#'
#' @name lizard
#'
#' @references
#' Katrina, JR; McLean, CA; Kemp, DJ; Sturt-Fox, D. 2016. The genetic basis of
#' discrete and quantitative colour variation in the polymorphic lizard,
#' Ctenophorus decressi. \emph{BMC Evolutionary Biology} 16:179.
NULL
