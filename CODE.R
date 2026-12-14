
# BIOSTAT 702 Final Project
# Sia Gbondo-Tugbawa
# Gender, Educational Attainment, and Reasons for Not Having Children


# ============================================================
# 1. Load Packages and Import Data
# ============================================================

library(dplyr)

# Import Pew Research Center Wave 147 dataset
pew <- read.csv("ATP W147.csv")

# Inspect the original dataset
dim(pew)
names(pew)
str(pew)


# ============================================================
# 2. Data Cleaning and Preparation
# ============================================================

# Restrict the dataset to adults ages 18-49
pew_under50 <- filter(pew, F_AGECAT == 1 | F_AGECAT == 2)

# Verify age categories and sample size
table(pew_under50$F_AGECAT)
dim(pew_under50)

# Select the three variables of interest
pew_analysis <- select(pew_under50,
                       F_GENDER,
                       RSNNOCHLD_S2_i_W147,
                       F_EDUCCAT)

dim(pew_analysis)

# Examine variable distributions and check for missing values
table(pew_analysis$F_GENDER, useNA = "ifany")
table(pew_analysis$RSNNOCHLD_S2_i_W147, useNA = "ifany")
table(pew_analysis$F_EDUCCAT, useNA = "ifany")

# Exclude respondents in the "Other" gender category
# and respondents who refused to answer the outcome question
pew_cleaning <- filter(pew_analysis,
                       F_GENDER != 3 &
                         RSNNOCHLD_S2_i_W147 != 99)

# Verify final analytical sample size
dim(pew_cleaning)

# Recode career and personal interests into a binary variable
# 1 = Major reason
# 0 = Minor reason or not a reason
pew_cleaning2 <- mutate(pew_cleaning,
                        career_major = ifelse(
                          RSNNOCHLD_S2_i_W147 == 1, 1, 0))

# Verify outcome recoding
table(pew_cleaning2$career_major,
      pew_cleaning2$RSNNOCHLD_S2_i_W147)

# Create gender labels
pew_cleaning3 <- mutate(pew_cleaning2,
                        gender_label = factor(
                          F_GENDER,
                          levels = c(1, 2),
                          labels = c("Man", "Woman")))

# Create educational attainment labels
pew_cleaning4 <- mutate(pew_cleaning3,
                        education_label = factor(
                          F_EDUCCAT,
                          levels = c(1, 2, 3),
                          labels = c("College graduate or higher",
                                     "Some college",
                                     "High school or less")))

# Create career and personal interests labels
pew_cleaning4 <- mutate(pew_cleaning4,
                        career_label = factor(
                          career_major,
                          levels = c(1, 0),
                          labels = c("Major reason",
                                     "Not a major reason")))

# Verify gender and educational attainment recoding
table(pew_cleaning4$gender_label,
      pew_cleaning4$F_GENDER)

table(pew_cleaning4$education_label,
      pew_cleaning4$F_EDUCCAT)

# Check final sample size and missing values
dim(pew_cleaning4)

table(pew_cleaning4$gender_label, useNA = "ifany")
table(pew_cleaning4$career_major, useNA = "ifany")
table(pew_cleaning4$education_label, useNA = "ifany")


# ============================================================
# 3. Descriptive Statistics
# ============================================================

# Gender: frequencies and percentages
table(pew_cleaning4$gender_label)
prop.table(table(pew_cleaning4$gender_label)) * 100

# Career and personal interests: frequencies and percentages
table(pew_cleaning4$career_major)
prop.table(table(pew_cleaning4$career_major)) * 100

# Educational attainment: frequencies and percentages
table(pew_cleaning4$education_label)
prop.table(table(pew_cleaning4$education_label)) * 100


# ============================================================
# 4. Aim 1: Association Between Gender and Career Interests
# ============================================================

# 4.1 Two-way contingency table

# Examine the distribution of career and personal interests
# as a major reason for not having children by gender
gender_career <- table(pew_cleaning4$gender_label,
                       pew_cleaning4$career_major)

# Display observed frequencies
gender_career

# Calculate row percentages by gender
prop.table(gender_career, margin = 1) * 100


# 4.2 Pearson's Chi-Square Test of Independence

# Test the association between gender and career interests
# without continuity correction
chi_test <- chisq.test(gender_career, correct = FALSE)

# Examine expected cell counts to assess assumptions
chi_test$expected

# Display chi-square test results
chi_test


# 4.3 Unadjusted Odds Ratio

# Calculate the odds ratio and 95% Wald confidence interval
# directly from the two-way contingency table
epitools::oddsratio(gender_career,
                    method = "wald")


# 4.4 Simple Logistic Regression

# Model career and personal interests as a major reason
# using gender as the predictor
# Men are the reference category
logistic_model <- glm(career_major ~ gender_label,
                      data = pew_cleaning4,
                      family = binomial)

# Display regression coefficients and statistical significance
summary(logistic_model)

# Exponentiate coefficients to obtain odds ratios
exp(coef(logistic_model))

# Calculate 95% Wald confidence intervals
exp(confint.default(logistic_model))


# ============================================================
# 5. Aim 2: Association Accounting for Educational Attainment
# ============================================================

# 5.1 Stratified Contingency Tables

# Examine the association between gender and career interests
# separately across educational attainment levels
gender_career_edu <- table(pew_cleaning4$gender_label,
                           pew_cleaning4$career_major,
                           pew_cleaning4$education_label)

# Display stratified contingency tables
gender_career_edu

# Check expected cell counts within each education level

# College graduate or higher
chisq.test(gender_career_edu[,,1], correct = FALSE)$expected

# Some college
chisq.test(gender_career_edu[,,2], correct = FALSE)$expected

# High school or less
chisq.test(gender_career_edu[,,3], correct = FALSE)$expected

# 5.2 Stratum-Specific Odds Ratios

# Calculate odds ratios and 95% Wald confidence intervals
# for each educational attainment level

# College graduate or higher
epitools::oddsratio(gender_career_edu[,,1],
                    method = "wald")

# Some college
epitools::oddsratio(gender_career_edu[,,2],
                    method = "wald")

# High school or less
epitools::oddsratio(gender_career_edu[,,3],
                    method = "wald")


# 5.3 Cochran-Mantel-Haenszel Test

# Test the association between gender and career interests
# while accounting for educational attainment
cmh_test <- mantelhaen.test(gender_career_edu,
                            correct = FALSE)

# Display CMH test results, common odds ratio,
# and 95% confidence interval
cmh_test


# 5.4 Breslow-Day Test of Homogeneity

# Assess whether the odds ratios differ significantly
# across educational attainment levels
bd_test <- DescTools::BreslowDayTest(gender_career_edu)

# Display Breslow-Day test results
bd_test
