# Final Project: Results and Predictions
# Name: Nirmit Shah
# Date: April 2023

source("analysis.R")

# Make predictions for new houses
new_houses <- data.frame(
  sqft = c(1500, 2000, 2500),
  bedrooms = c(3, 4, 4),
  bathrooms = c(2, 2, 3),
  age = c(5, 10, 2),
  location_score = c(7, 8, 9)
)

predictions <- predict(model, newdata = new_houses, interval = "confidence")
results <- cbind(new_houses, predictions)
print(results)

# Feature importance
coefficients <- summary(model)$coefficients
print(coefficients)

