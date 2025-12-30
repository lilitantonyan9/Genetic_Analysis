#run linear regression model to get the correlation between prs scores and our phenotype of interest


#get the prs scores from the last output and standardize them
library(dplyr)

set.seed(1)

df <- read.table("~/path/prs_scores.txt", header = T)
#make sure your prs score column has the name PRS

#standardize
df$prs_std <- as.numeric(scale(df$PRS))

#phenotype should the phenotype of interest in your mydata8
df$phenotype <- sqrt(df$Pheno) #if quantitative

#df$phenotype_log <- log1p(ocs$Pheno)  #if binary



# Regression model

model_null <- lm(Pheno ~  SEX + AGE + C1 + C2 + C3 + C4, 
                 data =df)

#null model without the effect of prs, with covariates sex, age, and ethnicity (C1 - C4 ) This all should be in your covariate file when running gwas

model_full <- lm(Pheno ~ prs_std + SEX + AGE +C1 + C2 + C3 + C4, 
               data =df)

#prs regression model



R2_full <- summary(model_full)$r.squared
R2_null <- summary(model_null)$r.squared

summary(model_full)
summary(model_null)




R2_full
R2_null
delta_R2 <- R2_full - R2_null
delta_R2

anova(model_null, model_full)




