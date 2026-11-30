#' Sudden Infant Death Syndrome - Matched Case-Control Study
#'
#' @description
#' This dataset corresponds to interviews of parents who had a baby with
#' sudden infant death syndrome (SIDS), forming the case group. For the
#' control group, parents of two matched babies born immediately before and
#' after each case at the same hospital were also interviewed. Groups are
#' identified by \code{group} (A: control, B: case), and matched sets of
#' parents are uniquely identified by \code{set}. Due to participation issues,
#' some sets are incomplete. Several covariates were recorded: sex of the baby
#' (\code{sex}: 0 or 1), age of the baby at death in weeks (\code{age}), and
#' season at death (\code{season}: 1 = Winter, 2 = Spring/Autumn, 3 = Summer).
#' The response variable is a social deprivation score (\code{depcat}) ranging
#' from 1 to 7.
#'
#' @docType data
#'
#' @usage sids
#'
#' @format A \code{data.frame} with 454 rows and 7 columns:
#' \describe{
#'   \item{\code{id}}{Sequential observation identifier (factor).}
#'   \item{\code{set}}{Matched set identifier (factor).}
#'   \item{\code{group}}{Group membership: A = control, B = case (factor).}
#'   \item{\code{sex}}{Sex of the baby: 0 or 1 (factor).}
#'   \item{\code{age}}{Age of the baby at death in weeks (numeric).}
#'   \item{\code{season}}{Season at death: 1 = Winter, 2 = Spring/Autumn, 3 = Summer (factor).}
#'   \item{\code{depcat}}{Carstairs social deprivation score, ranging from 1 to 7 (factor).}
#' }
#'
#' @keywords datasets
#'
#' @examples
#' sids |> head()
#'
#' @name sids
#'
#' @references
#' Brown, H. and R. Prescott (2006). Applied Mixed Models in Medicine.
#' Second Edition. John Wiley & Sons Ltd, England.
NULL
