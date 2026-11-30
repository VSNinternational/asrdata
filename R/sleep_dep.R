#' Sleep Deprivation in Long-Distance Truck Drivers - Reaction Time
#'
#' @description
#' This dataset originates from a longitudinal study evaluating the effect of
#' sleep deprivation over time on long-distance truck drivers. The average
#' reaction time (ms; \code{reaction}) was measured on each of the 9 days of
#' the study (\code{day}). Drivers were assigned to groups restricted to a
#' limited amount of sleep per night; this dataset contains only the 18
#' drivers (\code{subject}) restricted to 3 hours of sleep per night.
#'
#' @docType data
#'
#' @usage sleepdep
#'
#' @format A \code{data.frame} with 180 rows and 3 columns:
#' \describe{
#'   \item{\code{subject}}{Driver identifier (factor).}
#'   \item{\code{day}}{Day of the study: 0--9 (factor).}
#'   \item{\code{reaction}}{Average reaction time in milliseconds (numeric).}
#' }
#'
#' @keywords datasets
#'
#' @examples
#' sleepdep |> head()
#'
#' @name sleepdep
#'
#' @references
#' Belenky \emph{et al.} (2003). Patterns of performance degradation and
#' restoration during sleep restriction and subsequent recovery: a sleep
#' dose-response study. \emph{Journal of Sleep Research}, 12, 1--12.
NULL
