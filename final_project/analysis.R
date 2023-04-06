# Final Project: Housing Price Analysis
# Name: Nirmit Shah
# Date: April 2023

library(ggplot2)
library(dplyr)

# Load and explore the data
set.seed(42)
housing_data <- data.frame(
  sqft = runif(200, 800, 3000),
  bedrooms = sample(1:5, 200, replace = TRUE),
  bathrooms = sample(1:4, 200, replace = TRUE, prob = c(0.2, 0.3, 0.3, 0.2)),
  age = sample(0:50, 200, replace = TRUE),
  location_score = runif(200, 1, 10)
)

housing_data$price <- 50000 + 
  150 * housing_data$sqft + 
  20000 * housing_data$bedrooms + 
  15000 * housing_data$bathrooms - 
  500 * housing_data$age + 
  10000 * housing_data$location_score + 
  rnorm(200, 0, 30000)

head(housing_data)
summary(housing_data)

