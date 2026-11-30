#' Phenotypic data for Atlantic salmon challenged with sea lice
#'
#' @description
#' Phenotypic data on 624 Atlantic salmon (\emph{Salmo salar}) postsmolts from a
#' commercial breeding program, comprising 59 nuclear families derived from 30
#' sires and 59 dams. At about one year posthatching the fish were challenged
#' with sea lice (\emph{Lepeophtheirus salmonis}) copepods; seven days later
#' (chalimus 1 stage) body weight and the number of attached lice were recorded.
#' Dataset obtained from supplementary material in Tsai \emph{et al.} (2017).
#'
#' @docType data
#'
#' @usage pheno.sealice
#'
#' @format A \code{data.frame} with 624 rows and 9 columns:
#' \describe{
#'   \item{\code{fishid}}{Individual fish identifier based on PIT-tagging (character).}
#'   \item{\code{family}}{Nuclear family (character).}
#'   \item{\code{sire}}{Sire (father) identifier (character).}
#'   \item{\code{dam}}{Dam (mother) identifier (character).}
#'   \item{\code{sex}}{Sex of the fish, coded as an integer (integer).}
#'   \item{\code{lice}}{Number of \emph{Lepeophtheirus salmonis} attached to the fish at 7 days post-challenge (integer).}
#'   \item{\code{weight}}{Body weight in grams at 7 days post-challenge (numeric).}
#'   \item{\code{length}}{Body length at 7 days post-challenge (numeric).}
#'   \item{\code{logeLD}}{Natural logarithm of lice density: the sea lice count transformed to correct for its positively skewed distribution, following Gjerde \emph{et al.} (2011) (numeric).}
#' }
#'
#' @keywords datasets
#'
#' @references
#' Tsai H.Y., Matika O., McKinnon Edwards S., Antolín–Sánchez R., Hamilton A.,
#' Guy D.R., Tinch A.E., Gharbi K., Stear M.J., Taggart J.B., Bron J.E.,
#' Hickey J.M., Houston R.D. 2017. Genotype imputation to improve the
#' cost-efficiency of genomic selection in farmed Atlantic salmon.
#' \emph{G3 Genes|Genomes|Genetics} 7:1377-1383.
#' \doi{10.1534/g3.117.040717}
#'
#' @examples
#' pheno.sealice |> head()
#'
#' @name pheno.sealice
NULL
