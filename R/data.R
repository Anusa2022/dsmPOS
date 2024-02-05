#' Breast Cancer Data Set.
#'
#'Gene expression data for breast cancer classification across three class problems: 129B6/FVB; Balb/C; and FVB.
#'The breast data set consist of 41 tissue samples (5 129B6/FVB, 7 Balb/C, and 29 FVB). Each sample is described by 18,586 genes.
#'
#' @name Breast
#' @usage data(Breast)
#' @docType data
#' @format A data frame with 18,587 rows and 41 columns represents gene expression data
#' which the last row indicates target classes. In addition, each class consists of a
#' single value c which is 1, 2, or 3
#' @source https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE23938
#' @examples data(Breast)
#' @examples head(Breast)
"Breast"
NULL

#' Leukaemia Data Set
#'
#'Gene expression data for leukaemia classification across three class problems: bone marrow; lymph node; and peripheral blood.
#'The prostate data set contains of 62 tissue samples (19 bone marrow , 17 lymph node, and 26 peripheral blood). Each sample is measured over 54,675 genes.
#'
#'
#' @name Leukaemia
#' @usage data(Leukaemia)
#' @docType data
#' @format A data frame with 54,675 rows and 62 columns represents gene expression data
#' which the last row indicates target classes. In addition, each class consists of  a
#' single value c which is 1, 2, or 3
#' @source https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE21029
#' @examples data(Leukaemia)
#' @examples head(Leukaemia)
"Leukaemia"
NULL
