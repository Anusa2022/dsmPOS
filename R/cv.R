#' Cross validation
#'
#' The function "f_K_fold" is used to generate k-fold cross validation. The data contains training,
#' and testing set that can be applied to train the model and validate performance, respectively.
#'
#' @param my_data data that consists of genes and target classes
#' @param folds number of fold
#' @param seed the random allocation to our data observations
#'
#' @return It returns the data set for training and testing based on the number of folds.
#'
#' @examples std_genes<-t(std_feature) # transpose the data frame
#' @examples target<-factor(Breast[18587, ])
#' @examples  my_data<-rbind(std_genes,target) # standardized data
#' @examples iteration <- f_K_fold(my_data, folds=5, seed = 1)
#'
#' @export
f_K_fold <- function(my_data, folds, seed){
  n = ncol(my_data)
  nobs_folds = ipred::kfoldcv(folds,n)
  # generate a cumulative sum for fold sizes preceded by 0 (to ease the test indexing)
  nobs_cum = c(0,cumsum(nobs_folds))
  set.seed(seed)
  # Assign random allocation to our data observations
  Rd <- sample(1:n, n)
  all_fold <- list()
  for(i in 1:folds){
    # we generate general rule for testing indexing from the random generation (Rd)
    test_ind <- Rd[(nobs_cum[i]+1) : nobs_cum[i+1]]
    # Define the test data
    test <- my_data[,test_ind]
    # Define the train data (by selection everything left after excluding the test data)
    train <- my_data[,-test_ind ]

    fold <- list(Test=test, Train=train)
    all_fold[[i]] <- fold
  }
  return(all_fold)
}
