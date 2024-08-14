# Client: CityScape Insights, an online real-estate startup

# Objective: Determine whether the typical price per square metre (PSM) of residential real estate in Metropolitan Melbourne exceeds $6800.

# Data Setup: We'll load the dataset into R and create the PSM variable

# Preliminary Analysis: We'll perform a univariate analysis on the PSM variable to understand its central tendency, dispersion, and shape.

# Hypothesis Testing: We'll carry out a hypothesis test to determine if the PSM variable exceeds $6800

# Reporting: We'll format the results and insights into a structure report.

# Step 1: Data Setup in R

# Loading necessary libraries
library(readxl)
library(dplyr)

# Reading the dataset
data <- read_excel("C:/Users/user/Desktop/Projects/R Project/Melbourne Housing Dataset.xlsx")

# Creating Price per Square Metre (PSM) variable
data <- data %>%
  mutate(PSM = Price / BuildingArea)

# Removing any rows with missing PSM values
data <- data %>%
  filter(!is.na(PSM))

View(data)

# Step 2: Preliminary Analysis - Performing univariate analysis on the PSM variable by calculating measures of central tendency (mean, median), dispersion (standard deviation, IQR) and visualizing the distribution
# Summary statistics for PSM
summary_stats <- summary(data$PSM)
mean_psm <- mean(data$PSM, na.rm = TRUE)
median_psm <- median(data$PSM, na.rm = TRUE)
sd_psm <- sd(data$PSM, na.rm = TRUE)
iqr_psm <- IQR(data$PSM, na.rm = TRUE)

# Printing Summary Statistics
print(summary_stats)
print(paste("Mean:", mean_psm))
print(paste("Median:", median_psm))
print(paste("Standard Deviation:", sd_psm))
print(paste("IQR:", iqr_psm))

# Visualize the PSM Distribution using a Histogram
hist(data$PSM, breaks = 50, main = "Histogram of Price per Square Metre (PSM)",
  xlab = "Price per Square Metre", col = "blue", border = "black")

boxplot(data$PSM, main = "Boxplot of Price per Square Metre (PSM)", horizontal = TRUE)

# Step 3: Hypothesis Testing
# Performing a one-sample t-test to check if the PSM is significantly greater than $6800

t_test_result <- t.test(data$PSM, mu = 6800, alternative = "greater")
print(t_test_result)