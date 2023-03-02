# Homework 6: Probability and Distributions
# Name: Nirmit Shah
# Date: March 2023

# Problem 1: Simulate flipping a coin 1000 times
set.seed(321)
coin_flips <- sample(c("Heads", "Tails"), 1000, replace = TRUE)
heads_count <- sum(coin_flips == "Heads")
tails_count <- sum(coin_flips == "Tails")
cat("Heads:", heads_count, "Tails:", tails_count, "\n")
cat("Probability of Heads:", heads_count / 1000, "\n")

# Problem 2: Simulate rolling a die
die_rolls <- sample(1:6, 1000, replace = TRUE)
die_table <- table(die_rolls)
print(die_table)
barplot(die_table, main = "Frequency of Die Rolls", xlab = "Face", ylab = "Count")

# Problem 3: Normal distribution
normal_data <- rnorm(1000, mean = 100, sd = 15)
hist(normal_data, breaks = 30, main = "Normal Distribution", xlab = "Value")

# Problem 4: Calculate probabilities using pnorm
prob_less_than_85 <- pnorm(85, mean = 100, sd = 15)
prob_greater_than_115 <- 1 - pnorm(115, mean = 100, sd = 15)
cat("P(X < 85):", prob_less_than_85, "\n")
cat("P(X > 115):", prob_greater_than_115, "\n")

# Problem 5: Binomial distribution
binom_data <- rbinom(1000, size = 10, prob = 0.5)
hist(binom_data, breaks = seq(-0.5, 10.5, 1), main = "Binomial Distribution (n=10, p=0.5)", xlab = "Successes")

