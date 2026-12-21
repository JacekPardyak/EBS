library(dplyr)
library(ggplot2)

n <- 100
m <- n / 4 # 25 odcinków na bok

# --- Okrąg (promień 1, pole = pi) ---
t <- seq(0, 2 * pi, length.out = n + 1)
df_circle <- tibble(
  x = cos(t),
  y = sin(t),
  shape = "circle"
)

# --- Kwadrat o boku sqrt(pi) (pole = pi), po m punktów na bok ---
side <- sqrt(pi)
half <- side / 2

# 4 boki: dół (L->P), prawo (D->G), góra (P->L), lewo (G->D)
bot_x <- seq(-half, half, length.out = m + 1)
bot_y <- rep(-half, m + 1)

right_x <- rep(half, m + 1)
right_y <- seq(-half, half, length.out = m + 1)

top_x <- seq(half, -half, length.out = m + 1)
top_y <- rep(half, m + 1)

left_x <- rep(-half, m + 1)
left_y <- seq(half, -half, length.out = m + 1)

df_square <- tibble(
  x = c(bot_x[-1], right_x[-1], top_x[-1], left_x[-1]),
  y = c(bot_y[-1], right_y[-1], top_y[-1], left_y[-1])
) %>%
  bind_rows(slice(., 1)) %>% # domknięcie do punktu startowego
  mutate(shape = "square")

df_all <- bind_rows(df_circle, df_square)

# --- Wykres w ggplot2 ---
p <- ggplot(df_all, aes(x = x, y = y, group = shape)) +
  geom_path(linewidth = 0.8) +
#  geom_point(size = 0.8) + # opcjonalnie: podgląd liczby węzłów
  coord_equal() +
  theme_void()

# --- Zapis do SVG ---
file <- "MAT/kwadratura_kola.svg"

ggsave(
  filename = file,
  plot = p,
  device = "svg",
  width = 5,
  height = 5,
  bg = "transparent"
)

# --- Podgląd w RStudio Viewer ---
file %>%
  readLines(warn = FALSE) %>%
  paste(collapse = "\n") %>%
  htmltools::HTML() %>%
  htmltools::html_print()
