#' Psychological Treatment Effect on Noise Sensitivity in Headache Sufferers
#'
#' @description
#' This dataset corresponds to an investigation into the effectiveness of
#' different kinds of psychological treatment on the sensitivity to noise of
#' headache sufferers. Out of a total of 44 observations (\code{id}), two groups
#' of 22 subjects were assessed separately according to the type of headache:
#' migraine (\code{type} = 1) or tension (\code{type} = 2). Within each group,
#' half of the patients were assigned to a placebo treatment (\code{trt} = P)
#' and the other half to an active treatment (\code{trt} = A).
#' Each subject rated their own noise sensitivity (\code{score}) on a scale
#' ranging from low to high sensitivity.
#'
#' @docType data
#'
#' @usage headache
#'
#' @format A \code{data.frame} with 44 rows and 4 columns:
#' \describe{
#'   \item{\code{id}}{Subject identifier (factor).}
#'   \item{\code{type}}{Type of headache: 1 = migraine, 2 = tension (factor).}
#'   \item{\code{trt}}{Treatment assigned: A = active, P = placebo (factor).}
#'   \item{\code{score}}{Self-rated noise sensitivity score (numeric).}
#' }
#'
#' @keywords datasets
#'
#' @examples
#' headache |> head()
#'
#' @name headache
#'
#' @references
#' Landau, S. and Everitt, B.S. (2004). A Handbook of Statistical Analyses using
#' SPSS. Chapman & Hall / CRC.
NULL
