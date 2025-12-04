# EOPF Explorer Notebooks

⚠️ **Work in Progress** - This repository is actively being developed to follow and understand the evolution of the [EOPF Explorer data-model](https://github.com/EOPF-Explorer/data-model) project. 

Example notebooks demonstrating the advantages of the GeoZarr format for Earth observation data, specifically focused on Sentinel-2 L2A products converted from the EOPF Zarr format.

## Overview

This repository contains Jupyter notebooks that showcase the benefits of GeoZarr format compared to the original EOPF Zarr format:

- **Native CRS Preservation**: No reprojection to web mercator, maintains original coordinate reference systems (UTM zones)
- **Multiscale Support**: COG-style /2 downsampling with overview levels (r10m, r20m, r60m, r120m, r360m, r720m)
- **CF Conventions**: Proper CF standard names and grid_mapping attributes
- **GeoZarr Specification Compliance**: Full compliance with GeoZarr spec v0.4

## What These Notebooks Do

### Automated Discovery and Access
- Uses the EOPF STAC catalog to search for Sentinel-2 L2A products by bounding box, date range, and cloud cover
- Extracts Zarr asset URLs for programmatic access

### Download & Local Copy
- Tools to copy a chosen EOPF Zarr product locally for offline work and faster conversion

### Conversion to GeoZarr (V1)
- Uses the project's conversion utilities (including an S2-optimized converter) to produce GeoZarr V1 outputs that:
  - Add CF conventions and explicit `_ARRAY_DIMENSIONS`
  - Include `grid_mapping` / `spatial_ref` and `GeoTransform`
  - Generate consolidated multiscale pyramids (r10m, r20m, r60m, r120m, r360m, r720m)
  - Optionally enable sharding and compression for cloud optimization

### Multiscale / Pyramid Exploration & Performance Analysis
- Notebooks explain GeoZarr's consolidated pyramid structure
- List available resolution groups
- Quantify pixel and data-size reductions
- Simulate progressive zoom to show dramatic savings in data transfer

### CRS Handling and Best Practices
- Demonstrates how GeoZarr preserves native CRS (UTM zones)
- Explains `grid_mapping` / `spatial_ref` usage and `GeoTransform`
- Shows why preserving native projection avoids distortion and resampling artifacts

### Visualization and Analysis Helpers
- Functions for normalized RGB composites
- Subsets and side-by-side resolution comparisons
- Cartopy/pyproj integration examples

### Backwards/Legacy Support
- A legacy notebook is included showing the older GeoZarr v0-style conversion for comparison

## Notebooks

| Notebook | Description |
|----------|-------------|
| [00_download_and_convert_eopf_to_geozarr.ipynb](notebooks/00_download_and_convert_eopf_to_geozarr.ipynb) | STAC catalog search, download, and conversion to GeoZarr V1 |
| [01_introduction_to_geozarr.ipynb](notebooks/01_introduction_to_geozarr.ipynb) | Introduction to GeoZarr format and its key features |
| [02_multiscale_pyramids.ipynb](notebooks/02_multiscale_pyramids.ipynb) | Understanding multiscale pyramids for efficient visualization and performance analysis |
| [03_crs_handling.ipynb](notebooks/03_crs_handling. ipynb) | CRS handling, coordinate transformations, and best practices |
| [legacy_00_download_and_convert_eopf_to_geozarrv0.ipynb](notebooks/legacy_00_download_and_convert_eopf_to_geozarrv0. ipynb) | Legacy GeoZarr v0 conversion for comparison |

## Installation

This project uses [uv](https://docs.astral.sh/uv/) for dependency management.

### Prerequisites

- Python 3.11 or higher
- [uv](https://docs.astral.sh/uv/getting-started/installation/)

### Quick Start

```bash
# Clone the repository
git clone https://github.com/lhoupert/eopf-explorer-notebook.git
cd eopf-explorer-notebook

# Install dependencies
uv sync

# Start JupyterLab
uv run jupyter lab --notebook-dir=notebooks
```

### Using Makefile

```bash
# Install dependencies and pre-commit hooks
make setup

# Start Jupyter Notebook
make jupyter

# Start JupyterLab
make lab

# Lint notebooks
make lint

# Format notebooks
make format

# Clean generated files
make clean
```

## Development

### Code Quality

The project uses:
- **ruff** for linting and formatting
- **nbqa** for applying linting to notebooks
- **pre-commit** for automated checks

### Project Structure

```
eopf-explorer-notebook/
├── README.md
├── pyproject. toml       # Project configuration and dependencies
├── Makefile             # Development commands
├── .gitignore
├── uv.lock              # Locked dependencies
├── notebooks/           # Jupyter notebooks
│   ├── 00_download_and_convert_eopf_to_geozarr.ipynb
│   ├── 01_introduction_to_geozarr.ipynb
│   ├── 02_multiscale_pyramids. ipynb
│   ├── 03_crs_handling.ipynb
│   └── legacy_00_download_and_convert_eopf_to_geozarrv0. ipynb
└── src/                 # Source code utilities
```

## Related Projects

- [EOPF Explorer data-model](https://github.com/EOPF-Explorer/data-model) - `eopf-geozarr` conversion library
- [EOPF Explorer data-pipeline](https://github.com/EOPF-Explorer/data-pipeline) - Kubernetes pipeline for GeoZarr conversion

## License

Apache-2.0
