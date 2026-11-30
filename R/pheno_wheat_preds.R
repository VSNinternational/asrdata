#' Combined spatial single-site model predictions (and weights)
#' for wheat dataset
#'
#' @description
#' This corresponds to the collected genotype predictions (and their weights)
#' from the 8 locations based on the single-trial analyses using the function
#' \link[ASRtriala]{select.single} run for each trial with all 640 models from
#' \link[ASRtriala]{model.setup} data frame that selected the \emph{best}
#' models based on the criteria \code{h2.vc}. The \emph{best} models were
#' later fitted using \link[ASRtriala]{fit.single} with \code{fix.vc = TRUE} to
#' obtain final predicted values (adjusted means) and their weights.
#' Dataset obtained from supplementary material in
#' Belamkar \emph{et al.} (2018).
#'
#' For more information refer to the original publication.
#'
#' @docType data
#'
#' @usage pheno.wheat.preds
#'
#' @format A \code{data.frame} with 2184 rows and 7 columns:
#' \describe{
#'   \item{\code{location}}{Trial location (factor).}
#'   \item{\code{check}}{Indicator line or check entry (factor).}
#'   \item{\code{gen}}{Genotype identifier (factor).}
#'   \item{\code{predicted.value}}{Predicted adjusted mean (BLUE) of grain yield in bushels/acre (numeric).}
#'   \item{\code{std.error}}{Standard error of the predicted value (numeric).}
#'   \item{\code{status}}{Estimability status of the prediction (character).}
#'   \item{\code{weight}}{Weight associated with each adjusted mean (numeric).}
#' }
#'
#' @keywords datasets
#'
#' @examples
#' pheno.wheat.preds |> head()
#'
#' @name pheno.wheat.preds
#'
#' @seealso \code{\link{pheno.wheat}}
#'
#' @references
#' Belamkar, V., Guttieri M.J., Hussain W., Jarquin D., El-basyoni I.,
#' \emph{et al.} (2018). Genomic selection in preliminary yield trials in a
#' winter wheat breeding program.
#' \emph{G3 Genes, Genomes, Genet.} 8(8):2735-2747.
#' \doi{10.1534/g3.118.200415}
NULL
