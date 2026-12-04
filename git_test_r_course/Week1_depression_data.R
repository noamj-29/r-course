# R for Beginners
# Week 1
# ID: 322696956
# Noam Jacob (נעם יעקב)
N = 100
participant_id = seq(1, 100, N)
gender = sample(c("female", "male"), 100, replace = T)
age = runif(N, 15, 40)
depression = sample(c(0, 1), 100, replace = T)
df= data.frame(participant_id, gender, age, depression)
write.csv(df, file = 'df.csv')
View(df)
library(dplyr)
df_adults= df |>
  filter(age >= 18) |>
  group_by(gender)
View(df_adults)
df_adults |>
  group_by(gender) |>
  summarise(
    average_age = mean(age),
    variance_age = sd(age),
    average_depression = mean(depression),
    variance_depression = sd(depression))
cor(df$age, df$depression)
library(ggplot2)
ggplot(df_adults, aes(x = age)) +
  geom_histogram()
cor(df_adults$age, df_adults$depression)
library(dplyr)
df = df |>
  mutate(dsm_diagnosis = ifelse(depression == 0, "not diangosed", 
                                ifelse(age < 18, "child diagnosis", ifelse(age < 50, "adult diagnosis", "old age"))))
sum(df$gender == "female")
sum(df$gender == "male")
severity = function(age, depression) {
  depression_score = ifelse(depression == 1, age/2 + depression * (20), 4)
  return(depression_score)
}
severity_scores = data.frame()
for(i in 1:length(df$depression)) {
  ind_severity_score = severity(df$age, df$depression)[i]
  severity_scores = c(severity_scores, ind_severity_score)}
df = df |>
  mutate(d_score = severity_scores)
View(df)