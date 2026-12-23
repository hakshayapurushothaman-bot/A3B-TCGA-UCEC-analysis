# APOBEC3B Analysis in TCGA-UCEC

## 1. Project overview

This repository contains the data provenance documentation, expression-data reconstruction, clinical data, analysis scripts, and results for the investigation of *APOBEC3B* expression in TCGA uterine corpus endometrial carcinoma (UCEC).

The revised analysis uses the complete available UCSC Xena TCGA-UCEC expression sample set, followed by primary-tumor selection and matching with clinical and molecular subtype information.

## 2. Data sources and provenance

### 2.1 Clinical data

Clinical characteristics, molecular subtype annotations, tumor mutational burden (TMB), and survival variables were obtained from the TCGA Uterine Corpus Endometrial Carcinoma PanCancer Atlas study in cBioPortal.

- **Study ID:** `ucec_tcga_pan_can_atlas_2018`
- **Download date:** 15 September 2026
- **Clinical records:** 500 (CN-high: 146; MSI: 143; CN-low: 142; *POLE*: 47; missing subtype: 22)
- **Source:** https://www.cbioportal.org

cBioPortal is a dynamically maintained resource. Therefore, the study ID and download date are provided to identify the data source rather than describing it as a version-fixed dataset.

The original cBioPortal export query settings were not retained. The available clinical workbook and subsequent audit scripts document the data used in the revised analysis but do not establish the exact original export parameters.

### 2.2 APOBEC3B expression data

*APOBEC3B* mRNA expression data were obtained from the UCSC Xena TCGA Hub.

- **Hub:** `https://tcga.xenahubs.net`
- **Dataset ID:** `TCGA.UCEC.sampleMap/HiSeqV2`
- **Dataset name:** `TCGA_UCEC_exp_HiSeqV2`
- **Dataset version:** `2017-10-13`
- **Platform:** `IlluminaHiSeq_RNASeqV2`
- **Expression measure:** TCGA Level 3 gene-level RSEM-normalized counts
- **Transformation:** `log2(norm_count + 1)`
- **RNA type:** polyA+
- **Producer:** UNC TCGA Genome Characterization Center
- **Processing:** UCSC Xena TCGAscript dated 2017-10-13

Source: https://xenabrowser.net

The Xena metadata describes a browser visualization procedure in which gene values may be centered by subtracting the gene mean. This visualization procedure is distinguished from the downloaded expression matrix.

**Clarification of the historical workbook:** The worksheet named `protein exp` contains *APOBEC3B* mRNA expression data, not protein expression. The original worksheet name has been retained for traceability.

The original Xena export query and browser-filter settings used to generate the historical workbook were not preserved. Consequently, the precise procedure used to select its 189 expression records cannot be established. Manual truncation, browser filtering, or another sample-selection procedure cannot be confirmed or excluded.

## 3. Historical and complete dataset reconciliation

The complete Xena dataset contains 201 samples, whereas the historical expression workbook contained 189 samples.

The complete dataset included:

| Sample category | Number |
|---|---:|
| Primary tumors | 176 |
| Normal tissue | 24 |
| Recurrent tumor (`TCGA-BK-A139-02`) | 1 |
| **Total** | **201** |

The historical workbook contained:

| Sample category | Number |
|---|---:|
| Primary tumors | 175 |
| Normal tissue | 13 |
| Recurrent tumor | 1 |
| **Total** | **189** |

The sample-level audit identified 12 samples absent from the historical workbook: 11 normal samples and one primary tumor (`TCGA-AJ-A3BH-01`).

The historical workbook was ordered by *APOBEC3B* expression in descending order and did not represent a simple extraction of the first 189 samples from the retrieved Xena sample list.

However, the original export and intermediate processing records were unavailable. Therefore, the exact reason for the 12 omissions remains undetermined.

## 4. Expression-data reconstruction and validation

The revised expression dataset was independently reconstructed from the complete Xena sample set using the Xena hub and the *APOBEC3B* probe. The historical workbook was not used to generate the complete expression input.

