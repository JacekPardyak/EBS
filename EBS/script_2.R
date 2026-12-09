library(dplyr)
library(tidygraph)
library(ggraph)

set.seed(10)
edges <- tribble(~line, ~from, ~to,
                 30, "ztmcw" , "rwkns" ,
                 30, "rwkns" , "ndwbus",
                 31, "dhgley", "hvhns" ,
                 33, "dftcs" , "mldvia",
                 33, "mldvia", "mssnsc",
                 34, "mssnsc", "ndwbus",
                 34, "ndwbus", "msremm",
                 37, "dftcs" , "dhgley",
                 43, "wsnshp", "dhgcs" ,
                 43, "wsnshp", "ldncs" ,
                 44, "dhgcs" , "wsnshp",
                 44, "wsndui", "wsnshp",
                 45, "vbg-st", "dhgcs" , 
                 45, "vbg-st", "ldncs" ,
                 46, "dhgcs" , "vbg-st" ,
                 46, "vbg-st", "wsndui",
                 51, "rwkns" , "dhggro",
                 60, "ndprr" , "dftcs",
                 61, "rwkns" , "dftcs",
                 )

edges %>%  
  tbl_graph(edges = .) %>%
  ggraph(layout = "fr") +   # Fruchterman–Reingold
  geom_edge_arc(
    aes(label = line),
    strength = 0.3,
    angle_calc = "along",
    label_dodge = unit(2, "mm"), 
    color = "grey70"
  ) +
  geom_node_point(size = 4, color = "grey40", fill = "grey70", shape = 21) +
  geom_node_text(aes(label = name), repel = TRUE) +
  theme_void()
