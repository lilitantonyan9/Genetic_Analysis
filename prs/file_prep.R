library(data.table)

# Read in file
dat <- read.table("~/path/mydata8.het")
# Get samples with F coefficient within 3 SD of the population mean

m <- mean(dat$V6) 
s <- sd(dat$V6) 

valid <- subset(dat, F <= m+3*s & F >= m-3*s) 
write.table(valid[,c(1,2)], "mydata.valid.sample", quote=F, row.names=F) 


base <- read.table("~/path/base_summary_stats.txt", header=T)

colnames (base)
colnames(base) <- c("CHR", "BP", "SNP", "A1", "A2", "FREQ","BETA","SE","P", "N")

#bim file of our mydata
bim <- read.table("~/path/mydata8.bim", header=T)
#a1b <- sqldf("select * from b join a1 on a1.SNP=b.SNP")

qc <- read.table("~/mydata8.snplist", header=F)


#merge target and base datasets using the column names
info <- merge(bim, base, by.bim = c("SNP", "CHR", "BP"))
info <- info[info$SNP %in% qc$V1,]

#if needed use the compelment alleles
complement <- function(x) {
  switch (
    x,
    "A" = "T",
    "C" = "G",
    "T" = "A",
    "G" = "C",
    return(NA)
  )
}

info.match <- subset(info, A1 == B.A1 & A2 == B.A2)

info$C.A1 <- sapply(info$B.A1, complement)
info$C.A2 <- sapply(info$B.A2, complement)
info.complement <- subset(info, A1 == C.A1 & A2 == C.A2)


info.recode <- subset(info, A1 == B.A2 & A2 == B.A1)
recode.snps <- bim$SNP %in% info.recode$SNP
tmp <- bim[recode.snps,]$B.A1
bim[recode.snps,]$B.A1 <- bim[recode.snps,]$B.A2
bim[recode.snps,]$B.A2 <- tmp

info.crecode <- subset(info, A1 == C.A2 & A2 == C.A1)
write.table(
  bim[,c("SNP", "B.A1")],
  "cbcl.a1",
  quote = F,
  row.names = F,
  col.names = F,
  sep="\t"
)

#check for mismatch
mismatch <-bim$SNP[!(bim$SNP %in% info.match$SNP |
            bim$SNP %in% info.complement$SNP | 
            bim$SNP %in% info.recode$SNP |
            bim$SNP %in% info.crecode$SNP)]

write.table(
  mismatch,
  "mydata8.mismatch",
  quote = F,
  row.names = F,
  col.names = F)

format(base$BP,scientific = FALSE)
write.table(
  base,
  "base_file.txt",
  quote = F,
  row.names = F,
  col.names = T)

