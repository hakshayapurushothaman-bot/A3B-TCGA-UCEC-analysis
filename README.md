## Data sources and provenance

### Clinical data

Clinical characteristics, molecular subtype annotations, tumour mutational burden and survival variables were obtained from the TCGA Uterine Corpus Endometrial Carcinoma PanCancer Atlas study in cBioPortal (study ID: `ucec_tcga_pan_can_atlas_2018`). The clinical workbook contains 500 patient records. The data were downloaded on 15 September 2026.

cBioPortal is a dynamically maintained resource; therefore, the study is identified by its study ID and download date rather than being described as a version-fixed resource.

Source: https://www.cbioportal.org

### APOBEC3B expression data

APOBEC3B mRNA expression was obtained from the UCSC Xena TCGA Hub. The archived dataset was independently retrieved for provenance assessment and comparison.

- Dataset ID: `TCGA.UCEC.sampleMap/HiSeqV2`
- Dataset name: `TCGA_UCEC_exp_HiSeqV2`
- Dataset version: `2017-10-13`
- Hub: `https://tcga.xenahubs.net`
- Platform: `IlluminaHiSeq_RNASeqV2`
- Data level: TCGA Level 3 gene-level RSEM-normalised counts
- Transformation: `log2(norm_count + 1)`
- RNA type: polyA+
- Data producer: University of North Carolina TCGA Genome Characterization Center
- Processing: UCSC Xena TCGAscript, dated 13 October 2017
- Dataset metadata: 20,531 gene identifiers across 201 samples.

The Xena metadata describes a default visualisation procedure in which gene values may be centred by subtracting the gene mean. This browser visualisation transformation should be distinguished from the original downloaded expression matrix.

The original workbook worksheet name, `protein exp`, has been retained for traceability; however, its contents represent APOBEC3B mRNA expression, not protein expression.

The original Xena export query and browser-filter settings used to prepare the retained workbook were not preserved. Therefore, the precise procedure by which the 189 expression records were selected cannot be established. Manual truncation or browser filtering cannot be confirmed or excluded.

Source: https://xenabrowser.net

### Sample reconciliation and analysis cohort

The complete UCSC Xena dataset contains 201 samples, comprising 176 primary tumours, 24 normal tissue samples and one recurrent tumour sample. The historical expression workbook contained 189 samples, including 175 primary tumours, 13 normal tissue samples and one recurrent tumour sample. Twelve samples present in the complete Xena dataset were absent from the historical workbook (11 normal samples and one primary tumour, TCGA-AJ-A3BH-01). The reason for these omissions could not be established from the retained export records.

All 175 historical primary-tumour samples were retained in the revised expression input. Their expression values and high/low classifications matched exactly. The additional primary tumour, TCGA-AJ-A3BH-01, had an APOBEC3B expression value of 9.234 and was classified as high expression.

Of the 176 primary tumours, 146 matched the cBioPortal clinical dataset, while 30 could not be matched using the retained identifiers. Six matched records lacked molecular subtype annotations. The final cohort comprised 140 patients eligible for expression, molecular-subtype and tumour mutational burden analyses: POLE (n = 14), MSI (n = 36), CN-low (n = 24) and CN-high (n = 66).

Overall survival (OS) and progression-free interval (PFI) analyses included 139 patients because one patient lacked the required follow-up time. Zero-time observations were retained. The analysis used one sample per patient.

### Reproducibility and file integrity

The repository includes the original analysis workbook, analysis scripts, data dictionary and SHA-256 checksums. The data dictionary describes the variables retained in both workbook sheets.

The original analysis snapshot is identified by commit SHA:

`324d822792dacda6f5af3ebccee544b6c286c9c2`

The SHA-256 checksums for the clinical workbook, data dictionary and archived Xena source files are recorded in `CHECKSUMS.sha256`. The Xena source matrix and metadata were independently downloaded, and their checksums were calculated to support source-file identification and integrity verification.

The original cBioPortal export query settings and original Xena export/filter settings were not retained and cannot be reconstructed from the archived workbook. These limitations are explicitly acknowledged rather than inferred.
