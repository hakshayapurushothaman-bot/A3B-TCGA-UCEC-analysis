## Data sources and provenance

### Clinical data

Clinical characteristics, molecular subtype annotations, tumour mutational burden and survival variables were obtained from the TCGA Uterine Corpus Endometrial Carcinoma PanCancer Atlas study in cBioPortal (study ID: `ucec_tcga_pan_can_atlas_2018`). The clinical workbook contains 500 patient records. The data were downloaded on 15 September 2026. cBioPortal is a dynamically maintained resource; therefore, the study is identified by its study ID and download date rather than being described as a version-fixed resource.

Source: https://www.cbioportal.org

### APOBEC3B expression data

APOBEC3B mRNA expression was obtained from the UCSC Xena TCGA Hub:

- Dataset ID: `TCGA.UCEC.sampleMap/HiSeqV2`
- Dataset version: `2017-10-13`
- Hub: `https://tcga.xenahubs.net`
- Platform: Illumina HiSeq RNASeqV2
- Data level: Level 3 gene-level RSEM normalised counts
- Transformation: `log2(norm_count + 1)`
- Dataset metadata: 20,531 gene identifiers across 201 samples.

The dataset metadata identifies the expression measurements as RNA-sequencing data. The original workbook worksheet name, `protein exp`, has been retained, but its contents represent APOBEC3B mRNA expression, not protein expression.

The original Xena export query and browser-filter settings were not retained with the downloaded workbook. Consequently, the precise reason why the archived workbook contains 189 rather than all 201 samples cannot be established. Manual truncation or browser filtering cannot be confirmed or excluded.

Source: https://xenabrowser.net

### Sample reconciliation and analysis cohort

The Xena dataset metadata lists 201 samples: 176 primary tumour samples, 24 normal tissue samples and one recurrent tumour sample.

The retained expression workbook contains 189 samples: 175 primary tumour samples, 13 normal tissue samples and one recurrent tumour sample. Comparison of the sample barcodes confirmed that all 189 workbook samples occur in the Xena sample list. Twelve Xena samples were absent from the retained workbook: 11 normal tissue samples and one primary tumour sample.

The reason for the absence of these 12 samples could not be established from the retained files.

The 175 primary tumour expression records were matched to the cBioPortal clinical dataset using sample identifiers. Of these, 145 matched clinical records. Thirty primary tumour expression records could not be matched using the retained identifiers; their reasons for non-matching could not be determined.

Six of the 145 matched records lacked molecular subtype annotation and were excluded from subtype-stratified analyses. The final cohort therefore comprised 139 patients:

- POLE: 14
- MSI: 35
- CN-low: 24
- CN-high: 66

The analysis used one sample per patient.

### Reproducibility and file integrity

The repository includes the original workbook, analysis scripts, data dictionary and SHA-256 checksums. The data dictionary describes the variables retained in both workbook sheets.

The analysis code and input workbook are available in this repository. The original analysis snapshot is identified by commit SHA:

`324d822792dacda6f5af3ebccee544b6c286c9c2`

The checksum of `cbio_clinical_data_1.xlsx` is recorded in `CHECKSUMS.sha256`.

The original Xena export query settings were not retained and cannot be reconstructed from the archived workbook.
