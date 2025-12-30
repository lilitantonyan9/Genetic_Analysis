library(bigsnpr)
library(bigreadr)

NCORES <- 6  # TO MODIFY

## Information for the variants provided in the LD reference
map_ldref <- readRDS(runonce::download_file("https://figshare.com/ndownloader/files/37802721",
dir = "tmp-data", fname = "map_hm3_plus.rds"))
#hapmap is downloaded now

#base data  
sumstats <- read.table("~/samples/base_file.txt", header = T)

colnames(sumstats) = c("chr", "pos", "snp","a0", "a1", "maf", "beta", "beta_se", "p", "n" )
sumstats$n_eff <- sumstats$n

info_snp <- snp_match(sumstats, map_ldref)
(info_snp <- tidyr::drop_na(tibble::as_tibble(info_snp)))

#Quality control
# better to use af of GWAS and INFO scores as well (then can use 0.7 instead of 0.5)

sd_ldref <- with(info_snp, sqrt(2 * af_UKBB * (1 - af_UKBB)))
sd_ss <- with(info_snp, 1 / sqrt(n_eff * beta_se^2 + beta^2))
sd_ss = sd_ss / quantile(sd_ss, 0.99) * sqrt(0.5)
#for binary traits this will be different



is_bad <-
  sd_ss < (0.5 * sd_ldref) | sd_ss > (sd_ldref + 0.1) | sd_ss < 0.05 | sd_ldref < 0.05

df_beta <- info_snp[!is_bad, ]


df_beta <- info_snp
library(ggplot2)
qplot(sd_ldref, sd_ss, color = is_bad, alpha = I(0.5)) +
  theme_bigstatsr() +
  coord_equal() +
  scale_color_viridis_d(direction = -1) +
  geom_abline(linetype = 2, color = "red") +
  labs(x = "Standard deviations derived from allele frequencies of the LD reference",
       y = "Standard deviations derived from the summary statistics",
       color = "Removed?")




#create the matrix

tmp <- tempfile(tmpdir = "tmp-data")

for (chr in 1:22) {
  
  cat(chr, ".. ", sep = "")
  
  ## indices in 'df_beta'
  ind.chr <- which(df_beta$chr == chr)
  ## indices in 'map_ldref'
  ind.chr2 <- df_beta$`_NUM_ID_`[ind.chr]
  ## indices in 'corr_chr'
  ind.chr3 <- match(ind.chr2, which(map_ldref$chr == chr))
  
  corr_chr <- readRDS(paste0("~/path/ldref_hm3_plus/LD_with_blocks_chr", chr, ".rds"))[ind.chr3, ind.chr3]
  
  if (chr == 1) {
    corr <- as_SFBM(corr_chr, tmp, compact = TRUE)
  } else {
    corr$add_columns(corr_chr, nrow(corr))
  }
}


# Heritability estimation of LD score regression
(ldsc <- with(df_beta, snp_ldsc(ld, ld_size = nrow(map_ldref),
                                chi2 = (beta / beta_se)^2,
                                sample_size = n_eff,
                                ncores = NCORES)))


h2_est <- ldsc[["h2"]]




# LDpred2-auto
multi_auto <- snp_ldpred2_auto(corr, df_beta, h2_init = h2_est,
                               vec_p_init = seq_log(1e-4, 0.2, length.out = 30),
                               allow_jump_sign = FALSE, shrink_corr = 0.95,
                               ncores = NCORES) # ~20 min

# Filter for best chains and average remaining ones
# -> the effects sizes of your polygenic score
(range <- sapply(multi_auto, function(auto) diff(range(auto$corr_est))))
(keep <- (range > (0.95 * quantile(range, 0.95))))

library(ggplot2)
auto <- multi_auto[[1]]  # first chain
plot_grid(
  qplot(y = auto$path_p_est) + 
    theme_bigstatsr() + 
    geom_hline(yintercept = auto$p_est, col = "blue") +
    scale_y_log10() +
    labs(y = "p"),
  qplot(y = auto$path_h2_est) + 
    theme_bigstatsr() + 
    geom_hline(yintercept = auto$h2_est, col = "blue") +
    labs(y = "h2"),
  ncol = 1, align = "hv"
)

beta_auto <- rowMeans(sapply(multi_auto[keep], function(auto) auto$beta_est))


library(bigsnpr)
#ukb <- snp_attach("data/UKBB_hm3_plus.rds")
snp_readBed("/path/mydata8.bed")
ukb <- snp_attach("/base_file.rds")
str(ukb, max.level = 2, strict.width = "cut")
G <- ukb$genotypes
map <- dplyr::transmute(ukb$map,
                        chr = as.integer(chromosome), pos = physical.pos,
                        a0 = allele1, a1 = allele2)  # reversed somehow..
map_pgs <- df_beta[1:4]; map_pgs$beta <- 1
map_pgs2 <- snp_match(map_pgs, map)

postp <- rowMeans(sapply(multi_auto[keep], function(auto) auto$postp_est))
qplot(y = postp, alpha = I(0.2)) + theme_bigstatsr()



pred_auto <- big_prodVec(G, beta_auto,
                               ind.col = df_beta[["_NUM_ID_"]],
                               ncores = NCORES)




pcor(pred_auto, y, NULL)^2
cor(pred_auto, y)

prs <- data.frame(pred_auto)

pred_scaled <- apply(prs, 2, sd)


final_pred_auto <- rowMeans(prs)
prs<- data.frame(final_pred_auto)

write.table(
 prs,
  "prs_scores.txt",
  quote = F,
  row.names = F,
  col.names = F
)
#this file now has prs scores for the analysis


#Follow to next steps
