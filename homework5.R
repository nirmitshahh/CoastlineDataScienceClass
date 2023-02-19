# Homework 5: Descriptive Statistics
# Name: Nirmit Shah
# Date: February 2023

# Problem 1: Calculate descriptive statistics for a dataset
set.seed(789)
exam_scores <- rnorm(100, mean = 75, sd = 10)
exam_scores <- round(exam_scores)
exam_scores[exam_scores > 100] <- 100
exam_scores[exam_scores < 0] <- 0

# Problem 2: Calculate mean, median, mode
mean_score <- mean(exam_scores)
median_score <- median(exam_scores)
sd_score <- sd(exam_scores)
min_score <- min(exam_scores)
max_score <- max(exam_scores)

cat("Mean:", mean_score, "\n")
cat("Median:", median_score, "\n")
cat("Standard Deviation:", sd_score, "\n")
cat("Min:", min_score, "\n")
cat("Max:", max_score, "\n")

# Problem 3: Calculate quartiles
quartiles <- quantile(exam_scores, probs = c(0.25, 0.5, 0.75))
print(quartiles)

# Problem 4: Create a boxplot
boxplot(exam_scores, main = "Distribution of Exam Scores", ylab = "Score")

# Problem 5: Calculate z-scores
z_scores <- (exam_scores - mean_score) / sd_score
print(head(z_scores))

