./plink --bfile mydata --exclude Exclude-mydata-HRC.txt --make-bed --out TEMP1
./plink --bfile TEMP1 --update-map Chromosome-mydata-HRC.txt --update-chr --make-bed --out TEMP2
./plink --bfile TEMP2 --update-map Position-mydata-HRC.txt --make-bed --out TEMP3
./plink --bfile TEMP3 --flip Strand-Flip-mydata-HRC.txt --make-bed --out TEMP4
./plink --bfile TEMP4 --reference-allele Force-Allele1-mydata-HRC.txt --make-bed --out mydata-impute
./plink --bfile mydata-impute --reference-allele Force-Allele1-mydata-HRC.txt --make-bed --chr 1 --out mydata-impute-chr1
./plink --bfile mydata-impute --reference-allele Force-Allele1-mydata-HRC.txt --make-bed --chr 2 --out mydata-impute-chr2
./plink --bfile mydata-impute --reference-allele Force-Allele1-mydata-HRC.txt --make-bed --chr 3 --out mydata-impute-chr3
./plink --bfile mydata-impute --reference-allele Force-Allele1-mydata-HRC.txt --make-bed --chr 4 --out mydata-impute-chr4
./plink --bfile mydata-impute --reference-allele Force-Allele1-mydata-HRC.txt --make-bed --chr 5 --out mydata-impute-chr5
./plink --bfile mydata-impute --reference-allele Force-Allele1-mydata-HRC.txt --make-bed --chr 6 --out mydata-impute-chr6
./plink --bfile mydata-impute --reference-allele Force-Allele1-mydata-HRC.txt --make-bed --chr 7 --out mydata-impute-chr7
./plink --bfile mydata-impute --reference-allele Force-Allele1-mydata-HRC.txt --make-bed --chr 8 --out mydata-impute-chr8
./plink --bfile mydata-impute --reference-allele Force-Allele1-mydata-HRC.txt --make-bed --chr 9 --out mydata-impute-chr9
./plink --bfile mydata-impute --reference-allele Force-Allele1-mydata-HRC.txt --make-bed --chr 10 --out mydata-impute-chr10
./plink --bfile mydata-impute --reference-allele Force-Allele1-mydata-HRC.txt --make-bed --chr 11 --out mydata-impute-chr11
./plink --bfile mydata-impute --reference-allele Force-Allele1-mydata-HRC.txt --make-bed --chr 12 --out mydata-impute-chr12
./plink --bfile mydata-impute --reference-allele Force-Allele1-mydata-HRC.txt --make-bed --chr 13 --out mydata-impute-chr13
./plink --bfile mydata-impute --reference-allele Force-Allele1-mydata-HRC.txt --make-bed --chr 14 --out mydata-impute-chr14
./plink --bfile mydata-impute --reference-allele Force-Allele1-mydata-HRC.txt --make-bed --chr 15 --out mydata-impute-chr15
./plink --bfile mydata-impute --reference-allele Force-Allele1-mydata-HRC.txt --make-bed --chr 16 --out mydata-impute-chr16
./plink --bfile mydata-impute --reference-allele Force-Allele1-mydata-HRC.txt --make-bed --chr 17 --out mydata-impute-chr17
./plink --bfile mydata-impute --reference-allele Force-Allele1-mydata-HRC.txt --make-bed --chr 18 --out mydata-impute-chr18
./plink --bfile mydata-impute --reference-allele Force-Allele1-mydata-HRC.txt --make-bed --chr 19 --out mydata-impute-chr19
./plink --bfile mydata-impute --reference-allele Force-Allele1-mydata-HRC.txt --make-bed --chr 20 --out mydata-impute-chr20
./plink --bfile mydata-impute --reference-allele Force-Allele1-mydata-HRC.txt --make-bed --chr 21 --out mydata-impute-chr21
./plink --bfile mydata-impute --reference-allele Force-Allele1-mydata-HRC.txt --make-bed --chr 22 --out mydata-impute-chr22
./plink --bfile mydata-impute --reference-allele Force-Allele1-mydata-HRC.txt --make-bed --chr 23 --out mydata-impute-chr23
rm TEMP*
