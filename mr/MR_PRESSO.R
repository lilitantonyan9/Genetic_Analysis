###MR Validation using MR-PRESSO#####


library(MRPRESSO)
MR <- read.table("/path/MR_file.txt", header =T)
Mr <- as.data.frame(MR1)
mr_presso(BetaOutcome = "OutBeta", BetaExposure = "ExpBeta", SdOutcome = "OutSE", SdExposure = "ExpSE", OUTLIERtest = TRUE, DISTORTIONtest = TRUE, data = Mr, NbDistribution = 2200,  SignifThreshold = 0.2)

# Run MR-PRESSO on a multi-variable MR (MMR) model specifying several exposures
#mr_presso(BetaOutcome = "Y_effect", BetaExposure = c("E1_effect", "E2_effect"), SdOutcome = "Y_se", SdExposure = c("E1_se", "E2_se"), OUTLIERtest = TRUE, DISTORTIONtest = TRUE, data = SummaryStats, NbDistribution = 1000,  SignifThreshold = 0.05)


