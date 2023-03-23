# Homework 9: Data Cleaning and Wrangling
# Name: Nirmit Shah
# Date: March 2023

library(dplyr)
library(tidyr)

# Problem 1: Handle missing values
set.seed(999)
data_with_na <- data.frame(
  id = 1:100,
  age = sample(c(18:65, NA), 100, replace = TRUE),
  salary = sample(c(30000:80000, NA), 100, replace = TRUE),
  department = sample(c("Sales", "IT", "HR", NA), 100, replace = TRUE)
)

# Count missing values
na_count <- sum(is.na(data_with_na))
cat("Total missing values:", na_count, "\n")

# Problem 2: Remove rows with any missing values
data_clean <- na.omit(data_with_na)
cat("Rows after removing NA:", nrow(data_clean), "\n")

# Problem 3: Replace missing values with mean (for numeric columns)
data_filled <- data_with_na
data_filled$age[is.na(data_filled$age)] <- mean(data_filled$age, na.rm = TRUE)
data_filled$salary[is.na(data_filled$salary)] <- mean(data_filled$salary, na.rm = TRUE)

# Problem 4: Convert wide to long format
wide_data <- data.frame(
  student = c("Alice", "Bob", "Charlie"),
  math = c(85, 90, 75),
  science = c(88, 92, 80),
  english = c(82, 85, 78)
)

long_data <- wide_data %>%
  pivot_longer(cols = c(math, science, english),
               names_to = "subject",
               values_to = "score")
print(long_data)

# Problem 5: Group and summarize
summary_stats <- data_filled %>%
  group_by(department) %>%
  summarise(
    count = n(),
    avg_age = mean(age),
    avg_salary = mean(salary)
  )
print(summary_stats)

