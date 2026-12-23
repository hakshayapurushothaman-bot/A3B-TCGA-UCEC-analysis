# APOBEC3B Analysis in TCGA-UCEC

## Project overview

This repository contains the data provenance documentation, expression-data reconstruction, clinical data, analysis scripts and results for the investigation of APOBEC3B expression in TCGA uterine corpus endometrial carcinoma (UCEC).

The revised analysis uses the complete available UCSC Xena TCGA-UCEC expression sample set, followed by primary-tumour selection and matching with clinical and molecular subtype information.

## 1. Data sources and provenance

### 1.1 Clinical data

Clinical characteristics, molecular subtype annotations, tumour mutational burden (TMB) and survival variables were obtained from the TCGA Uterine Corpus Endometrial Carcinoma PanCancer Atlas study in cBioPortal.

- **Study ID:** `ucec_tcga_pan_can_atlas_2018`
- **Download date:** 15 September 2026
- **Records:** 500

cBioPortal is a dynamically maintained resource. Therefore, the clinical dataset is identified by its study ID and download date rather than being described as a version-fixed dataset.

Source: https://www.cbioportal.org

The original cBioPortal export query settings were not retained. The available clinical workbook and subsequent audit scripts document the data used in the revised analysis but do not establish the exact original export parameters.

### 1.2 APOBEC3B expression data

APOBEC3B mRNA expression data were obtained from the UCSC Xena TCGA Hub.

| Dataset characteristic | Description |
|---|---|
| Dataset ID | `TCGA.UCEC.sampleMap/HiSeqV2` |
| Dataset name | `TCGA_UCEC_exp_HiSeqV2` |
| Dataset version | `2017-10-13` |
| Hub | `https://tcga.xenahubs.net` |
| Platform | `IlluminaHiSeq_RNASeqV2` |
| Data level | TCGA Level 3 gene-level RSEM-normalised counts |
| Transformation | `log2(norm_count + 1)` |
| RNA type | polyA+ |
| Data producer | University of North Carolina TCGA Genome Characterization Center |
| Processing | UCSC Xena TCGAscript, dated 13 October 2017 |
| Dataset dimensions | 20,531 gene identifiers × 201 samples |

The Xena metadata describes a browser visualisation procedure in which gene values may be centred by subtracting the gene mean. This visualisation procedure is distinguished from the downloaded expression matrix.

**Clarification of the historical workbook:** The worksheet named `protein exp` contains APOBEC3B mRNA expression data, not protein expression. The original worksheet name has been retained for traceability.

The original Xena export query and browser-filter settings used to generate the historical workbook were not preserved. Consequently, the precise procedure used to select its 189 expression records cannot be established. Manual truncation, browser filtering or another sample-selection procedure cannot be confirmed or excluded.

Subsequent audit scripts document the Xena hub, dataset identifier, APOBEC3B retrieval and sample-level reconciliation procedures used during the revised analysis. These scripts describe the reconstructed workflow and do not establish the original export settings.

Source: https://xenabrowser.net

## 2. Historical and complete dataset reconciliation

The complete Xena dataset contains 201 samples, whereas the historical expression workbook contained 189 samples.

| Sample category | Complete Xena dataset | Historical workbook |
|---|---:|---:|
| Primary tumours | 176 | 175 |
| Normal tissue | 24 | 13 |
| Recurrent tumour | 1 | 1 |
| **Total** | **201** | **189** |

Twelve samples present in the complete Xena dataset were absent from the historical workbook: 11 normal samples and one primary tumour (`TCGA-AJ-A3BH-01`).

An audit comparing the historical workbook with the available Xena sample list showed that the workbook did not correspond to a simple extraction of the first 189 samples. The omitted samples were distributed across the retrieved Xena sample order. The historical workbook was arranged in descending order of APOBEC3B expression.

However, the original export and intermediate processing records were unavailable. Therefore, the exact reason for the 12 omissions remains undetermined.

## 3. Expression-data reconstruction and validation

The revised expression dataset was independently reconstructed from the complete Xena sample set using the Xena hub and the APOBEC3B probe. The historical workbook was not used to generate the complete expression input.

The sample-level reconciliation confirmed:

- All 175 historical primary-tumour samples were retained.
- All 175 historical primary-tumour expression values matched exactly in the revised input.
- All 175 historical high/low classifications were preserved.
- One additional primary tumour, `TCGA-AJ-A3BH-01`, was included.
- The additional tumour had an APOBEC3B expression value of 9.234 and was classified as high expression.

