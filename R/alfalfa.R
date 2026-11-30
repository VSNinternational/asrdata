#' Alfalfa Experiment
#'
#' @description
#' This experiment was established to compare 12 alfalfa (labeled A-L) varieties (\code{variety}).
#' A total of 6 plots (\code{block}) per variety were established arranged in a RCB design.
#' The response variable (\code{resp}) corresponds to yield (tons/acre) at harvest time.
#'
#' @docType data
#'
#' @usage alfalfa
#'
#' @format A \code{data.frame} with 72 rows and 4 columns:
#' \describe{
#'   \item{\code{id}}{Plot identifier (integer).}
#'   \item{\code{variety}}{Alfalfa variety label: A to L (character).}
#'   \item{\code{block}}{Block identifier (integer).}
#'   \item{\code{resp}}{Yield in tons/acre (numeric).}
#' }
#'
#' @keywords datasets
#'
#' @examples
#' alfalfa |> head()
#'
#' @name alfalfa
#'
NULL
