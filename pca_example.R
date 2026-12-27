# PCA Example - Plant Breeding Practice
# Fahrettin - First GitHub Project

# 1. Ornek genotip verisi olustur (gercek veri yerine simdilik)
set.seed(123)
geno <- matrix(sample(0:2, 100*50, replace = TRUE), nrow = 100, ncol = 50)
colnames(geno) <- paste0("SNP", 1:50)
rownames(geno) <- paste0("Line", 1:100)

# 2. PCA yap
pca_result <- prcomp(geno, scale. = TRUE)

# 3. Sonuclari gor
summary(pca_result)

# 4. Grafik icin veriyi hazirla
pca_data <- as.data.frame(pca_result$x[, 1:2])

# 5. PCA grafigi ciz
plot(pca_data$PC1, pca_data$PC2,
     main = "PCA - Population Structure",
     xlab = "PC1",
     ylab = "PC2",
     pch = 19, col = "darkgreen")
