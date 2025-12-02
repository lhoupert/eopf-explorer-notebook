# EOPF Explorer Notebooks

Example notebooks demonstrating the advantages of the GeoZarr format for Earth observation data, as implemented in the [EOPF Explorer data-model](https://github.com/EOPF-Explorer/data-model).

## Overview

This repository contains Jupyter notebooks that showcase the benefits of GeoZarr format compared to the original EOPF Zarr format:

- **Native CRS Preservation**: No reprojection to web mercator, maintains original coordinate reference systems
- **Multiscale Support**: COG-style /2 downsampling with overview levels
- **CF Conventions**: Proper CF standard names and grid_mapping attributes
- **GeoZarr Specification Compliance**: Full compliance with GeoZarr spec 0.4

## Notebooks

| Notebook | Description |
|----------|-------------|
| [01_introduction_to_geozarr.ipynb](notebooks/01_introduction_to_geozarr.ipynb) | Introduction to GeoZarr format and its key features |
| [02_multiscale_pyramids.ipynb](notebooks/02_multiscale_pyramids.ipynb) | Understanding multiscale pyramids for efficient visualization |
| [03_crs_handling.ipynb](notebooks/03_crs_handling.ipynb) | CRS handling and coordinate transformations |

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
├── pyproject.toml       # Project configuration and dependencies
├── Makefile             # Development commands
├── .gitignore
└── notebooks/           # Jupyter notebooks
    ├── 01_introduction_to_geozarr.ipynb
    ├── 02_multiscale_pyramids.ipynb
    └── 03_crs_handling.ipynb
```

## Related Projects

- [EOPF Explorer data-model](https://github.com/EOPF-Explorer/data-model) - `eopf-geozarr` conversion library
- [EOPF Explorer data-pipeline](https://github.com/EOPF-Explorer/data-pipeline) - Kubernetes pipeline for GeoZarr conversion

## License

Apache-2.0