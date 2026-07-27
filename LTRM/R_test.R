library('CCTpack')
library(dplyr)
library(tidyr)

data(raterdata)

head(raterdata) 
# write.csv(raterdata, "raterdata.csv", row.names = TRUE)

cctfit <- cctapply(data = raterdata, clusters = 1, itemdiff = TRUE, samples = 10000, chains = 3, burnin = 2000, seed = 1, runchecks = FALSE) 

summary(cctfit) 

r_competence <- as.vector(cctfit$BUGSoutput$mean$E)
r_bias       <- as.vector(cctfit$BUGSoutput$mean$b)
r_scale      <- as.vector(cctfit$BUGSoutput$mean$a)
r_truth      <- as.vector(cctfit$BUGSoutput$mean$T)
r_difficulty <- as.vector(cctfit$BUGSoutput$mean$lam)

# the person rraits (Competence, Bias, Scale) into a dataframe
r_person_traits <- data.frame(Competence = r_competence, Bias = r_bias, Scale = r_scale)

# the Question Traits (Truth, Difficulty) into a dataframe
r_question_traits <- data.frame(Truth = r_truth, Difficulty = r_difficulty)

write.csv(r_person_traits, "r_person_traits.csv", row.names = FALSE)
write.csv(r_question_traits, "r_question_traits.csv", row.names = FALSE)