### 3.1 Comparison with the archived Xena matrix

All 189 historical workbook sample identifiers were present in the archived Xena matrix.

- 175 of 189 expression values matched after rounding archived matrix values to three decimal places.
- Fourteen values differed at this precision.
- Nine differences exceeded 0.00051 in absolute magnitude.
- The maximum absolute difference was 0.0047.

### 3.2 Comparison with the live Xena source

All 189 historical workbook expression values matched the corresponding live Xena API values exactly.

The archived-matrix comparison and live-source comparison are reported separately because they showed different levels of agreement. The revised expression input was independently generated from the complete Xena sample set, and the historical primary-tumour values and classifications were reproduced exactly.

## 4. Revised analytical cohort

The complete Xena dataset contained 176 primary tumours. Of these:

- 146 matched the cBioPortal clinical dataset.
- 30 could not be matched using the retained sample identifiers.
- Six matched records lacked molecular subtype annotations.

The final expression, molecular-subtype and TMB cohort comprised 140 patients.

| Molecular subtype | Number of patients |
|---|---:|
| POLE | 14 |
| MSI | 36 |
| CN-low | 24 |
| CN-high | 66 |
| **Total** | **140** |

Overall survival (OS) and progression-free survival (PFS) analyses included 139 patients because one patient lacked the required follow-up time. Zero-time observations were retained, and one sample per patient was included.

The final analytical cohort was determined by primary tumour status, clinical matching, molecular subtype availability and endpoint completeness.

## 5. Repository contents

The repository includes:

| File | Description |
|---|---|
| `cbio_clinical_data_1.xlsx` | Original clinical and expression workbook |
| `DATA_DICTIONARY.md` | Description of workbook sheets and variables |
| `CHECKSUMS.sha256` | SHA-256 checksum manifest |
| `TCGA.UCEC.sampleMap_HiSeqV2.gz` | Archived Xena expression matrix |
| `TCGA.UCEC.sampleMap_HiSeqV2.json` | Archived Xena dataset metadata |
| Analysis scripts | Expression reconstruction, sample reconciliation and statistical analysis |
| Analysis outputs | Revised cohort tables, statistical results and figures |

The data dictionary describes the variables retained in both workbook sheets and clarifies that the worksheet named `protein exp` contains RNA expression data.

## 6. Repository history and reproducibility

The following historical commits document important stages of the analysis and data provenance work:

| Repository update | Commit SHA |
|---|---|
| Original analysis snapshot | `324d822792dacda6f5af3ebccee544b6c286c9c2` |
| Provenance documentation and checksum records | `3a36f5601d104ab9d4339dfc1e7de7dcdd570cc1` |
| Archived Xena expression matrix and metadata | `22203a32a506f4f4ecfd306bc36fcefc999ad1dc` |

The GitHub commit history provides immutable references to subsequent repository updates. The final revised repository state should be cited using the full commit SHA displayed on its corresponding GitHub commit page.

Repository: https://github.com/hakshayapurushothaman-bot/A3B-TCGA-UCEC-analysis

## 7. SHA-256 checksums

The following checksums are recorded in `CHECKSUMS.sha256`.

| File | SHA-256 |
|---|---|
| Clinical workbook | `acc9c6d0bd3db3bb67bd5b44514e363f8da58929a1f1a27cf9b7938dea937461` |
| Data dictionary | `9e84880edea74433d804e0a2a0037ccff0f137e6626491b25e8ca3cd6d45ec01` |
| Archived Xena expression matrix | `DEEA9885F872EBA1A27017B52612F310444C0470A4E1815BDA1ED91901C64F92` |
| Archived Xena metadata | `B0282E619CACEBE96741D7200A9D9DBBA4BE55A11410C0DFB7C557DB598FF6` |

These SHA-256 values allow users to verify the integrity of the corresponding source files.

## 8. Data provenance limitations

The original cBioPortal and Xena export query settings and intermediate sample-selection records were not retained and therefore could not be recovered.

The reason for the 12 samples absent from the historical expression workbook also remains undetermined. Neither browser filtering nor manual truncation can be established from the available records.

These limitations are explicitly acknowledged rather than inferred. The revised analysis uses the complete available Xena expression sample set, with subsequent sample selection, clinical matching, molecular subtype assignment and endpoint eligibility documented in the analysis scripts.
