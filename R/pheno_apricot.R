#' Raw phenotypic information for apricot dataset
#'
#' @description
#' The plant material consists of a F1 generation from a cross between cultivars
#' "Goldrich" and "Moniqui". The progeny is composed of 153 individuals
#' evaluated at the INRAE experimental field in southern France.
#' Only data for year 2006 is included here.
#'
#' Fruits were collected and divided into three homogenous (maturity) lots of
#' four fruits per genotype. Fruits were then measured for weight
#' (\code{F.Weight}), ground colour (\code{Hue.g}), ethylene (\code{Ethylene}),
#' refractive index (solid soluble content; \code{RI}), titratable acidity
#' (\code{TA}), glucose (\code{Glucose}), fructose (\code{Fructose}),
#' citric acid (\code{Citric.A.}), and malic acid (\code{Malic.A.}).
#'
#' For more information refer to the original publication.
#'
#' @docType data
#'
#' @usage pheno.apricot
#'
#' @format A \code{data.frame} with 474 rows and 13 columns:
#' \describe{
#'   \item{\code{Ind}}{Individual identifier (factor).}
#'   \item{\code{Years}}{Year identifier (factor).}
#'   \item{\code{Lots}}{Lot identifier (factor).}
#'   \item{\code{F.Weight}}{Fruit weight in grams (numeric).}
#'   \item{\code{Hue.g}}{Ground colour of the non-blushed side, expressed as
#'     Hue angle in the CIE 1976 L*a*b* colour space (numeric).}
#'   \item{\code{Ethylene}}{Ethylene production rate in nmol kg\eqn{^{-1}}
#'     h\eqn{^{-1}}, measured by gas chromatography (numeric).}
#'   \item{\code{RI}}{Refractive index (solid soluble content) in \eqn{^\circ}Brix
#'     (numeric).}
#'   \item{\code{TA}}{Titratable acidity in meq 100 g\eqn{^{-1}} fresh weight
#'     (numeric).}
#'   \item{\code{Glucose}}{Glucose content in g 100 g\eqn{^{-1}} fresh weight
#'     (numeric).}
#'   \item{\code{Fructose}}{Fructose content in g 100 g\eqn{^{-1}} fresh weight
#'     (numeric).}
#'   \item{\code{Citric.A.}}{Citric acid content in g 100 g\eqn{^{-1}} fresh
#'     weight (numeric).}
#'   \item{\code{Malic.A.}}{Malic acid content in g 100 g\eqn{^{-1}} fresh
#'     weight (numeric).}
#' }
#'
#' @keywords datasets
#'
#' @examples
#' pheno.apricot |> head()
#'
#' @name pheno.apricot
#'
#' @seealso \code{\link{geno.apricot}}
#'
#' @references Nsibi M., Gouble B., Bureau S., Flutre T., Sauvage C.,
#' Audergon J.M., Regnard J.L. 2020. Adoption and optimization of genomic
#' selection to sustain breeding for Apricot fruit quality.
#' \emph{G3 Genes, Genomes, Genet.} 10(12):4513-4529.
#' \doi{10.1534/g3.120.401452}
NULL
