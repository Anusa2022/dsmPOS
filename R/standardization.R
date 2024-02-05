#' Standardization
#'
#' Standardization is employed to transform the expression values based on z-score; mean and standard deviation, and
#' each gene has a mean of 0 and a standard deviation of 1.
#'
#' @param x Entire features
#' @examples data(Breast)
#' @examples Feature <-Breast[1:18586, ]
#' @examples std_feature<-as.data.frame(apply(Feature,1,standardize))
#' @export
standardize<-function(x){
  z<-(x-mean(x))/sd(x)
  return(z)
}
