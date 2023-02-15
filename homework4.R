# Homework 4: Data Manipulation with dplyr
# Name: Nirmit Shah
# Date: February 2023

library(dplyr)

# Problem 1: Load and explore the mtcars dataset
data(mtcars)
head(mtcars)

# Problem 2: Filter cars with mpg > 20
high_mpg <- mtcars %>% filter(mpg > 20)
print(high_mpg)

# Problem 3: Select specific columns and create a new column
mtcars_modified <- mtcars %>%
  select(mpg, cyl, hp, wt) %>%
  mutate(hp_per_weight = hp / wt)
print(mtcars_modified)

# Problem 4: Group by cylinders and calculate average mpg
avg_mpg_by_cyl <- mtcars %>%
  group_by(cyl) %>%
  summarise(
    avg_mpg = mean(mpg),
    count = n()
  )
print(avg_mpg_by_cyl)

# Problem 5: Arrange by mpg in descending order
sorted_cars <- mtcars %>%
  arrange(desc(mpg))
print(head(sorted_cars))

