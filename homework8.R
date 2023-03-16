# Homework 8: Linear Regression
# Name: Nirmit Shah
# Date: March 2023

# Problem 1: Simple linear regression
set.seed(123)
hours_studied <- runif(50, 5, 20)
exam_score <- 50 + 3 * hours_studied + rnorm(50, 0, 5)

study_data <- data.frame(hours = hours_studied, score = exam_score)
model1 <- lm(score ~ hours, data = study_data)
summary(model1)

# Problem 2: Plot regression line
plot(study_data$hours, study_data$score, 
     main = "Study Hours vs Exam Score",
     xlab = "Hours Studied", ylab = "Exam Score")
abline(model1, col = "red")

# Problem 3: Multiple linear regression
income <- rnorm(100, mean = 50000, sd = 10000)
education_years <- sample(12:20, 100, replace = TRUE)
experience_years <- runif(100, 0, 30)
salary <- 30000 + 2000 * education_years + 800 * experience_years + rnorm(100, 0, 5000)

employee_data <- data.frame(
  salary = salary,
  education = education_years,
  experience = experience_years,
  income = income
)

model2 <- lm(salary ~ education + experience + income, data = employee_data)
summary(model2)

# Problem 4: Residual analysis
residuals <- residuals(model1)
plot(fitted(model1), residuals, 
     main = "Residual Plot",
     xlab = "Fitted Values", ylab = "Residuals")
abline(h = 0, col = "red")

# Problem 5: Predictions
new_data <- data.frame(hours = c(10, 15, 20))
predictions <- predict(model1, newdata = new_data, interval = "confidence")
print(predictions)

