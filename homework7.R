# Homework 7: Hypothesis Testing
# Name: Nirmit Shah
# Date: March 2023

# Problem 1: One-sample t-test
set.seed(555)
sample_data <- rnorm(30, mean = 102, sd = 10)
t_test_result <- t.test(sample_data, mu = 100)
print(t_test_result)

# Problem 2: Two-sample t-test
group1 <- rnorm(25, mean = 75, sd = 8)
group2 <- rnorm(25, mean = 78, sd = 8)
two_sample_test <- t.test(group1, group2)
print(two_sample_test)

# Problem 3: Chi-square test
observed <- matrix(c(50, 30, 20, 40, 60, 30), nrow = 2, byrow = TRUE)
colnames(observed) <- c("Low", "Medium", "High")
rownames(observed) <- c("Group A", "Group B")
chi_test <- chisq.test(observed)
print(chi_test)

# Problem 4: Correlation test
x <- 1:50
y <- 2*x + rnorm(50, 0, 5)
cor_test <- cor.test(x, y)
print(cor_test)

# Problem 5: ANOVA
group_a <- rnorm(20, mean = 70, sd = 5)
group_b <- rnorm(20, mean = 75, sd = 5)
group_c <- rnorm(20, mean = 72, sd = 5)
all_groups <- data.frame(
  value = c(group_a, group_b, group_c),
  group = rep(c("A", "B", "C"), each = 20)
)
anova_result <- aov(value ~ group, data = all_groups)
print(summary(anova_result))

