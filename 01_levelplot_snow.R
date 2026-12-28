# Levelplot
library(terra)
library(imageRy)

# Import image
blet <- im.import("bach")
blet <- flip(blet)

# Plot
plot(blet)

# Levelplot
im.levelplot(
    blet,
    layer = 1,
    margin = "median",
    custom_colors = "mako",
    contour = FALSE
)
