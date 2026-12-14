# Gender, Educational Attainment, and Reasons for Not Having Children

**Author:** Sia Gbondo-Tugbawa  
**Institution:** Duke University | MS in Biostatistics  
**Course:** BIOSTAT 702 | Fall 2026

## Project Overview

This project examines the relationship between gender and citing career and personal interests as a major reason for not having children. It also explores whether this association differs across levels of educational attainment.

## Research Objectives

- Evaluate the association between gender and career-related reasons for not having children.
- Examine whether educational attainment modifies this association.
- Estimate the association between gender and career-related reasons after accounting for educational attainment.

## Dataset

Data were obtained from the Pew Research Center's American Trends Panel, Wave 147 (2024).

The final analytical sample consisted of 741 adults aged 18–49 who had never been parents and reported being unlikely to have children.

[Access the original dataset](https://www.pewresearch.org/dataset/american-trends-panel-wave-147/)

## Statistical Methods

- Data cleaning and variable recoding
- Descriptive statistics
- Pearson's chi-square test
- Binary logistic regression
- Stratified odds ratio estimation
- Cochran–Mantel–Haenszel test
- Breslow–Day test for homogeneity

## Key Findings

| Analysis | Result |
|---|---|
| Crude odds ratio | 1.65 |
| Education-adjusted common odds ratio | 1.55 |
| 95% CI for adjusted odds ratio | (1.15, 2.09) |
| CMH test p-value | 0.0036 |
| Breslow–Day test p-value | 0.3394 |

After accounting for educational attainment, women had approximately 55% higher odds than men of citing career and personal interests as a major reason for not having children.

There was insufficient statistical evidence that the association differed across educational attainment groups.

## Tools and Technologies

- R
- R Markdown
- dplyr
- epitools
- DescTools
- gtsummary
- flextable

## Repository Contents

- `CODE.R` — Data preparation and statistical analysis
- `report.Rmd` — R Markdown report source
- `report.docx` — Final statistical analysis report

## Reproducing the Analysis

1. Download the American Trends Panel Wave 147 dataset from Pew Research Center.
2. Place `ATP W147.csv` in the same directory as the R files.
3. Install the required R packages.
4. Run `CODE.R`.
5. Knit `report.Rmd` to generate the report.

## Limitations

The analysis was conducted without survey weights, limiting generalizability to the broader U.S. population. Additional limitations include unequal educational subgroup sample sizes and the dichotomization of the outcome variable.

## Acknowledgments

This project was completed as part of BIOSTAT 702 at Duke University. Data were provided by Pew Research Center. ChatGPT assisted with statistical concept review, R programming guidance, and report refinement.
