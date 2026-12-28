library(terra)
library(imageRy)

# Import the UAV image of Monte Argentario (Tuscany, Italy)
arg <- rast("https://zenodo.org/records/18839149/files/dji_fly_20241128_044214_0_1732765334691_photo_low_quality.JPG")

# Generate the levelplot used in Figure 1
im.levelplot(
    arg,
    layer = 1,
    margin = "mean",
    custom_colors = "viridis",
    contour = FALSE
)
