
library(dplyr)
library(tidygraph)
library(ggraph)
library(ggplot2)
library(grid)

set.seed(10)

edges <- tribble(
  ~line, ~from, ~to,
  30, "ztmcw", "dhg-y",
  30, "dhg-y", "rwkns",
  30, "rwkns", "dhg-o",
  30, "dhg-o", "ndwbus",
  31, "dhgley", "hvhns",
  33, "dftcs", "mldvia",
  33, "mldvia", "mssnsc",
  34, "mssnsc", "ndwbus",
  34, "ndwbus", "msremm",
  37, "dftcs", "dhg-o",
  37, "dhg-o", "dhgley",
  43, "wsnold", "dhgcs",
  43, "ldncs", "wsnold",
  44, "wsnold", "dhgcs", 
  44, "wsndui", "wsnold",
  45, "vb-st", "dhgcs",
  45, "vb-st", "ldncs",
  46, "vb-st", "dhgcs", 
  46, "vb-st", "wsnold",
  46, "wsndui", "wsnold", 
  51, "rwkns", "dhggro",
  60, "ndprr", "dhg-y",
  60, "dhg-y", "dftcs",
  61, "rwkns", "dftcs",
  62, "dfgove", "dftcs",
  63, "dftcam", "dftcs",
  64, "dftabt", "dftcs",
  69, "dfttec", "dftcs",
  455, "ztmcw", "dftcs",
  455, "dftcs", "ndwbus",
  455, "gvzbru", "ndwbus",
  456, "dhgley", "ndwbus",
  456, "mldvia", "ndwbus",
  456, "mldvia", "sdmnsc"
) %>%
  group_by(from, to) %>%
  summarise(
    line = paste(sort(unique(line)), collapse = ", "),
    .groups = "drop"
  )

graph <- tbl_graph(
  edges = edges,
  directed = FALSE
)

p <- graph %>%
  ggraph(layout = "fr", niter = 2000) +
  
  # Połączenia i ich kierunek
  geom_edge_fan(
    aes(label = line),
    strength = 0.7,
    angle_calc = "along",
    label_dodge = unit(3, "mm"),
    label_colour = "grey20",
    label_size = 3.5,
    colour = "grey65",
    alpha = 0.75,
    linewidth = 0.65,
    arrow = arrow(
      length = unit(2.5, "mm"),
      type = "closed"
    )
  ) +
  
  # Węzły
  geom_node_point(
    size = 5,
    shape = 21,
    fill = "#DCE6F1",
    colour = "#34495E",
    stroke = 1.1
  ) +
  
  # Etykiety węzłów
  geom_node_text(
    aes(label = name),
    repel = TRUE,
    size = 4,
    fontface = "bold",
    colour = "#243447",
    box.padding = 0.7,
    point.padding = 0.5,
    max.overlaps = Inf,
    segment.colour = "grey75",
    segment.linewidth = 0.35
  ) +
  
  theme_graph(base_family = "sans") +
  
  theme(
    plot.background = element_rect(
      fill = "white",
      colour = NA
    ),
    plot.margin = margin(25, 35, 25, 35)
  )

p

# Zapis w wysokiej rozdzielczości
ggsave(
  "EBS/graf_powiazan.png",
  plot = p,
  width = 16,
  height = 11,
  dpi = 300,
  bg = "white"
)


