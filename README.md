# Data Mining Final Project — Solutions (Projects 1, 2, 4, 6)

Repository: https://github.com/erotufelixpascal/data-mining-final-project

Four projects were chosen from the six in the exam, one per technique family:

| # | Project | Technique | Folder |
|---|---------|-----------|--------|
| 1 | Customer Segmentation for a Retail Business | K-Means clustering | `Project1_Customer_Segmentation/` |
| 2 | Market Basket Analysis for a Supermarket | Association rules (Apriori) | `Project2_Market_Basket_Analysis/` |
| 4 | Sales Data Warehouse and Management Reporting | Star schema, ETL, SQL (SQLite) | `Project4_Sales_Data_Warehouse/` |
| 6 | Employee Training Course Recommendation | Content-based recommender (TF-IDF + cosine) | `Project6_Training_Course_Recommender/` |

## The submission package

**`Reports/`**: one report and one slide deck covering all four projects.

| Item | File |
|------|------|
| 1. Consultancy report (Word): overall cover and contents, then one part per project | `Reports/Data_Mining_Final_Project_Report.docx` |
| 4. Slides (title + agenda, then a section of 11–13 slides per project, with speaker notes) | `Reports/Data_Mining_Final_Project_Slides.pptx` |
| Generator notebook for both documents | `Reports/combined_report_and_slides.ipynb` |

**Each project folder** contains:

| Item | File(s) |
|------|---------|
| 2. Executable analysis notebook (with saved outputs; one section per exam task) | `projectN_<topic>.ipynb` |
| 2b. SQL scripts (Project 4) | `sql/01_create_star_schema.sql`, `sql/02_reporting_queries.sql`, database `warehouse/sales_dw.sqlite` |
| 3. Original CSVs | `data_original/` (unchanged copies of the supplied files) |
| 3b. Cleaned / transformed data actually used | `outputs/*.csv` (see each notebook's first section for what changed) |
| Figures | `figures/*.png` |
| Machine-readable results | `outputs/results.json` (feeds the combined report and slides) |

## How to run (reproducibility)

1. Install Python 3.10+ and the packages:
   ```
   pip install -r requirements.txt
   ```
2. Keep the folder layout as it is — notebooks read the CSVs from `../../Data Mining Final Project Datasets/`.
3. Open the notebooks in Jupyter / VS Code and **Run All**, in this order:
   1. each project's analysis notebook (e.g. `project1_customer_segmentation.ipynb`). It writes `outputs/`,
      `figures/` and, for Project 4, `warehouse/sales_dw.sqlite`.
   2. `Reports/combined_report_and_slides.ipynb`, which rebuilds the single Word report and the single PowerPoint
      deck from those outputs.

   All randomness is fixed (`random_state = 42`), so results are identical on every run.

   **Kernel / interpreter:** choose `Solutions\.venv\Scripts\python.exe` (Python 3.14 environment with all packages)
   or Python 3.12. The base uv-managed Python 3.14 has no packages and is "externally managed", so it cannot be used.
   To recreate the environment: `uv venv --python 3.14 .venv` then `uv pip install --python .venv\Scripts\python.exe -r requirements.txt`.

> **Colab:** use the ready-made copy in `../Colab_Version/` (folder `DataMining_Final_Colab`). It
> includes the datasets and its own `README_COLAB.md`.

## Final parameters (recorded as the exam requires)

| Project | Final settings | Why |
|---|---|---|
| 1 | 4 standardised features; K-Means **k = 6**, n_init 20, random_state 42 | Best silhouette (0.381) of any k ≥ 3, stable across seeds (ARI 0.99); clear 3 activity × 2 tenure structure. k = 2…8 compared. |
| 2 | Apriori **min_support 0.05**, **min_confidence 0.40** (exam starting values kept); useful-rule filter **lift ≥ 1.2** | Starting thresholds already gave > 5 useful rules; lift filter removes 2 trivial rules; 3-item rules shown to be redundant extensions of the 4 core pairs. |
| 4 | Fact grain = one sale line; revenue = quantity × **historical** unit price | Reconciliation: warehouse UGX 175,622,000 = source UGX 175,622,000 (also by month, branch, category). |
| 6 | TF-IDF (title + skills vs interest), cosine similarity, top-3, tie-break = next level up then fewer hours; labelled fallback when < 3 matches | Precision@3 83% vs 50% (department-popular) and 9% (organisation-popular). |

## Before you submit — please personalise

* Put your name / registration number / date on the report cover page and the title slides (placeholders say `[Student name]`).
  Edit them in `Reports/combined_report_and_slides.ipynb` (helpers cell) so they survive re-runs, or directly in the .docx/.pptx.
* Read every report and notebook end-to-end: the exam requires that you can explain and defend all of the work.
  The reports include an AI-assistance acknowledgement line in the references — keep or adapt it as your course requires.
* Optional: rearrange or reword slides in your own style; speaker notes are included on a few slides.
