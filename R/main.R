# main.R

#' Encode DNA sequences into numeric feature matrices
#'
#' @description
#' This is kept for compatibility, but the current model does not use one-hot encoding.
#'
#' @param seqs A character vector of DNA sequences.
#' @return A placeholder matrix (not used by model)
#' @export
dna_encoding <- function(seqs) {
  matrix(0, nrow = length(seqs), ncol = 1)
}


#' Predict m6A probability for a single input
#'
#' @param input_df A data frame with the same features used to train the model.
#' @param model A fitted randomForest model loaded via readRDS().
#' @return Numeric probability (0–1)
#' @import randomForest
#' @importFrom stats predict
#' @export
#' @examples
#' model <- readRDS(system.file("extdata", "rf_fit.rds", package="m6APrediction"))
#' example_data <- data.frame(
#'   gc_content = 0.5,
#'   RNA_type = factor("mRNA", levels=c("mRNA","lncRNA")),
#'   RNA_region = factor("exon", levels=c("exon","intron")),
#'   exon_length = 200,
#'   distance_to_junction = 50,
#'   evolutionary_conservation = 0.8,
#'   nt_pos1 = "A", nt_pos2 = "T", nt_pos4 = "G", nt_pos5 = "A"
#' )
#' prediction_single(example_data, model)
prediction_single <- function(input_df, model) {
  p <- predict(model, input_df, type = "prob")
  as.numeric(p[, 2])
}


#' Predict m6A probabilities for multiple inputs
#'
#' @param input_df A data frame with the same features used to train the model.
#' @param model A fitted randomForest model loaded via readRDS().
#' @return Numeric vector of probabilities
#' @importFrom stats predict
#' @export
#' @examples
#' model <- readRDS(system.file("extdata", "rf_fit.rds", package="m6APrediction"))
#' example_data <- data.frame(
#'   gc_content = c(0.5,0.6),
#'   RNA_type = factor(c("mRNA","lncRNA"), levels=c("mRNA","lncRNA")),
#'   RNA_region = factor(c("exon","intron"), levels=c("exon","intron")),
#'   exon_length = c(200,150),
#'   distance_to_junction = c(50,20),
#'   evolutionary_conservation = c(0.8,0.6),
#'   nt_pos1 = c("A","G"),
#'   nt_pos2 = c("T","C"),
#'   nt_pos4 = c("G","T"),
#'   nt_pos5 = c("A","G")
#' )
#' prediction_multiple(example_data, model)
prediction_multiple <- function(input_df, model) {
  p <- predict(model, input_df, type = "prob")
  as.numeric(p[, 2])
}

