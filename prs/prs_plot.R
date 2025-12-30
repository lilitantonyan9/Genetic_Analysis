library(ggplot2)

# Your data
df <- data.frame(
  Phenotype = c("Phenotype1", "Phenotype2", "Phenotype3"),
  Full_R2 = c(N1, N2, N3),
  PRS_R2 = c(N1, N2, N3)
)
#N1, N2, N4 are R2 values from the regression model from previous step


# Calculate the remainder of variance explained (Full - PRS)
df$Other_R2 <- df$Full_R2 - df$PRS_R2

df$Phenotype <- factor(df$Phenotype, levels = unique(df$Phenotype))


# Convert to long format for stacked plot
library(tidyr)
df_long <- pivot_longer(df, cols = c("PRS_R2", "Other_R2"),
                        names_to = "Component", values_to = "R2")

# Plot stacked bar chart
ggplot(df_long, aes(x = Phenotype, y = R2, fill = Component)) +
  geom_bar(stat = "identity", width = 0.7) +
  coord_flip() +
  scale_x_discrete(limits = rev(levels(df$ROI))) +
  
  scale_fill_manual(values = c("Other_R2" = "skyblue3", "PRS_R2" = "#fdbf6f"),
                    labels = c(" Full R²", "PRS R²")) +
  labs(x = "Phenotypes", y = "Variance explained R² (%)", 
      
       title = "Variance explained by PRS contribution within Full Model") +
  theme_minimal(base_size = 13) +
  theme(panel.grid.major.y = element_blank(),
        legend.position = "top")

