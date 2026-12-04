# R for Beginners
# Week 1
# ID: 322696956
# Noam Jacob (נעם יעקב)
participant_id = c(1,2,3,4,5,6)
gender = c('female', 'female', 'male', 'female', 'male', 'female')
age = c(15, 22, 26, 38, 15, 18)
depression = c(1, 1, 0, 0, 0, 1)
df= data.frame(participant_id, gender, age, depression)
write.csv(df, file = 'df.csv')
View(df)
