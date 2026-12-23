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

The archived Xena dataset contains 201 sample columns: 176 primary tumour samples, 24 normal tissue samples and one recurrent tumour sample.

The retained expression workbook contains 189 samples: 175 primary tumour samples, 13 normal tissue samples and one recurrent tumour sample.

Comparison of sample barcodes confirmed that all 189 workbook samples occur in the archived Xena matrix. Twelve Xena samples were absent from the retained workbook: 11 normal tissue samples and one primary tumour sample. The reason for the absence of these 12 samples could not be established from the retained files.

The 175 primary tumour expression records were matched to the cBioPortal clinical dataset using sample identifiers. Of these, 145 matched clinical records. Thirty primary tumour expression records could not be matched using the retained identifiers; their reasons for non-matching could not be determined.

Six of the 145 matched records lacked molecular subtype annotation and were excluded from subtype-stratified analyses. The final cohort therefore comprised 139 patients:

- POLE: 14
- MSI: 35
- CN-low: 24
- CN-high: 66

The analysis used one sample per patient.

### Expression-value comparison

The APOBEC3B expression values in the retained workbook were compared with the corresponding values in the archived Xena expression matrix using matching sample barcodes.

All 189 workbook sample identifiers were present in the archived matrix. However, the numerical comparison did not demonstrate exact reproduction of all workbook values from this archived matrix. A total of 175 of 189 values matched after rounding the Xena values to three decimal places, whereas 14 values did not match at this precision. Of these 14 values, nine had absolute differences greater than 0.00051. The maximum absolute difference was 0.0047.

The workbook values are stored as numeric values with three-decimal precision, whereas the archived Xena matrix retains greater numerical precision. These small discrepancies could not be conclusively explained from the retained files. Therefore, the archived Xena matrix is documented as the provenance reference for comparison, but exact numerical derivation of every workbook value from this particular archived matrix is not claimed.

### Reproducibility and file integrity

The repository includes the original analysis workbook, analysis scripts, data dictionary and SHA-256 checksums. The data dictionary describes the variables retained in both workbook sheets.

The original analysis snapshot is identified by commit SHA:

`324d822792dacda6f5af3ebccee544b6c286c9c2`

The SHA-256 checksums for the clinical workbook, data dictionary and archived Xena source files are recorded in `CHECKSUMS.sha256`. The Xena source matrix and metadata were independently downloaded, and their checksums were calculated to support source-file identification and integrity verification.

The original cBioPortal export query settings and original Xena export/filter settings were not retained and cannot be reconstructed from the archived workbook. These limitations are explicitly acknowledged rather than inferred.
