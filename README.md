# PTGES3 immunohistochemistry in hepatocellular carcinoma

Supporting material for the authors’ review of the paired tissue microarray comparison in Figure 1d of [Wang et al., Molecular Biomedicine (2026)](https://doi.org/10.1186/s43556-026-00431-6).

**Status.** This collection documents a proposed correction to the quantitative panel. The authors identified a match between a sequence of original tumor scores and random-number generator output. The historical scores are included for transparency and should not be used as measurements of staining. The new analysis uses H-scores derived from the archived images.

## View the scoring report

[Open the lightweight PDF](TMA_self_test_graph.pdf) · [Browse individual pages](report/README.md) · [Download the original PDF](https://raw.githubusercontent.com/wangnianfei/PTGES3-Fig1d/ea8aa2ca729f41a003b48073833fff9e39767712/TMA_self_test_graph.pdf) · [Whole-slide scan and field coordinates](https://github.com/wangnianfei/PTGES3-Fig1d/releases/tag/wsi-v1)

The lightweight PDF uses lower-resolution images for browsing. For detailed inspection, use the unchanged original in the `original` folder or the [three six-page PDFs](report/README.md#smaller-pdf-files).

## Files

| File | Purpose |
| --- | --- |
| [TMA_original_images](TMA_original_images/) | 175 JPEG images, one per available tissue core, named by array position. These are image exports, not native whole-slide scanner files. |
| [TMA_original_test_data.xlsx](TMA_original_test_data.xlsx) | Historical score extract for 87 records. The first two columns identify the tumor and adjacent cores. The p23_t and p23_n columns contain their historical scores. |
| [Fig1d_in_paper.tif](Fig1d_in_paper.tif) | Reference plot for the historical comparison of 87 pairs. Only the quantitative panel is shown. |
| [TMA_self_test_graph.pdf](TMA_self_test_graph.pdf) | Browser copy with the same text and all 175 fields. Images are downsampled for display. |
| [original/TMA_self_test_graph.pdf](https://raw.githubusercontent.com/wangnianfei/PTGES3-Fig1d/ea8aa2ca729f41a003b48073833fff9e39767712/TMA_self_test_graph.pdf) | Illustrated 18-page report covering all 90 planned pairs. It shows available images, per-core measurements and missing positions. |
| [TMA_self_test_data.xlsx](TMA_self_test_data.xlsx) | Reanalysis workbook with the 86 complete pairs, all 180 array positions, the 90-pair overview and summary statistics. |
| [Fig1d_corrected.tif](Fig1d_corrected.tif) | Proposed replacement plot for the paired comparison of H-scores in 86 complete pairs. |

## Reading the data

T denotes tumor tissue. AT in the plots and AN in the tables both denote adjacent non-tumor tissue. Match records by core identifiers. The historical extract is rounded to two decimal places and ordered differently from the full-precision analysis file. Its rows cannot be used to reproduce the original sequence match in order. The historical scores and the new H-scores have different scales.

Images are missing for A1, A15, A16, D18 and I11. Of 90 planned pairs, 86 have both images, three have only one and one has neither. Of the 87 available tumor cores, D17 lacks a matching adjacent image. The historical table lists a score of 2.35 for D18. This value cannot be verified from the archived images. The reanalysis marks D18 as missing and excludes the D17/D18 pair from the paired comparison. No missing score was imputed.

## Checking the comparison

The workbook describes hematoxylin–DAB color deconvolution using the [Ruifrok–Johnston method](https://pubmed.ncbi.nlm.nih.gov/11531144/), followed by per-core scoring. For the 86 complete pairs, mean H-scores are 65.37 in tumors and 51.74 in adjacent tissue. The mean paired difference is 13.63 points (95% CI 8.82 to 18.45, two-sided paired t-test, P = 2.24 × 10⁻⁷). Tumor scores are higher in 63 pairs.

Download the repository using **Code → Download ZIP** and extract it. With R and the readxl package installed, run the following from the extracted folder.

```sh
Rscript --vanilla verify_Fig1d.R
```

The [script](verify_Fig1d.R) checks the core identifiers, pairings, workbook scores and image filenames, then repeats the statistical comparisons. It starts from the recorded H-scores. It does not compute scores from pixels or assess survival outcomes.

[SHA256SUMS.txt](SHA256SUMS.txt) lists checksums for the source materials, browser PDF and verification script. To verify them on macOS, run `shasum -a 256 -c SHA256SUMS.txt` in the same folder.
