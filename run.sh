#!/usr/bin/env bash
# Download the inputs, then regenerate the outputs into figures/.
# Extra arguments go to the download script (e.g. --own-from DIR before the data record is public).
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p figures/diagnostics
python code/00_download_data.py --only own ats tsg era5 "$@"
cd code
jupyter nbconvert --to notebook --execute --inplace --ExecutePreprocessor.timeout=3000 03_rates_and_box_model.ipynb
echo "done: outputs in figures/"
