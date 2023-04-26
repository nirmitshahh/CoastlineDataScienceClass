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

# Model performance metrics
r_squared <- summary(model)$r.squared
adj_r_squared <- summary(model)$adj.r.squared
cat("R-squared:", r_squared, "\n")
cat("Adjusted R-squared:", adj_r_squared, "\n")

# Final conclusion
cat("\n=== Project Conclusion ===\n")
cat("The model shows that square footage, location score, and number of bedrooms\n")
cat("are the most significant predictors of housing prices.\n")

