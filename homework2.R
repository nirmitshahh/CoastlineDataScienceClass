# Homework 2: Data Frames and Data Import
# Name: Nirmit Shah
# Date: January 2023

# Problem 1: Create a data frame
student_data <- data.frame(
  name = c("Alice", "Bob", "Charlie", "Diana", "Eve"),
  age = c(20, 21, 19, 20, 22),
  grade = c(85, 92, 78, 95, 88),
  major = c("CS", "Math", "CS", "Stats", "Math")
)
print(student_data)

# Problem 2: Access columns using $ operator
avg_age <- mean(student_data$age)
avg_grade <- mean(student_data$grade)
cat("Average Age:", avg_age, "\n")
cat("Average Grade:", avg_grade, "\n")

# Problem 3: Subset data - students with grade > 85
high_achievers <- student_data[student_data$grade > 85, ]
print(high_achievers)

# Problem 4: Create a CSV file (for practice)
write.csv(student_data, "students.csv", row.names = FALSE)

# Problem 5: Read the CSV back
read_data <- read.csv("students.csv")
print(read_data)

