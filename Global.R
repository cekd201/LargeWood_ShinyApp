#################################################################
##           Practical 6 for GEOM184 - Open Source GIS         ##
##                      14/11/2025                             ##
##                  Creating a ShinyApp                        ##
##                        Global.R                             ##
##        code by Diego Panici (d.panici@exeter.ac.uk)         ##
#################################################################


# G1 Load large wood, river, and bridge data ----
lw_points <- st_read("LW_Type.shp")
river <- st_read("RiverExe.shp")
bridges <- st_read("ClippedBridges_shapefile.shp")
lw_catchers <- st_read("LW_Catchers_upstream.shp")


#Convert vectors to CRS 4326
lw_points <- st_transform(lw_points, crs = 4326)
river <- st_transform(river, crs = 4326)
bridges <- st_transform(bridges, crs = 4326)
lw_catchers <- st_transform(lw_catchers, crs = 4326)


clusters <- st_read("Clusters_shapefile.shp")

# Reproject clusters (task 3)
clusters <- st_transform(clusters, crs = 4326)

# Dynamically generate colours based on number of unique clusters
num_clusters <- length(unique(clusters$CLUSTER_ID))
pal_clusters <- colorFactor(palette = colorRampPalette(brewer.pal(12, "Paired"))(num_clusters), domain = clusters$CLUSTER_ID)


# Add heatmap
#heatmap <- rast("Heatmap_radius_2000m.tif")
#heatmap <- project(heatmap, crs(river))
#heatmap_small <- aggregate(heatmap, fact = 10, fun = mean)  # Start with 10, adjust
#pal_heatmap <- colorNumeric(palette = "inferno", domain = na.omit(values(heatmap_small)), na.color = "transparent")

# Clipped (and compressed) heatmap
clipped_heatmap <- rast("Compressed_heatmap.tif")
clipped_heatmap <- project(clipped_heatmap, crs(river))
heatmap_small <- aggregate(clipped_heatmap, fact = 10, fun = mean)  # Start with 10, adjut
pal_heatmap <- colorNumeric(palette = "inferno", domain = na.omit(values(heatmap_small)), na.color = "transparent")


