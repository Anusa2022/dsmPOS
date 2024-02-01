#' Breast Cancer Data Set.
#'
#'Gene expression data for breast cancer classification across three class problems: 129B6/FVB; Balb/C; and FVB.
#'The breast data set consist of 41 tissue samples (5 129B6/FVB, 7 Balb/C, and 29 FVB). Each sample is described by 18,586 genes.
#'
#' @name BreastCancer
#' @usage data(BreastCancer)
#' @docType data
#' @format A data frame with 18,587 rows and 41 columns represents gene expression data
#' which the last row indicates target classes. In addition, each class consists of a
#' single value c which is 1, 2, or 3
#' @source https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE23938
#' @examples data(BreastCancer)
"BreastCancer"
NULL

#' Lung Cancer
#'
#'The lung dataset was taken from a collection of lung patient samples reported by Khadijah et.al., (2017).
#'This dataset often provides as a benchmark for microarray analysis methods. It consists of
#'gene expressions corresponding to Stage I, II, and III. The dataset consists of 66 samples: 36
#'samples of Stage I; 19 samples of Stage II; and 11 samples of Stage III. Each sample is measured over 54,675 genes.
#'
#' @name LungCancer
#' @usage data(LungCancer)
#' @docType data
#' @format A data frame with 54,675 rows and 66 columns represents gene expression data
#' which the last row indicates target classes. In addition, each class consists of a
#' single value c which is 1, 2, or 3
#' @source https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE102287
#' @examples data(LungCancer)
"LungCancer"
NULL

#' Prostate Cancer Data Set
#'
#'Gene expression data for prostate cancer classification within three class problems: tumor; biopsy; and ctrl.
#'The prostate data set contains of 154 tissue samples (109 tumor, 32 biopsy, and 13 Ctrl). Each sample is measured over 54,675 genes.
#'
#'
#' @name ProstateCancer
#' @usage data(ProstateCancer)
#' @docType data
#' @format A data frame with 54,675 rows and 154 columns represents gene expression data
#' which the last row indicates target classes. In addition, each class consists of  a
#' single value c which is 1, 2, or 3
#' @source https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE17951
#' @examples data(ProstateCancer)
"ProstateCancer"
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
"Leukaemia"
NULL

