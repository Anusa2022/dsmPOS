#' Repetitions
#'
#' The function "Iteration" is used to generate repetitions.
#'
#' @param my_data data that consists of genes and target classes
#' @param folds number of folds
#' @param numRep number of repetitions
#'
#' @return It returns the data set for training and testing based on predetermined repetition.
#'
#' @examples repetition<-Iteration(my_data,folds=5, numRep=10)
#'
#' @export
Iteration<-function(my_data,folds,numRep){
  list_Iteration<-list()
  for (r in 1:numRep){
    iteration = f_K_fold(my_data, folds, seed = r)
    list_Iteration[[r]]<-iteration
  }
  return(list_Iteration)
}

