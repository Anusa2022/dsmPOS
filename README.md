3cPOS
================
Anusa
2024-02-02

# 3-class Proportional Overlapping Scores (3cPOS)
[![DOI](https://zenodo.org/badge/github/751420932.svg)](https://doi.org/10.5281/zenodo.25620324)

## By \[Anusa Suwanwong\]

The `mPOS` is an R package containing data examples and helpful tools
for implementing a novel feature selection technique; 3-class Proportional Overlapping Scores (3cPOS).

- [Overview](#overview)
- [System Requirements](#system-requirements)
- [Installation Guide](#installation-guide)
- [Testing the Package](#testing-the-package)
- [License](#license)
- [Contact](#contact)
- [Issues](https://github.com/statcourses/dsEssex/issues)

# Overview

This R package provides a comprehensive suite of datasets and functions designed to 
implement the 3-class Proportional Overlapping Scores (3cPOS) methodology for feature selection. 
It includes benchmark datasets, notably Breast and Leukaemia, to demonstrate the identification of informative biomarkers. 
The core function, from_exp_to_intervals, computes 3cPOS values tailored for three-class classification problems, 
wherein lower scores signify superior discriminative power in distinguishing among target classes. 
Additionally, key utility functions—standardize, f_K_fold, and iteration—facilitate data normalization, 
k-fold cross-validation, and repeated experimental resampling, respectively.

# System Requirements

## Hardware requirements

Most common devices should have no trouble installing and using the
`mPOS` R package.

## Software requirements

The `mPOS` R package is supported for *Windows*, and *macOS*. The
package has been tested in R under the following systems: + macOS:
Moterey 10.14.6 (R 4.2.3) + Windows: 10 (R 3.6.3)

# Installation Guide

The `mPOS` R package includes a variety of *data examples*, and *R
package dependencies* that can facilitate selecting informative genes
without any restriction.

The easiest way to install the `mPOS` R package is by running the
following code lines into your R session:

``` r
# required only once per machine!
if(!require("devtools")) install.packages("devtools")
devtools::install_github("Anusa2022/dsmPOS")
```

## R Dependencies

This software requires `R (>= )`. It could be necessary for you to
install the most recent R version [from
here](https://cloud.r-project.org/) if your device does indeed have an
older version of R installed.

Installing the `mPOS` R package will automatically install the following
dependencies:

    base
    dplyr
    intervals
    stats
    tidyverse

# Implementing 3cPOS method

Get started with loading a few data sets by running the following:

``` r
# load the package into your R session
require(mPOS)

# load data of Breast cancer
data(Breast)

# display the first few rows of the data
head(Breast)

# display description of the data
help(Breast)

# re-scale expression values by standardization 
data(Breast)
Feature <-Breast[1:18586, ]
std_feature<-as.data.frame(apply(Feature,1,standardize))
std_genes<-t(std_feature)     # transpose the data frame
target<-factor(Breast[18587, ])

# calculate the 3-class proportional overlapping scores (3cPOS) for the first 10 genes
L = 10    # assign number of genes
scores <- vector(length = L)     # create an empty vector of a certain length
for(i in 1:L){
es<-std_genes[i,] # Features/Genes
y<-target    # target class
Output<-from_exp_to_intervals(es, y,alpha = 0.05)
scores[i] <- Output
}
Gene<-1:L
mPOS<-cbind(Gene,scores)     # provide results with 2 columns; genes,and scores
mPOS[1:5,]     #show 3cPOS scores for the first 5 genes
```

# Contact and Support

The 3cPOS algorithm was developed through a research collaboration at the University of Essex, United Kingdom.

For bug reports, feature requests, and technical questions regarding the implementation or use of the 3cPOS algorithm, please open an Issue in this GitHub repository.

For academic enquiries or further information about the methodology, please contact the authors:

- **Dr. Anusa Suwanwong** – anusa.s@pnu.ac.th
- **Dr. Osama Mahmoud** – O.Mahmoud@uea.ac.uk

We welcome feedback, suggestions, and research collaborations related to the application and further development of the 3cPOS algorithm.
