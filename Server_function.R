#################################################################
##           Practical 6 for GEOM184 - Open Source GIS         ##
##                      14/11/2025                             ##
##                  Creating a ShinyApp                        ##
##                       Server.R                              ##
##        code by Diego Panici (d.panici@exeter.ac.uk)         ##
#################################################################

# S1 Render leaflet map ----
# Leaflet map output
output$map <- renderLeaflet({
  
  leaflet() %>% 
    
    setView(lng=-3.5275, lat=50.7236, zoom=11.3) %>%
    
    addProviderTiles (providers$OpenStreetMap, group = "Colour") %>%
  
  addLegend(
    position = "bottomright",
    colors = c("red", "red"),
    labels = c("Bridges", "LW Catchers"),
    title = "Point Features",
    opacity = 0.8
  ) %>%
  
    addLegend(
      position = "bottomright",
      pal = pal_clusters,
      values = clusters$CLUSTER_ID,
      title = "LW Cluster ID",
      opacity = 0.7
    ) %>%
    
    addLegend(
      position = "bottomleft",
      pal = pal_heatmap,
      values = values(heatmap_small),
      title = "Heatmap Density",
      opacity = 0.7
    ) %>%
    

  addImageQuery(
    heatmap_small,
    layerId = "Heatmap",
    prefix = "Value: ",
    digits = 2,
    position = "topright",
    type = "mousemove",  # Show values on mouse movement
    options = queryOptions(position = "topright"),  # Remove the TRUE text
    group = "Heatmap"
  ) %>%
  
  addLayersControl(
    baseGroups = c("Features"),
    overlayGroups = c("Bridges", "Large Wood", "Heatmap", "Catchers"),
    options = layersControlOptions(collapsed = FALSE)
  )
  
})
  
    
#  addCircles(data = bridges,
#             color = "black",
#             fillColor="purple",
#             fillOpacity=0.8,
#             weight = 2,
#             radius = 50,
#             group = "Bridges")


# Add popups for large wood points
observe({
  leafletProxy("map") %>%
    clearMarkers() %>%
    addCircleMarkers(data = clusters, fillColor = ~pal_clusters(CLUSTER_ID), color = "black", 
                     weight = 1, radius = 5, stroke = TRUE, fillOpacity = 0.9,
                     popup = ~paste("<b>Type:</b>", LW_Type, "<br><b>Cluster ID:</b>", CLUSTER_ID),
                     group = "Large Wood")
})

# Add popups for bridges
observe({
  leafletProxy("map") %>%
    #clearMarkers() %>%
    addCircleMarkers(data = bridges, color = "red", 
                     weight = 1, radius = 5, stroke = TRUE, fillOpacity = 0.9,
                     popup = ~paste("<b>Bridge Name:</b>", BRIDGE.NAM,
                                    "<b>Amount of wood upstream:</b>", upstream ),
                     group = "Bridges")
})


# Add heatmap
observe({
  leafletProxy("map") %>%
    addRasterImage(heatmap_small, colors = pal_heatmap, opacity = 0.7, group = "Heatmap")
})

# Add pop-up for large wood catchers
observe({
  leafletProxy("map") %>%
    addPolylines(data = lw_catchers, color = "red", weight = 2, opacity = 0.9,
                      popup = ~paste("<b>Catcher ID:</b>", id,
                      "<b>Position and Accessibility:</b>", accessible ),
                      group = "Catchers")
})