The sample-level reconciliation confirmed:

- All 175 historical primary-tumor samples were retained.
- All 175 historical primary-tumor expression values matched exactly in the revised input.
- All 175 historical high/low classifications were preserved.
- One additional primary tumor, `TCGA-AJ-A3BH-01` (`UCEC_MSI`, grade 3), was included, with an expression value of 9.234 and a high-expression classification.

### 4.1 Comparison with the archived Xena matrix

All 189 historical workbook sample identifiers were present in the archived Xena matrix.

- 175 of 189 expression values matched after rounding archived matrix values to three decimal places.
- Fourteen values differed at this precision.
- Nine differences exceeded 0.00051 in absolute magnitude.
- The maximum absolute difference was 0.0047.

### 4.2 Comparison with the live Xena source

All 189 historical workbook expression values matched the corresponding live Xena API values exactly.

The archived-matrix comparison and live-source comparison are reported separately because they showed different levels of agreement. The revised expression input was independently generated from the complete Xena sample set, and the historical primary-tumor values and classifications were reproduced exactly.

## 5. Revised analytical cohort and endpoint reconciliation

The complete Xena dataset contained 176 primary tumors. Of these:

- 146 matched the cBioPortal clinical dataset (6 lacked a TCGA molecular subtype label).
- 30 could not be matched because **0/30** patient IDs (`TCGA-XX-XXXX`) appear in the harmonized 500-patient PanCancer Atlas clinical table (`TCGA_UCEC_30_unmatched_primary_barcodes.csv`; median *APOBEC3B* 8.304 [IQR 7.745–9.166] vs. 7.991 [IQR 7.072–8.755] among matched primary tumors).

The expression, molecular-subtype, and TMB tally from the complete 201-sample matrix comprised 140 patients:

| Molecular subtype | Expression/subtype tally (`n = 140`) | Survival cohort (`n = 139`) | OS events | PFI events |
|---|---:|---:|---:|---:|
| *POLE* | 14 | 14 | 0 | 1 |
| MSI | 36 | 35 | 5 | 8 |
| CN-low | 24 | 24 | 2 | 2 |
| CN-high | 66 | 66 | 18 | 24 |
| **Total** | **140** | **139** | **25** | **35** |

Overall survival (OS) and **progression-free interval (PFI)** analyses included **139 patients** identically across both the historical workbook and the 201-sample archived Xena matrix because `TCGA-AJ-A3BH-01` lacks recorded `OS_MONTHS` and `PFS_MONTHS` follow-up times in `ucec_tcga_pan_can_atlas_2018`. Patient-level endpoint reconciliation confirmed **0/139** event discordances between cBioPortal `PFS_STATUS` and Xena `PFI` (median time difference 0.41 days, max 2.80 days). Zero-time observations were retained, and one sample per patient was included.

Reverse Kaplan–Meier median follow-up: **OS 27.6 months**, **PFI 27.3 months** (`PFI_median_followup.csv`).

### Sensitivity analyses

- **Complete-case adjusted Cox (`n = 122`; 24 OS / 34 PFI events):** Excluded 17 cases (16 missing RT, 2 missing age; 1 overlap).
- **Median-split sensitivity (`7.989`):** `A3B_reviewer_additions.R` specifies a subtype-stratified Cox model (`+ strata(SUBTYPE)`) with strict `> median` vs. `≤ median` (OS HR 2.16 [95% CI 0.93–5.00], *P* = 0.073; PFI HR 1.12 [95% CI 0.57–2.21], *P* = 0.738), whereas an unstratified pooled model (`≥ 7.989` vs. `< 7.989`) yields OS HR 2.10 (0.92–4.78) and PFI HR 1.28 (0.66–2.49) — both consistently null.
- **Firth penalized partial-likelihood Cox (`Firth_penalized_Cox_sensitivity.csv`):** Resolves monotone likelihood in sparse subgroups (MSI OS [5 vs. 0 events]: HR 14.63 [95% profile PL CI 1.61–1,934.79], *P* = 0.013; MSI PFI [7 vs. 1]: HR 6.68 [1.41–64.66], *P* = 0.015; CN-low OS/PFI: HR 0.31; *POLE* PFI: HR 1.80).

