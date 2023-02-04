# Homework 3: Data Visualization
# Name: Nirmit Shah
# Date: February 2023

# Load ggplot2 library
library(ggplot2)

# Problem 1: Create sample data
set.seed(123)
sales_data <- data.frame(
  month = month.name[1:6],
  sales = c(1200, 1500, 1300, 1800, 1600, 2000),
  region = c("North", "South", "North", "South", "North", "South")
)

# Problem 2: Create a bar plot
bar_plot <- ggplot(sales_data, aes(x = month, y = sales, fill = region)) +
  geom_bar(stat = "identity", position = "dodge") +
  labs(title = "Sales by Month and Region", x = "Month", y = "Sales") +
  theme_minimal()
print(bar_plot)

# Problem 3: Create a scatter plot
scatter_data <- data.frame(
  hours_studied = c(2, 5, 7, 10, 12, 15, 18, 20),
  exam_score = c(65, 70, 75, 80, 85, 88, 92, 95)
)

scatter_plot <- ggplot(scatter_data, aes(x = hours_studied, y = exam_score)) +
  geom_point(size = 3, color = "steelblue") +
  geom_smooth(method = "lm", se = TRUE) +
  labs(title = "Study Hours vs Exam Score", x = "Hours Studied", y = "Exam Score") +
  theme_bw()
print(scatter_plot)

# Problem 4: Create a histogram
set.seed(456)
normal_data <- rnorm(1000, mean = 50, sd = 10)
hist_plot <- ggplot(data.frame(x = normal_data), aes(x = x)) +
  geom_histogram(bins = 30, fill = "skyblue", color = "black") +
  labs(title = "Distribution of Sample Data", x = "Value", y = "Frequency") +
  theme_minimal()
print(hist_plot)

