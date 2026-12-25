# Reproduce the score-level comparison for the proposed revision of Fig. 1d.
# From the folder with the workbook, run Rscript verify_Fig1d.R
# Alternatively pass the workbook path as the first argument.
# This script does not extract H-scores from images or verify patient linkage.
if (!requireNamespace("readxl", quietly = TRUE)) stop("Install the R package readxl.")
args <- commandArgs(trailingOnly = TRUE)
path <- if (length(args)) args[1] else "TMA_self_test_data.xlsx"
cores <- readxl::read_excel(path, sheet = "All_180_Cores_175Scored", na = "NA")
pairs <- readxl::read_excel(path, sheet = "All_90_Pairs_Overview", na = "NA")
reported <- readxl::read_excel(path, sheet = "Paired_86_Complete", na = "NA")
ids <- c(pairs$Tumor_Core, pairs$AN_Core)
stopifnot(!anyDuplicated(cores$Core_ID), !anyDuplicated(ids),
          !anyDuplicated(pairs$Pair_ID), setequal(ids, cores$Core_ID))
tumor <- match(pairs$Tumor_Core, cores$Core_ID)
adjacent <- match(pairs$AN_Core, cores$Core_ID)
stopifnot(all(cores$Group[tumor] == "T"), all(cores$Group[adjacent] == "AN"),
          all((cores$Status == "Scored") == is.finite(cores$H_Score)))
Tscore <- cores$H_Score[tumor]
Ascore <- cores$H_Score[adjacent]
keep <- is.finite(Tscore) & is.finite(Ascore)
# The complete-pair sheet is ordered differently and omits Pair_ID.
keys <- paste(pairs$Tumor_Core, pairs$AN_Core, sep = "/")
reported_keys <- paste(reported$Tumor_Core, reported$AN_Core, sep = "/")
stopifnot(!anyDuplicated(reported_keys), setequal(keys[keep], reported_keys))
reported <- reported[match(keys[keep], reported_keys), ]
stopifnot(identical(Tscore, pairs$H_Score_T), identical(Ascore, pairs$H_Score_AN),
          identical(Tscore[keep], reported$H_Score_T),
          identical(Ascore[keep], reported$H_Score_AN),
          all(abs(Tscore[keep] - Ascore[keep] - reported$Delta_H_T_minus_AN) < 1e-8))
cat("Positions:", nrow(cores), "  Scored:", sum(!is.na(cores$H_Score)), "\n")
cat("Missing images:", cores$Core_ID[is.na(cores$H_Score)], "\n")
print(table(tumor_available = is.finite(Tscore), adjacent_available = is.finite(Ascore)))
image_dir <- file.path(dirname(path), "TMA_original_images")
if (dir.exists(image_dir)) {
  files <- list.files(image_dir, pattern = "\\.jpe?g$", ignore.case = TRUE)
  stopifnot(setequal(files, cores$Image_File[!is.na(cores$H_Score)]))
  cat("JPEG filenames agree with the score table.\n")
}
t <- Tscore[keep]
a <- Ascore[keep]
cat("Complete pairs:", length(t), " Tumor higher:", sum(t > a), "\n")
print(c(tumor_mean = mean(t), adjacent_mean = mean(a)))
print(t.test(t, a, paired = TRUE, alternative = "two.sided", conf.level = 0.95))
print(wilcox.test(t, a, paired = TRUE, alternative = "two.sided", exact = FALSE, correct = TRUE))
cat(R.version.string, " readxl", as.character(packageVersion("readxl")), "\n")
