# Heart Disease Analysis in R

library(ggplot2)

# Read dataset (assume heart.csv in same folder)
df <- read.csv("heart.csv")

# Mean, median, variance for age
mean_age <- mean(df$age, na.rm=TRUE)
median_age <- median(df$age, na.rm=TRUE)
variance_age <- var(df$age, na.rm=TRUE)

print(paste("Mean Age:", mean_age))
print(paste("Median Age:", median_age))
print(paste("Variance of Age:", variance_age))

# ggplot bar chart (sex vs count)
ggplot(df, aes(x=factor(sex))) +
  geom_bar(fill="skyblue") +
  labs(title="Count of Patients by Sex", x="Sex (0=Female,1=Male)", y="Count")
