Genetic Analysis Pipeline
Modular pipelines for QC, Imputation, GWAS, post-GWAS, gene-based, gene-set analysis, polygenic risk scoring, and mendelian randomization, with emphasis on QC, PRS, and reproducibility.

It includes using shell and R scripts.


The analysis pipeline starts with 
	- Imputation: SNPImputation/SnpImpute.txt
	- GWAS Quality controls: gwas_qc/Gwas_qc_steps.txt
	- GWAS Association: gwas_qc/association.txt
	- Population Stratification: gwas_qc/MDS.txt
	- Post-GWAS Analysis: post_gwas/gene_based.txt
	- PRS Analysis: prs/PRS_analysis.txt
	- Mendelian Randomization (MR) Analysis: mr/mr_steps.txt
