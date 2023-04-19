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

# Data visualization
p1 <- ggplot(housing_data, aes(x = sqft, y = price)) +
  geom_point(alpha = 0.6, color = "steelblue") +
  geom_smooth(method = "lm", se = TRUE) +
  labs(title = "Square Footage vs Price", 
       x = "Square Feet", 
       y = "Price ($)") +
  theme_minimal()
print(p1)

p2 <- ggplot(housing_data, aes(x = factor(bedrooms), y = price)) +
  geom_boxplot(fill = "lightgreen") +
  labs(title = "Price by Number of Bedrooms",
       x = "Bedrooms",
       y = "Price ($)") +
  theme_minimal()
print(p2)

# Build regression model
model <- lm(price ~ sqft + bedrooms + bathrooms + age + location_score, 
            data = housing_data)
summary(model)

# Model diagnostics
plot(model, which = 1)  # Residuals vs Fitted
plot(model, which = 2)  # Q-Q plot

# Additional analysis: correlation matrix
numeric_vars <- housing_data[, c("sqft", "bedrooms", "bathrooms", "age", "location_score", "price")]
cor_matrix <- cor(numeric_vars)
print(cor_matrix)

# Summary statistics by bedroom count
bedroom_summary <- housing_data %>%
  group_by(bedrooms) %>%
  summarise(
    count = n(),
    avg_price = mean(price),
    avg_sqft = mean(sqft),
    .groups = 'drop'
  )
print(bedroom_summary)

