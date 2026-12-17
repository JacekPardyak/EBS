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
                 43, "wsnold", "dhgcs" ,
                 43, "ldncs" , "wsnold", 
                 44, "dhgcs" , "wsnold",
                 44, "wsndui", "wsnold",
                 45, "vb-st" , "dhgcs" , 
                 45, "vb-st" , "ldncs" ,
                 46, "dhgcs" , "vb-st" ,
                 46, "vb-st" , "wsnold",
                 46, "wsnold", "wsndui",
                 51, "rwkns" , "dhggro",
                 
                 60, "ndprr" , "dftcs",
                 61, "rwkns" , "dftcs",
                 62, "dfgove" , "dftcs",
                 63, "dftcam" , "dftcs",
                 64, "dftabt" , "dftcs",
                 69, "dfttec" , "dftcs",
                 
                 455, "ztmcw" , "dftcs" ,
                 455, "dftcs" , "ndwbus",
                 455, "gvzbru" , "ndwbus",
                 
                 456, "dhgley", "ndwbus" ,
                 456, "mldvia", "ndwbus" ,
                 456, "mldvia", "sdmnsc" ,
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
