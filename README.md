# APOBEC3B in TCGA-UCEC: Exploratory Analysis

This repository contains the R scripts and input data used for the exploratory analysis of APOBEC3B expression in TCGA endometrial carcinoma.

Supports the review manuscript: "APOBEC3B in Endometrial Carcinoma" (Cancer Pathogenesis and Therapy; manuscript CMACPT-D-26-00113R1).

## Data sources

### Clinical data
- File: `cbio_clinical_data_1.xlsx`
- Sheet: `clinical data`
- Source: cBioPortal TCGA-UCEC PanCancer Atlas study (`ucec_tcga_pan_can_atlas_2018`).
- Original clinical dataset: 500 records.
- Source: https://www.cbioportal.org

### APOBEC3B expression data
- File: `cbio_clinical_data_1.xlsx`
- Sheet: `protein exp`
- Source: UCSC Xena TCGA Hub.
- Expression measurement: APOBEC3B mRNA expression measured using Illumina HiSeq.
- The project documentation records a download date of 15 September 2026 and describes the values as log2-scale expression.
- The original worksheet name is `protein exp`, but the data represent mRNA expression, not protein expression.
- The downloaded expression file includes supplied high/low classification labels.

The exact original Xena dataset identifier, version and transformation formula have not been independently verified from the archived download metadata.

Source: https://xenabrowser.net

## Sample derivation

The expression dataset contained 189 samples:
- 175 primary tumour samples
- 13 solid-tissue normal samples
- 1 recurrent tumour sample

Primary tumour expression records were matched to clinical records using sample identifiers.

- Matched primary tumour samples: 145
- Matched samples without molecular subtype annotation: 6
- Final subtype-stratified cohort: 139

Final molecular subtype distribution:
- POLE: 14
- MSI: 35
- CN-low: 24
- CN-high: 66

No duplicate patients were identified in the matched analysis cohort.

## APOBEC3B high/low classification

The high/low labels were supplied in the downloaded expression dataset and were not recalculated using the median of the final cohort.

- High expression: values >= 7.882
- Low expression: values <= 7.861
- Final cohort: 74 high and 65 low.

Continuous APOBEC3B expression values were used in the primary subtype-stratified Cox regression models.

The supplied high/low classification was used for Kaplan–Meier and log-rank comparisons and pooled adjusted Cox models.

A separate median-based classification was also evaluated as a sensitivity analysis:
- Cohort median: 7.989
- Low: 69
- High: 70

## Analysis workflow

Run the scripts in the following order using R, with the working directory set to this repository folder:

1. `step0_excel_to_csv.R`
   - Imports the two Excel worksheets.
   - Exports the clinical and expression data as CSV files.

2. `A3B_UCEC_analysis_subtype.R`
   - Performs subtype-stratified analyses.
   - Generates survival analyses, Cox regression outputs and figures.

3. `A3B_reviewer_additions.R`
   - Performs Kruskal–Wallis and Dunn-Holm analyses.
   - Evaluates continuous APOBEC3B hazard ratios.
   - Performs exploratory subtype interaction analyses.
   - Performs pooled adjusted Cox regression.
   - Reports R session information.

## Statistical analyses

The final cohort included 139 samples.

Analyses included:
- Comparison of APOBEC3B expression across molecular subtypes using the Kruskal–Wallis test and Dunn's post-hoc test with Holm adjustment.
- Kaplan–Meier survival estimates and log-rank comparisons using the supplied high/low expression groups.
- Primary Cox regression models using continuous APOBEC3B expression, stratified by molecular subtype.
- Exploratory APOBEC3B-by-subtype interaction analyses.
- Pooled adjusted Cox models using supplied high/low expression classification, adjusted for age, grade, histology and radiotherapy.
- Median-based expression classification as a sensitivity analysis.
- Subtype-specific Spearman correlation analyses between APOBEC3B expression and tumour mutational burden.

The primary subtype-stratified Cox models included:
- Overall survival (OS): 25 events.
- Progression-free interval (PFS): 35 progression events.

For PFS, documented progression was coded as the event; patients without documented progression were censored.

## Main statistical findings

- APOBEC3B expression differed across molecular subtypes (Kruskal–Wallis P = 0.0109).
- The Dunn-Holm comparison identified a significant difference between CN-high and CN-low subtypes (adjusted P = 0.0181).
- Continuous APOBEC3B expression was not significantly associated with OS or PFS in the primary subtype-stratified Cox models.
- Exploratory interaction testing excluding POLE showed a nominal interaction for PFS (P = 0.0356), but not OS (P = 0.5833).
- Subtype-specific survival comparisons and adjusted models should be interpreted cautiously because of limited event numbers.
- No multiplicity correction was applied to the survival subgroup comparisons.
## Figures

The following figures are provided in this repository:

1. **A3B_by_subtype_boxplot.png** – Distribution of APOBEC3B mRNA expression across the four TCGA-UCEC molecular subtypes.
2. **A3B_OS_KM_by_subtype.png** – Kaplan–Meier overall survival curves according to APOBEC3B expression groups within each molecular subtype.
3. **A3B_PFS_KM_by_subtype.png** – Kaplan–Meier progression-free survival curves according to APOBEC3B expression groups within each molecular subtype.
4. **A3B_vs_TMB_by_subtype.png** – Relationship between APOBEC3B expression and tumour mutational burden across molecular subtypes.
## Limitations

All analyses are exploratory. The relatively small number of survival events limits the precision of subgroup estimates. The findings should not be interpreted as establishing APOBEC3B as an independent prognostic or predictive biomarker.

No CD8 infiltration analysis was performed because CD8 data were unavailable in the analysed input files.

## Software

R version 4.6.1.

R packages used across the analyses include `dplyr`, `ggplot2`, `survival`, `survminer`, `ggpubr`, `broom`, `tibble` and `rstatix`.
