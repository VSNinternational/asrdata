#' Alfalfa Multiharvest Trial - Phenotypic Data
#'
#' @description
#' This dataset contains dry matter yield (DMY, kg ha\eqn{^{-1}}; \code{dmy})
#' from a multiharvest alfalfa (\emph{Medicago sativa} L.) breeding trial
#' conducted at the UF/IFAS Plant Science Research and Education Unit (PSREU)
#' in Citra, FL, USA (29°24'16'' N, 82°10'17'' W). The population consisted of
#' 177 half-sib and full-sib families (\code{family}) derived from crosses
#' between parental lines from 33 populations selected for high DMY and
#' persistence. Six male parents adapted to Florida conditions were used, and
#' 27 female parents were selected. Phenotypic data were collected across
#' 11 consecutive harvests (\code{harvest}) from April 2018 to March 2019.
#'
#' The experiment was laid out as a partially replicated row-and-column design
#' with three control cultivars ("Bulldog 805", "Florida 99", and
#' "UF_AlfPers_2015"). Each plot (\code{plot}) was identified by its row
#' (\code{row}) and column (\code{column}) position, genotype (\code{gen}),
#' family (\code{family}), and a plot presence indicator (\code{pres}). Each
#' plot consisted of 20 seedlings per family planted in two rows
#' (1.82 x 0.12 m). The variable \code{time} records the cumulative time
#' (days) from the start of the experiment to each harvest cut.
#'
#' The data are used to illustrate genomic prediction models incorporating
#' genotype-by-harvest interaction (G×H) and enviromics information to predict
#' DMY adaptability and persistence across multiharvest alfalfa breeding
#' trials under four cross-validation scenarios.
#'
#' @docType data
#'
#' @usage pheno.alfalfa.rep
#'
#' @format A \code{data.frame} with 4,928 rows and 10 columns:
#' \describe{
#'   \item{\code{idd}}{Observation identifier (integer).}
#'   \item{\code{harvest}}{Harvest number: 1 to 11 (factor).}
#'   \item{\code{row}}{Row position in the field layout (integer).}
#'   \item{\code{column}}{Column position in the field layout (integer).}
#'   \item{\code{pres}}{Plot presence indicator: 1 = present, 0 = absent (factor).}
#'   \item{\code{family}}{Family identifier (factor).}
#'   \item{\code{gen}}{Genotype identifier (factor).}
#'   \item{\code{plot}}{Plot identifier (factor).}
#'   \item{\code{time}}{Cumulative time in days from the start of the experiment to each harvest (numeric).}
#'   \item{\code{dmy}}{Dry matter yield in kg ha\eqn{^{-1}} (numeric).}
#' }
#'
#' @keywords datasets
#'
#' @examples
#' pheno.alfalfa.rep |> head()
#'
#' @name pheno.alfalfa.rep
#'
#' @references
#' Filho \emph{et al.} (2023). Genomic prediction for complex traits across
#' multiples harvests in alfalfa (\emph{Medicago sativa} L.) is enhanced by
#' enviromics. \emph{The Plant Genome}, 16, e20306.
#' \doi{https://doi.org/10.1002/tpg2.20306}
#'
#' Acharya, J. P., Lopez, Y., Gouveia, B. T., De Bem Oliveira, I., Resende,
#' M. F. R., Muñoz, P. R., & Rios, E. F. (2020). Breeding alfalfa
#' (\emph{Medicago sativa} L.) adapted to subtropical agroecosystems.
#' \emph{Agronomy}, 10, 742.
#' \doi{https://doi.org/10.3390/agronomy10050742}
NULL
