# A Week Without Wind — loss rates and box model

Code for the apparent Hg(0) loss rates, the relaxation (plateau) analysis and the single-box Hg(0) budget of *A Week Without Wind: Investigating an Autumn Atmospheric Mercury Minimum in Nares Strait* (Mattio et al., submitted to *Tellus B*). Overview of all records: 10.5281/zenodo.24686650.

## Reproducing

```bash
conda env create -f environment.yml
conda activate nares-gem
bash run.sh
```

`run.sh` runs `code/00_download_data.py`, which downloads every input (see below), then executes `code/03_rates_and_box_model.ipynb` (about one minute). Outputs are written to `figures/`:

| Paper | File |
|---|---|
| Fig. 5 | `fig_rates` |
| Fig. 6 | `fig_boxmodel` |
| Fig. S5 | `figS_window_sensitivity` |
| Fig. S6 | `figS_sensitivity` |
| Table S1 | `tableS1_sensitivity.csv` |

### Inputs downloaded by `00_download_data.py`

| Input | Source |
|---|---|
| Tekran Hg(0), sea ice along the track, ERA5 subset | data record 10.5281/zenodo.24785046 |
| Ship meteorology (1 min) | Amundsen Science ATS, ERDDAP dataset `amundsen13391`, doi:10.5884/13391 |
| Water temperature and salinity (1 min) | Amundsen Science TSG, `amundsen12715`, doi:10.5884/12715 |

The ERA5 boundary-layer height (hourly, 71–83° N, 80–62° W, 31 Aug – 1 Oct 2024; Copernicus CDS, doi:10.24381/cds.adbb2d47) comes with the data record, so no account is needed. `python code/00_download_data.py --check-era5` downloads it again from the CDS and compares it with that copy; this needs your own CDS API key in `~/.cdsapirc` (free account at <https://cds.climate.copernicus.eu>, then <https://cds.climate.copernicus.eu/how-to-api>). The key is never stored in the code.

## The notebook

The notebook follows the order of the paper: (1) the equations; (2) input data; (3) apparent loss rate k_app with residual block bootstrap and the window test (Fig. S5); (4) relaxation fit to the plateau and its inversion into a loss rate and a renewal time; (5) equivalent removal velocities and Fig. 5; (6) the box model, its key experiments and Fig. 6; (7) the sensitivity analysis (Table S1, Fig. S6) and the layer-depth scan quoted in Text S2.

## The model in brief

The notebook integrates a single-box Hg(0) budget with a fourth-order Runge–Kutta scheme at 15-minute steps over September 2024:

dC/dt = (U_adv/L)(C_in − C) + F_oc/H − (v_d,ice·SIC + v_rem·S(t))·C/H + (w_e/H)(C_ft − C)

- **Forcing.** One-minute ship meteorology averaged over each 15-minute step (wind direction as a vector mean); ERA5 boundary-layer height interpolated along the one-minute ship track; hourly sea-ice concentration; ship water temperature and salinity for air–sea exchange.
- **Layer depth.** H is the ERA5 boundary-layer height, capped at 20 m when the air is stagnant (15-min wind < 3 m s⁻¹) or foggy (visibility ≤ 1 km and RH ≥ 95 %).
- **Entrainment.** Mass-conserving: when H grows, the layer mixes with free-tropospheric air in proportion to the deepening.
- **Enhanced removal.** `v_rem` (argument `vd_fog_value` of `run_box`) is a first-order Hg(0) loss k_rem = v_rem/H of unspecified mechanism, active only when the switch S(t) is on (stagnant-moist regime).
- **Inflow.** C_in = 1.25 + (1 − exp(−|U_adv|/U0))(C_dir − 1.25) ng m⁻³, with C_dir = 1.35 for southerly and 1.25 for northerly flow, U0 = 10 m s⁻¹; sensitivity runs change C_north and U0 (Fig. S6j–k).

## Licence

Code: MIT. Cite the article and this record.
