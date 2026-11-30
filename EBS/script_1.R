library(sf)
library(dplyr)
library(leaflet)

library(htmlwidgets)
library(webshot2)

routes <- read.csv("EBS/EBS_routes.csv")

lines <- c(30, 60, 61)

for (ln in lines) {
  df <- routes %>%
    filter(line == ln)
  
  title <- df %>% select(name) %>% filter(name != "") %>% pull() %>%
    paste(collapse = " - ")
  title <- glue::glue("# Lijn {ln}: {title}")

  routes_sf <- df %>%
    arrange(line, order) %>%
    st_as_sf(coords = c("lon", "lat"), crs = 4326) %>%
    group_by(line) %>%
    summarise(do_union = FALSE) %>%
    st_cast("LINESTRING")
  
  stops_sf <- df %>%
    st_as_sf(coords = c("lon", "lat"), crs = 4326)
  
  p <- leaflet() %>%
    addProviderTiles(providers$OpenStreetMap) %>%
    addPolylines(
      data = routes_sf,
      color = "black",
      weight = 4,
      opacity = 0.9,
      label = ~paste("Line:", line)
    ) %>%
    addCircleMarkers(
      data = stops_sf,
      color = "black",
      radius = 5,
      fillOpacity = 0.9,
      label = ~name
    )
  saveWidget(p, "EBS/mapa_temp.html", selfcontained = TRUE)
  webshot("EBS/mapa_temp.html", file = "EBS/mapa.png", vwidth = 1200, vheight = 800, delay = 1)
  
  cat(title)
  knitr::include_graphics("EBS/mapa.png")
}





