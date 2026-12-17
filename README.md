# Getting and Cleaning Data — Course Project

This repository contains the script and documentation required to process the **UCI Human Activity Recognition Using Smartphones Dataset** into a clean, summarized tidy dataset.

## Repository Contents

* `run_analysis.R`: End-to-end R script that downloads (if needed), merges, filters, labels, and summarizes the UCI HAR dataset.
* `CodeBook.md`: Detailed description of the source dataset, transformations, and variables in the final tidy output.
* `README.md`: Overview of the repository and instructions for running the analysis.
* `tidy_har_averages.txt`: Independent tidy dataset (180 rows by 68 columns) containing the average of each selected mean and standard deviation measurement for every subject and activity.

## Prerequisites

* R and RStudio (or Coursera Lab Sandbox)
* The `dplyr` package (`install.packages("dplyr")`)
* An active internet connection if `UCI HAR Dataset` has not already been downloaded and extracted into the working directory

## How to Run the Script

1. Open the RStudio project (`getting-and-cleaning-data-project.Rproj`) or set your working directory to the folder containing `run_analysis.R`.
2. Run the script from the R Console:
   ```r
   source("run_analysis.R")
