install.packages("qqman",repos="http://cran.cnr.berkeley.edu/",lib="~" ) # location of installation can be changed but has to correspond with the library location 
library("qqman",lib.loc="~") 
results_lin <- read.table("linear_results.assoc_2.linear", head=TRUE)
jpeg("QQ-Plot_linear.jpeg")
qq(results_log$P, main = "Q-Q plot of GWAS p-values : linear")
dev.off()



