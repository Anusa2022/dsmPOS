#' Calculate 3-class Proportional Overlapping Scores (3cPOS)
#'
#' 3cPOS calculates the 3-class proportional overlapping scores of the given genes. This score measures
#' the overlap degree between gene expression values based on three class problems.
#' A lower score represents the ability of higher discriminative gene that classifies correctly target classes.
#'
#' @param es gene matrix that include number of genes in rows
#' @param y a vector of length N, number of samples, for samples'class labels
#' @param alpha the confidence level (e.g. 0.05)
#' @param class.stat if TRUE, then the function will return the mean and sd of each class in addition to the intervals
#'
#' @details For each gene, 3cPOS analyses the two-way and three-way overlapping degree of a gene to measure
#' the informative gene scores across three class problems. For the two-way overlapping degree,three pairs of three-class problems
#' are taken into account by three factors: the length of the two-way overlapping region, the number of two-way overlapping samples,
#' and the proportion of the two classes’ contribution to the two-way overlapping samples. For the three-way overlapping degree,
#' the length of overlapping regions involving all three class problems, the number of three-way overlapping samples,
#' and the ratio of each class’s contribution to the three-way overlapping samples are utilized to consider the overlap.
#'
#' @return A vector of length P, number of genes, for 3cPOS measures of all genes.
#'
#' @examples # Calculate 3cPOS for 10 genes
#' train<-repetition[[1]][[1]]$Train    # training set is performed to obtain informative genes
#' es <- train[1,]    # Gene 1
#' y  <- factor(train[18587,])    # target class
#' from_exp_to_intervals(es, y, alpha = 0.05)
#'
#'
#' # Calculate 3cPOS for 10 genes
#' @examples  L = 10    # assign number of genes
#' scores <- vector(length = L)    # create an empty vector of a certain length
#' for(i in 1:L){
#' es<-train[i,]
#' y<-factor(train[18587,])
#' Output<-from_exp_to_intervals(es, y,alpha = 0.05)
#' scores[i] <- Output
#' }
#' Gene<-1:L
#' mPOS<-cbind(Gene,scores)    # generate data with 2 columns; genes,and scores
#' mPOS[1:5,]    #show the multiple proportional overlapping scores for the first 5 genes
#' @export
from_exp_to_intervals <- function(es, y, alpha = 0.05, class.stat = FALSE){

  # setup the whole futures ...


  #cat('The class labels have been mapped as follows: \n')
  #message(paste0(levels(y), ' ==> ', 1:length(levels(y)), '\n'))

  y = factor(y, levels = levels(y), labels = 1:length(levels(y)))

  No.class = length(levels(y))
  #message(paste0('Calculating the core intervals for ', No.class, ' classes ...'))

  DT = tibble::tibble(es, y)
  # get mu, sd, min and max core interval
  Cls.int <- DT %>% dplyr::group_by(y) %>% dplyr::summarise(mu = mean(es),
                                                            sd = sd(es)*sqrt((length(es)-1)/length(es)),
                                                            Min = mu - qnorm(1 - alpha/2)*sd,
                                                            Max = mu + qnorm(1 - alpha/2)*sd)
  # core intervals
  Cls.int = Cls.int %>% dplyr::select(y, Min, Max) %>%
    pivot_wider(names_from = y, values_from = c(Min, Max))

  # if(class.stat){
  #   Cls.int = Cls.int %>%
  #     pivot_wider(names_from = y, values_from = (-y))
  # }


  ### !!!!!!!! To generalise:::: check the membership within intervals (TO DO: make this auto-generic for any number of classes)!!!!!
  Membership <- tibble::tibble(A1 = dplyr::between(es, Cls.int$Min_1, Cls.int$Max_1),
                               A2 = dplyr::between(es, Cls.int$Min_2, Cls.int$Max_2),
                               A3 = dplyr::between(es, Cls.int$Min_3, Cls.int$Max_3))

  Ov_fmask = Membership %>% dplyr::mutate(ov = A1 + A2 + A3,
                                          fmask = dplyr::case_when(ov == 0 ~ 0,
                                                                   ov == 1 ~ 1,
                                                                   ov == 2 ~ 0.5,
                                                                   ov == 3 ~ 0)) %>%
    select(ov, fmask)


  #### NEXT: To use the 'Ov' and the intervals::interval_intersection() function for calc. the POS score

  GroupC1<-filter(DT, y==1); GroupC2<-filter(DT, y==2);GroupC3<-filter(DT, y==3)
  length.non.outliers<-sum(between(GroupC1$es, Cls.int$Min_1, Cls.int$Max_1))+
    sum(between(GroupC2$es, Cls.int$Min_2, Cls.int$Max_2))+
    sum(between(GroupC3$es, Cls.int$Min_3, Cls.int$Max_3))

  # CI for three classes
  C1 <-intervals::Intervals(matrix(c(Cls.int$Min_1,Cls.int$Max_1),ncol = 2, byrow = TRUE),closed = c( TRUE, TRUE ))
  C2<- intervals::Intervals(matrix(c(Cls.int$Min_2,Cls.int$Max_2),ncol = 2, byrow = TRUE),closed = c( TRUE, TRUE ))
  C3<- intervals::Intervals(matrix(c(Cls.int$Min_3,Cls.int$Max_3),ncol = 2, byrow = TRUE),closed = c( TRUE, TRUE ))

  # 2-ways overlapping region
  C1C2<-intervals::interval_intersection(C1,C2) #Intervals between class 1 and 2
  Length_C1C2<-if(length(C1C2)==0){Length_C1C2<-0}else{
    IntsC1C2<-c(C1C2[[1]],C1C2[[2]])
    Length_C1C2<-IntsC1C2[2]-IntsC1C2[1]} #Length of class 1 and 2

  C1C3<-intervals::interval_intersection(C1,C3) #Intervals between class 1 and 3
  Length_C1C3<-if(length(C1C3)==0){Length_C1C3<-0}else{
    IntsC1C3<-c(C1C3[[1]],C1C3[[2]])
    Length_C1C3<-IntsC1C3[2]-IntsC1C3[1]} #Length of class 1 and 3

  C2C3<-intervals::interval_intersection(C2,C3) #Intervals between class 2 and 3
  Length_C2C3<-if(length(C2C3)==0){Length_C2C3<-0}else{
    IntsC2C3<-c(C2C3[[1]],C2C3[[2]])
    Length_C2C3<-IntsC2C3[2]-IntsC2C3[1]} #Length of class 2 and 3

  # 3-ways overlapping region
  C1C2C3<-intervals::interval_intersection(C1,C2,C3) #Intervals between class 1,2 and 3
  Length_C1C2C3<-if(length(C1C2C3)==0){Length_C1C2C3<-0}else{
    Overall<-c(C1C2C3[[1]],C1C2C3[[2]])
    Length_C1C2C3<-Overall[2]-Overall[1]} #Length of class 1,2 and 3

  # Total core intervals
  TotalCI<-c(min(Cls.int[1:3]),
             max(Cls.int[4:6]))
  Length.totalCL<-TotalCI[2]-TotalCI[1]

  # Number of samples; #Intervals between class 1 and 2 & non-outliers within a particular class
  V_1_C1C2<-if(Length_C1C2==0){V_1_C1C2<-0}else{sum(between(GroupC1$es, C1C2[[1]], C1C2[[2]]) & between(GroupC1$es, Cls.int$Min_1, Cls.int$Max_1))}
  V_2_C1C2<-if(Length_C1C2==0){V_2_C1C2<-0}else{sum(between(GroupC2$es, C1C2[[1]], C1C2[[2]]) & between(GroupC2$es, Cls.int$Min_2, Cls.int$Max_2))}
  V_1_2_C1C2<-V_1_C1C2+V_2_C1C2

  # Number of samples; #Intervals between class 1 and 3 & non-outliers within a particular class
  V_1_C1C3<-if(Length_C1C3==0){V_1_C1C3<-0}else{sum(between(GroupC1$es, C1C3[[1]], C1C3[[2]]) & between(GroupC1$es, Cls.int$Min_1, Cls.int$Max_1))}
  V_3_C1C3<-if(Length_C1C3==0){V_3_C1C3<-0}else{sum(between(GroupC3$es, C1C3[[1]], C1C3[[2]]) & between(GroupC3$es, Cls.int$Min_3, Cls.int$Max_3))}
  V_1_3_C1C3<-V_1_C1C3+V_3_C1C3

  # Number of samples; #Intervals between class 2 and 3 & non-outliers within a particular class
  V_2_C2C3<-if(Length_C2C3==0){V_2_C2C3<-0}else{sum(between(GroupC2$es, C2C3[[1]], C2C3[[2]]) & between(GroupC2$es, Cls.int$Min_2, Cls.int$Max_2))}
  V_3_C2C3<-if(Length_C2C3==0){V_3_C2C3<-0}else{sum(between(GroupC3$es, C2C3[[1]], C2C3[[2]]) & between(GroupC3$es, Cls.int$Min_3, Cls.int$Max_3))}
  V_2_3_C2C3<-V_2_C2C3+V_3_C2C3

  # Number of samples that fall within 3-ways overlaps
  V_1_C1C2C3<-if(Length_C1C2C3==0){V_1_C1C2C3<-0}else{sum(between(GroupC1$es, C1C2C3[[1]], C1C2C3[[2]]) & between(GroupC1$es, Cls.int$Min_1, Cls.int$Max_1))}
  V_2_C1C2C3<-if(Length_C1C2C3==0){V_2_C1C2C3<-0}else{sum(between(GroupC2$es, C1C2C3[[1]], C1C2C3[[2]]) & between(GroupC2$es, Cls.int$Min_2, Cls.int$Max_2))}
  V_3_C1C2C3<-if(Length_C1C2C3==0){V_3_C1C2C3<-0}else{sum(between(GroupC3$es, C1C2C3[[1]], C1C2C3[[2]]) & between(GroupC3$es, Cls.int$Min_3, Cls.int$Max_3))}
  V_1_2_3_C1C2C3<-V_1_C1C2C3+V_2_C1C2C3+V_3_C1C2C3

  # Avearge of two-ways overlapping regions
  Avg.two.ways.length<-sum(Length_C1C2,Length_C1C3,Length_C2C3)/No.class
  # is average of two-ways overlapping sample set
  Avg.two.ways.samples<-sum(V_1_2_C1C2,V_1_3_C1C3,V_2_3_C2C3)/No.class

  # Proportion of class m and n samples among two-ways overlapping samples
  # the proportion between class m and n where m < n
  delta1_delta2<-(V_1_C1C2/ V_1_2_C1C2)*(V_2_C1C2/V_1_2_C1C2)
  delta1_delta3<-(V_1_C1C3/V_1_3_C1C3)*(V_3_C1C3/V_1_3_C1C3)
  delta2_delta3<-(V_2_C2C3/V_2_3_C2C3)*(V_3_C2C3/V_2_3_C2C3)

  # Since there are some terms that 0/0, it results in NA
  # Replace NA with 0
  delta1_2<-ifelse(is.na(delta1_delta2), 0, delta1_delta2)
  delta1_3<-ifelse(is.na(delta1_delta3), 0, delta1_delta3)
  delta2_3<-ifelse(is.na(delta2_delta3), 0, delta2_delta3)

  Prop.Class_m_n<-delta1_2+delta1_3+delta2_3

  # Proportion of class c samples among overall overlapping samples
  # the proportion among 3 classes
  beta1<-V_1_C1C2C3/V_1_2_3_C1C2C3
  beta2<-V_2_C1C2C3/V_1_2_3_C1C2C3
  beta3<-V_3_C1C2C3/V_1_2_3_C1C2C3

  # Since there are some terms that 0/0, it results in NA
  # Replace NA with 0
  B1<-ifelse(is.na(beta1), 0, beta1)
  B2<-ifelse(is.na(beta2), 0, beta2)
  B3<-ifelse(is.na(beta3), 0, beta3)

  Prop.Class_c<-B1*B2* B3

  message(paste0('Calculating the mPOS scores'))

  # mPOS
  mPOS<-2*(Avg.two.ways.length/Length.totalCL)*(Avg.two.ways.samples/length.non.outliers)*Prop.Class_m_n+
    3*(Length_C1C2C3/Length.totalCL)*(V_1_2_3_C1C2C3/length.non.outliers)*Prop.Class_c

  return(mPOS)
}

