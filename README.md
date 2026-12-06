# Melbourne Residential Real Estate Analysis

![R](https://img.shields.io/badge/R-276DC3?style=flat-square&logo=r&logoColor=white) ![Statistical Analysis](https://img.shields.io/badge/Statistics-Hypothesis%20Testing-475569?style=flat-square) ![Data Visualization](https://img.shields.io/badge/Analysis-Data%20Visualization-0F766E?style=flat-square)

An R-based statistical analysis of residential real estate in Metropolitan Melbourne, Australia. The project investigates whether the population mean price per square metre (PSM) exceeds a benchmark of AUD 6,800, using descriptive statistics, exploratory data visualization and a one-sample t-test.

## Project overview

The analysis is framed around a client scenario for CityScape Insights, an online real estate startup. It demonstrates how housing transaction data can be transformed into a comparable pricing metric and used to evaluate a market benchmark.

### Objectives

- Calculate residential property prices per square metre from sale price and building area.
- Examine the distribution, central tendency, variability and potential outliers in PSM.
- Test whether the mean PSM exceeds AUD 6,800.
- Communicate statistical evidence to support real estate market analysis.

## Repository structure

```text
R-Project/
├── Melbourne Housing Dataset.xlsx  # Input housing data
├── real estate PSM analysis.r      # Main statistical analysis
├── test.r                          # Basic R plotting demonstration
├── Rplots.pdf                      # Existing plot output
└── README.md                       # Project documentation
```

## Dataset

The supplied [Melbourne Housing Dataset](Melbourne%20Housing%20Dataset.xlsx) is an Excel workbook. The main analysis uses these fields:

| Variable | Description |
| --- | --- |
| `Price` | Residential property sale price (AUD) |
| `BuildingArea` | Building area in square metres |
| `PSM` | Derived price per square metre (`Price / BuildingArea`) |

The original dataset source, collection period and sampling method are not documented in this repository. These should be verified before using the results for commercial or policy decisions.

## Methodology

| Stage | Approach |
| --- | --- |
| Data ingestion | Import the Excel workbook using `readxl`. |
| Data preparation | Derive PSM with `dplyr` and exclude missing PSM values. |
| Descriptive statistics | Calculate mean, median, standard deviation, interquartile range and summary statistics. |
| Exploratory analysis | Generate a histogram and horizontal boxplot using base R. |
| Statistical inference | Conduct a right-tailed one-sample t-test against AUD 6,800. |

### Hypothesis testing

Let μ represent the population mean residential price per square metre.

- **Null hypothesis (H₀):** μ ≤ AUD 6,800.
- **Alternative hypothesis (H₁):** μ > AUD 6,800.

The test is implemented at the null boundary using:

```r
t.test(data$PSM, mu = 6800, alternative = "greater")
```

At the conventional 5% significance level, a p-value below 0.05 supports rejecting the null hypothesis. Otherwise, there is insufficient evidence to conclude that the mean exceeds the benchmark. The test addresses the arithmetic mean, not the median.

## Technologies

- **R** — statistical computing, hypothesis testing and plotting.
- **readxl** — Excel data import.
- **dplyr** — data manipulation and transformation.
- **RStudio** — optional interactive development environment.

## Getting started

### 1. Prerequisites

Install [R](https://cran.r-project.org/) and optionally [RStudio](https://posit.co/download/rstudio-desktop/). In an R session, install the required packages:

```r
install.packages(c("readxl", "dplyr"))
```

### 2. Clone the repository

```bash
git clone https://github.com/edmondweb/R-Project.git
cd R-Project
```

### 3. Configure the dataset path

The original script contains a machine-specific absolute Windows path. Open `real estate PSM analysis.r` and replace its `read_excel()` line with the following relative path, keeping the workbook in the repository root:

```r
data <- read_excel("Melbourne Housing Dataset.xlsx")
```

For improved data validation, replace the existing PSM calculation and missing-value filter with:

```r
data <- data %>%
  filter(is.finite(Price), Price > 0,
         is.finite(BuildingArea), BuildingArea > 0) %>%
  mutate(PSM = Price / BuildingArea) %>%
  filter(is.finite(PSM))
```

This avoids zero-area divisions and invalid or infinite price-per-area values. The original source script has not been modified.

### 4. Run the analysis

From an R session with the repository root as the working directory:

```r
source("real estate PSM analysis.r")
```

Alternatively, after commenting out `View(data)` for non-interactive execution, run from a terminal:

```bash
Rscript "real estate PSM analysis.r"
```

### 5. Run the plotting demonstration (optional)

```r
source("test.r")
```

The demonstration plots two sample vectors representing cars and trucks. It is separate from the housing analysis.

## Analysis outputs

The main script produces:

- Descriptive summary statistics for residential PSM.
- A histogram and boxplot of the PSM distribution.
- A one-sample t-test result, including the estimated mean, t-statistic, degrees of freedom, p-value and one-sided confidence interval.

An existing [Rplots.pdf](Rplots.pdf) is included in the repository. Running the scripts in a non-interactive R session may overwrite this file with newly generated plots.

## Limitations and reproducibility

- The original script removes missing PSM values but does not explicitly exclude zero or negative building areas, non-positive prices or infinite values.
- The t-test assumes independent observations and a sampling distribution of the mean that is adequately approximated by a normal distribution. Examine skewness, outliers, sample size and potential dependence before interpreting results.
- Missing building area information may introduce selection bias; the retained sample may not represent all Melbourne residential properties.
- An overall mean does not account for differences in suburb, property type, sale period or other housing characteristics.
- Package versions are not pinned and no automated test suite is provided. `test.r` is a plotting example, not a unit test.
- Numerical findings are not reported here because the analysis has not been independently executed and validated for this documentation.

## Potential extensions

- Compare price per square metre across suburbs and property types.
- Introduce robust statistics and sensitivity analysis for extreme PSM values.
- Explore regression models to assess the relationship between property characteristics and price.
- Produce a reproducible R Markdown or Quarto report with documented data provenance and package versions.

## Author

**Edmond W.** — [GitHub](https://github.com/edmondweb)

## License

No license file is currently included. Verify reuse and redistribution permissions for the code and dataset before distributing them.
