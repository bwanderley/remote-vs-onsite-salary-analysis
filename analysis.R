set.seed(123)
n <- 180
id <- 1:n
work_arrangement <- sample(c("on-site", "remote"), size = n, replace = TRUE)
horas <- sample(30:60, size = n, replace = TRUE)
salary <- rnorm(n, mean = 4000, sd = 1200)
dataset <- data.frame(id, work_arrangement, horas, salary)

head(dataset)
summary(dataset)
table(dataset$work_arrangement) 

mean(salary[work_arrangement == "on-site"])
mean(salary[work_arrangement == "remote"])

sample_ids <- sample(1:n, 30)
sample_data <- dataset[sample_ids, ]

table(sample_data$work_arrangement)
mean(sample_data$salary[sample_data$work_arrangement == "on-site"])
mean(sample_data$salary[sample_data$work_arrangement == "remote"])

average_salary <- tapply(dataset$salary, dataset$work_arrangement, mean)

png("average_salary_plot.png", width = 800, height = 600)

barplot(average_salary, col = c("purple", "pink"), main = "Average salary by Work Arrangement", ylab = "Average Salary")

dev.off()
