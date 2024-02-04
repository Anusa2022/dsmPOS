mPOS
================
Anusa
2024-02-02

# Multiple Overlapping Scores (mPOS)

## By \[Anusa Suwanwong\]

The `mPOS` is an R package containing data examples and helpful tools
for novel feature selection technique.

- [Overview](#overview)
- [System Requirements](#system-requirements)
- [Installation Guide](#installation-guide)
- [Testing the Package](#testing-the-package)
- [License](#license)
- [Contact](#contact)
- [Issues](https://github.com/statcourses/dsEssex/issues)

# Overview

This R package provides data sets and functions that can be utilised as
a feature selection technique. The data sets of BreastCancer, and
Leukaemia are some examples to apply with our function to select
informative genes. The function “from_exp_to_intervals” is used to
calculate multiple proportional overlapping scores based on three class
problems. In addition, the smaller mPOS scores represent the ability of
the higher discriminating gene to correctly distinguish target classes.

# System Requirements

## Hardware requirements

Most common devices should have no trouble installing and using the
`mPOS` R package.

## Software requirements

The `mPOS` R package is supported for *Windows*, and *macOS*. The
package has been tested in R under the following systems: 
+ macOS:Moterey 10.14.6 (R 4.2.3)
> + Windows: 10 (R 3.6.3)

# Installation Guide

The `mPOS` R package includes a variety of *data examples*, and *R
package dependencies* that can facilitate selecting informative genes
without any restriction.

The easiest way to install the `mPOS` R package is by running the
following code lines into your R session:

``` r
# required only once per machine!
if(!require("devtools")) install.packages("devtools")
devtools::install_github("Anusa2022/ds")
```

## R Dependencies

This software requires `R (>= 3.5.0)`. It could be necessary for you to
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

# Testing the Package

Get started with loading a few data sets by running the following:

``` r
# load the package into your R session
require(mPOS)

# load data of Donald Trump's twitter account from 2009 to 2021
data(BreastCancer)

# display the first few rows of the data
head(BreastCancer)

# display description of the data
help(BreastCancer)

# calculate multiple proportional overlapping scores (mPOS)
es <- BreastCancer[1,] # Gene 1 
y  <- factor(BreastCancer[18587,]) # Target classes
from_exp_to_intervals(es, y, alpha = 0.05)
```

# License

# Contact
