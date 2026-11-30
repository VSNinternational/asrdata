#' Phenotypic data for rainbow trout dataset
#'
#' @description
#' Phenotypic data on 749 rainbow trout (\emph{Oncorhynchus mykiss}) from 58
#' full-sib families of the 2014 year-class of a Chilean breeding population.
#' The fish were subjected to an experimental challenge with infectious
#' pancreatic necrosis virus (IPNV) and mortality was recorded daily until day
#' 63. Resistance is summarised as time to death and as binary survival,
#' together with body measurements taken at tagging. Dataset obtained from
#' supplementary material in Rodríguez \emph{et al.} (2019).
#'
#' @docType data
#'
#' @usage pheno.trout
#'
#' @format A \code{data.frame} with 749 rows and 11 columns:
#' \describe{
#'   \item{\code{ID}}{Individual fish identifier (factor).}
#'   \item{\code{sex}}{Sex of the fish, coded numerically (numeric).}
#'   \item{\code{animal_grp}}{Animal group code (integer).}
#'   \item{\code{contemp_grp}}{Contemporary group (integer).}
#'   \item{\code{tag_wgt_age}}{Age in days at tagging (integer).}
#'   \item{\code{tag_wgt}}{Body weight in grams at tagging (numeric).}
#'   \item{\code{tag_length}}{Body length at tagging (numeric).}
#'   \item{\code{ipn_mortality}}{Binary survival after the IPNV challenge: 1 = died, 0 = survived (integer).}
#'   \item{\code{ipn_time_resist}}{Time to death in days following the IPNV challenge (integer).}
#'   \item{\code{end_wgt}}{Body weight recorded at the end of the challenge (integer).}
#'   \item{\code{family}}{Full-sib family identifier; 58 families (factor).}
#' }
#'
#' @keywords datasets
#'
#' @seealso \code{\link{geno.trout}}
#'
#' @references
#' Rodríguez F.H., Flores-Mara R., Yoshida G.M., Barría A., Jedlicki A.M.,
#' Lhorente J.P., Reyes-López F., Yáñez J.M. 2019. Genome-Wide Association
#' Analysis for resistance to infectious pancreatic necrosis virus identifies
#' candidate genes involved in viral replication and immune response in rainbow
#' trout (\emph{Oncorhynchus mykiss}). G3 (Bethesda) 9(9):2897-2904.
#' \doi{10.1534/g3.119.400463}
#'
#' @examples
#' pheno.trout |> head()
#'
#' @name pheno.trout
NULL
