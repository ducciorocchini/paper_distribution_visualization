# Code for the paper: *A distribution-based visualization framework for geographical raster data in R*

This repository contains the R scripts accompanying the manuscript *A distribution-based visualization framework for geographical raster data in R*, submitted to *Progress in Physical Geography*.

The scripts illustrate a progressive workflow for exploring geographical raster data using the `imageRy` R package, from spatial visualization to layer-wise and class-wise distributional analysis.

## Visualization functions

| Function | Description | Figures |
| --- | --- | --- |
| `im.levelplot()` | Visualizes raster layers with optional row- and column-wise marginal summaries based on the mean or median. | 1 (levelplot component), 2 |
| `im.ridgeline()` | Explores raster value distributions across layers using kernel density ridgeline plots. | 4 |
| `im.boxplot.layers()` | Compares distributions among raster layers using boxplots and kernel density estimates. | 6 |
| `im.classify()` | Partitions raster imagery into spectral classes using k-means clustering. | 8 |
| `im.boxplot.classes()` | Compares the distribution of a selected raster layer among spatial classes using boxplots and kernel density estimates. | 9 |

## Reproducing the figures

| R script | Description | Figures |
| --- | --- | --- |
| `00_levelplot_argentario.R` (planned addition) | Spatial exploration of a UAV image acquired over the coastal waters of Monte Argentario (Tuscany, Italy). | 1 (levelplot component only) |
| [01_levelplot_snow.R](01_levelplot_snow.R) | Spatial exploration of snow and ice cover in the Bletterbach area (Northern Italy) using a UAV image and marginal median profiles. | 2 |
| [02_ridgelines_ndvi_stack.R](02_ridgelines_ndvi_stack.R) | Visualization of Sentinel-2 NDVI maps and seasonal distributions across four acquisition dates in 2020 in the Brenta Mountain chain (Northern Italy). | 3, 4 |
| [03_boxplots_species_suitability.R](03_boxplots_species_suitability.R) | Simulation of virtual species habitat suitability using WorldClim climatic data and comparison of increasing suitability across six years (2000–2005). | 5, 6 |
| [04_boxplot_classes_drone.R](04_boxplot_classes_drone.R) | Visualization and classification of a UAV RGB image of Canale dell'Aquila (Aosta Valley, Italy), followed by comparison of green-band pixel value distributions among four spectral classes. | 7, 8, 9 |

Figure 1 is a conceptual infographic summarizing the proposed framework. Its levelplot component is based on actual raster data; the remaining graphical components are schematic illustrations.

## Requirements

The scripts require R and the development version of `imageRy`, available through the [anonymous package repository](https://anonymous.4open.science/r/imageRy-4E90/).

Additional packages used in the scripts can be installed from CRAN:

```r
install.packages(c("terra", "ggplot2", "viridis", "virtualspecies", "geodata"))
```

Run the scripts individually after installing `imageRy` and its dependencies. An internet connection is required to retrieve external UAV imagery and WorldClim data.

## Reproducibility notes

The scripts generate the graphical outputs underlying the empirical figures. The Bletterbach script should use `layer = 1` to match the red-band example described in the revised manuscript. The Monte Argentario script is a planned addition and is not included in the original repository archive.

This repository is anonymized for double-blind peer review.
