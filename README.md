# Weighted Community Detection for Signed Multilayer Brain Networks (WS-SCML)

**Author:** Sema Athamnah  
**Email:** athamnah@msu.edu  
**Affiliation:** Department of Biomedical Engineering, Michigan State University

## Method Overview

![WS-SCML overview](images/WS_SCML.jpg)

*Weighted Signed Spectral Clustering of Multilayer networks (WS-SCML). Each layer is represented by its normalized positive adjacency and normalized negative Laplacian. Layers are combined with learned nonnegative weights, and the community embedding and layer weights are updated alternately.*

## Publication

Sema Athamnah and Selin Aviyente, *Weighted Community Detection for Signed Multilayer Brain Networks.*

**Status:** Accepted at the Asilomar Conference on Signals, Systems, and Computers.

Citation details and DOI will be added when available.

## Repository Structure

- `WS_SCML.m` — Run WS-SCML on SSBM data at each noise level, select the best `alpha_1` by NMI, and display NMI, ARI, and optimal `alpha_1` plots.
- `SSBM_data.mat` — Signed multilayer SSBM networks (`SSBM_1` to `SSBM_5`, one per noise level; 5 layers, 300 nodes each) and ground-truth labels `GT`.
- `images/WS_SCML.jpg` — Method overview figure.

## Usage

1. Open MATLAB and set the current folder to the repository root.
2. Run `WS_SCML`. For each noise level, the script runs WS-SCML over `alpha_1 = 0.1:0.1:1` with `kc = 5` communities, `tol = 1e-5`, and `max_iter = 1000`.
3. Communities are obtained by k-means on the final embedding `U_star`.
4. The script displays mean NMI and ARI across noise levels and the selected `alpha_1` per sample.

Ground-truth labels are used for evaluation and to select `alpha_1`, not for fitting.

**Dependencies:** MATLAB Statistics and Machine Learning Toolbox (`kmeans`), plus `getNMI` and `rand_index` on the MATLAB path.