## 6. Repository contents

| File | Description |
|---|---|
| `cbio_clinical_data_1.xlsx` | Original clinical and expression workbook |
| `DATA_DICTIONARY.md` | Description of workbook sheets and variables |
| `CHECKSUMS.sha256` | SHA-256 checksum manifest |
| `TCGA.UCEC.sampleMap_HiSeqV2.gz` | Archived Xena expression matrix (201 samples) |
| `TCGA.UCEC.sampleMap_HiSeqV2.json` | Archived Xena dataset metadata |
| `A3B_UCEC_analysis_subtype.R` | Primary subtype-stratified TCGA-UCEC analysis script |
| `A3B_reviewer_additions.R` | Supplementary Kruskal–Wallis/Dunn, adjusted Cox, and median-split sensitivity script |
| `TCGA_UCEC_30_unmatched_primary_barcodes.csv` | Complete list of the 30 unmatched Xena primary tumor barcodes and expression values |
| `Firth_penalized_Cox_sensitivity.csv` | Firth penalized partial-likelihood Cox regression sensitivity results for sparse subgroups |
| `Literature_Search_Audit_Summary.csv` | Archival PubMed (`P1–P12`), Scopus (4 exports), and Google Scholar (20-page) search/deduplication audit summary |
| Analysis outputs (`.csv`, `.txt`, `.png`) | Cohort tables, Cox/log-rank/interaction results, and figures |

The data dictionary describes the variables retained in both workbook sheets and clarifies that the worksheet named `protein exp` contains RNA expression data.

## 7. Repository history and reproducibility

The following commits document key stages of the analysis and data provenance work:

| Repository update | Commit SHA |
|---|---|
| Original analysis snapshot | `324d822792dacda6f5af3ebccee544b6c286c9c2` |
| Provenance documentation and checksum records | `3a36f5601d104ab9d4339dfc1e7de7dcdd570cc1` |
| Archived Xena expression matrix and metadata | `22203a32a506f4f4ecfd306bc36fcefc999ad1dc` |
| Clean README provenance documentation | `72103c0bbe361a6e856c40799091fd356b6366c7` |

The GitHub commit history provides immutable references to subsequent repository updates. The final revised repository state should be cited using the full 40-character commit SHA displayed on its corresponding GitHub commit page.

Repository: https://github.com/hakshayapurushothaman-bot/A3B-TCGA-UCEC-analysis

## 8. SHA-256 checksums

The following checksums are recorded in `CHECKSUMS.sha256`:

| File | SHA-256 |
|---|---|
| `cbio_clinical_data_1.xlsx` | `acc9c6d0bd3db3bb67bd5b44514e363f8da58929a1f1a27cf9b7938dea937461` |
| `DATA_DICTIONARY.md` | `9e84880edea74433d804e0a2a0037ccff0f137e6626491b25e8ca3cd6d45ec01` |
| `TCGA.UCEC.sampleMap_HiSeqV2.gz` | `DEEA9885F872EBA1A27017B52612F310444C0470A4E1815BDA1ED91901C64F92` |
| `TCGA.UCEC.sampleMap_HiSeqV2.json` | `B0282E619CACEBE96741D7200A9D9DBBA4BE55A11410C0DFB7C557DB598FF6` |

These SHA-256 values allow users to verify the integrity of the corresponding source files.

## 9. Data provenance limitations

The original cBioPortal and Xena export query settings and intermediate sample-selection records were not retained and therefore could not be recovered.

The reason for the 12 samples absent from the historical expression workbook also remains undetermined. Neither browser filtering nor manual truncation can be established from the available records.

These limitations are explicitly acknowledged rather than inferred. The revised analysis uses the complete available Xena expression sample set, with subsequent sample selection, clinical matching, molecular subtype assignment, and endpoint eligibility documented in the analysis scripts.
