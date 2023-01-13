# Homework 1: Introduction to R
# Name: Nirmit Shah
# Date: January 2023

# Problem 1: Create a vector of numbers 1 through 20
numbers <- 1:20
print(numbers)

# Problem 2: Calculate the mean and standard deviation
mean_numbers <- mean(numbers)
sd_numbers <- sd(numbers)
cat("Mean:", mean_numbers, "\n")
cat("Standard Deviation:", sd_numbers, "\n")

# Problem 3: Create a character vector
fruits <- c("apple", "banana", "orange", "grape", "mango")
print(fruits)

# Problem 4: Use a for loop to print each fruit
for (fruit in fruits) {
  print(fruit)
}

# Problem 5: Create a list with different data types
my_list <- list(
  name = "Nirmit",
  age = 20,
  grades = c(85, 90, 88, 92),
  passed = TRUE
)
print(my_list)

