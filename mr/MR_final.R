library(sqldf)
library(Matrix)
library(MendelianRandomization)
library(dplyr)

#upload snps of interest
snp <- read.table("/patH/SNPs.txt", header =T)

#gwas summary statistics will be used here
assoc <- mydata_results

#we use SNPs from base data
sumstat <-  read.table("~/path/base_file.txt", header = T)

colnames(assoc)
#make sure to use right colnames
#merge datasets with selected SNPs from both datasets
B <- sqldf("select assoc.SNP, BETA, SE from assoc join snp where assoc.SNP=snp.SNP ")


sumstat$V <- paste(sumstat$CHR, sumstat$BP, sep=":")
colnames(sumstat)


#depending on your results you may have OR already in the file, if it is Beta, convert like here
sumstat$OutBeta = log(sumstat$OR)
colnames(snp) <- c("CHR", "BP", "SNP", "A1", "A2", "MAF", "ExpBeta", "ExpSE", "P", "N")

R1 <- exposure


#merge all datasets 
MR <- sqldf ("select rsid, ExpBeta, ExpSE, BETA, SE  from B join sumstat where B.rsid=sumstat.SNP")
colnames(MR)
colnames(MR) <- c("rsid"  ,  "ExpBeta" ,"ExpSE" ,  "OutBeta", "OutSE" )


#save the file in case
write.table(
  MR,
  "MR_file.txt",
  quote = F,
  row.names = F,
  col.names = T
)



#Run MR tests

MRInputObject <- mr_input(bx = MR$ExpBeta,
                           bxse = MR$ExpSE,
                           by = MR$OutBeta,
                           byse = MR$OutSE)
MRAllObject_all <- mr_allmethods(MRInputObject, method = "all")
MRAllObject_all


#MR-Egger
EggerObject <- mr_egger(MRInputObject,
                        robust = FALSE,
                        penalized = FALSE,
                        correl = FALSE,
                        distribution = "normal",
                        alpha = 0.05)
EggerObject <- mr_egger(mr_input(bx = MR$ExpBeta,
                                 bxse = MR$ExpSE,
                                 by = MR$OcsBeta,
                                 byse = MR$OcsSE))
EggerObject

#create plot
mr_plot(mr_input(bx = MR$ExpBeta,
                 bxse = MR$ExpSE,
                 by = MR$OcsBeta,
                 byse = MR$OcsSE),
                 error = TRUE, orientate = FALSE, line = "egger", interactive = FALSE)


MRAllObject_egger <- mr_allmethods(MRInputObject, method = "ivw")
MRAllObject_egger
mr_plot(MRAllObject_all)

#MR IVW 
mr_ivw(MRInputObject)

mr_funnel(mr_input(bx = MR1$ExpBeta,
                   bxse = MR1$ExpSE,
                   by = MR1$OutBeta,
                   byse = MR1$OutSE))

devtools::install_github("rondolab/MR-PRESSO")


###########################

# use cooks distance to remove the most influential snps to be as outliers
mod <- lm(MR$ExpBeta~ MR$OutBeta, data = MR)
cooksd <- cooks.distance(mod)

# Plot the Cook's Distance using the traditional 4/n criterion
sample_size <- nrow(MR)
plot(cooksd, pch="*", cex=2, main="Influential Obs by Cooks distance")

influential <- as.numeric(names(cooksd)[(cooksd > (4/sample_size))])

MR_influential <- MR[-influential, ]
MR1 <- MR_influential
MRInputObject <- mr_input(bx = MR1$ExpBeta,
                          bxse = MR1$ExpSE,
                          by = MR1$OutBeta,
                          byse = MR1$OutSE)
mr_ivw(MRInputObject)
EggerObject <- mr_egger(MRInputObject,
                        robust = FALSE,
                        penalized = FALSE,
                        correl = FALSE,
                        distribution = "normal",
                        alpha = 0.05)
EggerObject 
mr_plot(mr_input(bx = MR1$ExpBeta,
                 bxse = MR1$ExpSE,
                 by = MR1$OcsBeta,
                 byse = MR1$OcsSE),
        error = TRUE, orientate = FALSE, line = "ivw", interactive = FALSE)
IVWObject <- mr_ivw(MRInputObject,
                        robust = FALSE,
                        penalized = FALSE,
                        correl = FALSE,
                        distribution = "normal",
                        alpha = 0.05)

mr_plot(mr_input(IVWObject))


MRAllObject_ivw <- mr_allmethods(MRInputObject, method = "ivw")
mr_plot(MRAllObject_ivw)
