# ============================================================
# 06 — GRAFICI della tesi
# Tesi: Gli spread sovrani nell'UEM (2000-2025) — Raffaele De Simone
# Legge i dati dei grafici della tesi da data/ e salva in figure/ (SVG e PNG):
#   data/Grafici spread sovrani.xlsx           (spread mensili vs Bund)
#   data/Grafici analisi controfattuale.xlsx   (controfattuale APP e PEPP)
# ============================================================

library(readxl)
library(dplyr)
library(tidyr)
library(ggplot2)

dir.create("figure", showWarnings = FALSE)

file_spread <- "data/Grafici spread sovrani.xlsx"
file_cf     <- "data/Grafici analisi controfattuale.xlsx"

# -----------------------------------------------
# Stile comune
# -----------------------------------------------
colori <- c(
  "Italia" = "#2a78d6", "Spagna" = "#eb6834", "Portogallo" = "#1baf7a",
  "Grecia" = "#eda100", "Francia" = "#6250d6", "Belgio" = "#e87ba4",
  "Austria" = "#008300", "Paesi Bassi" = "#e34948", "Finlandia" = "#52514e"
)
eventi <- data.frame(data  = as.Date(c("2012-07-01", "2015-03-01", "2020-03-01")),
                     label = c("OMT", "APP", "PEPP"))
crisi  <- data.frame(inizio = as.Date(c("2010-05-01", "2020-03-01")),
                     fine   = as.Date(c("2012-08-01", "2021-06-01")))
fonte  <- "Fonte: elaborazione dell'autore su dati Investing.com, BCE e stime del modello panel a effetti fissi."

tema <- theme_minimal(base_size = 12, base_family = "sans") +
  theme(
    plot.title.position = "plot",
    plot.title       = element_text(face = "bold", size = 15),
    plot.subtitle    = element_text(colour = "grey35", margin = margin(b = 8)),
    plot.caption     = element_text(colour = "grey45", hjust = 0, size = 8.5),
    plot.caption.position = "plot",
    panel.grid.minor = element_blank(),
    panel.grid.major.x = element_blank(),
    panel.grid.major.y = element_line(colour = "grey90"),
    axis.title.y     = element_text(colour = "grey35", size = 10),
    legend.position  = "top",
    legend.justification = "left",
    legend.title     = element_blank(),
    strip.text       = element_text(face = "bold", hjust = 0, size = 11),
    plot.background  = element_rect(fill = "white", colour = NA),
    plot.margin      = margin(12, 16, 10, 12)
  )

eventi_layer <- function(con_etichette = TRUE, dal = as.Date("2000-01-01")) {
  crisi  <- filter(crisi, inizio >= dal)
  eventi <- filter(eventi, data >= dal)
  l <- list(
    geom_rect(data = crisi, inherit.aes = FALSE,
              aes(xmin = inizio, xmax = fine, ymin = -Inf, ymax = Inf), fill = "grey94"),
    geom_vline(data = eventi, aes(xintercept = data),
               linetype = "dashed", colour = "grey60", linewidth = 0.35)
  )
  if (con_etichette) l <- c(l, list(
    geom_text(data = eventi, inherit.aes = FALSE, aes(x = data, y = Inf, label = label),
              vjust = 1.4, hjust = -0.1, size = 3, colour = "grey40")
  ))
  l
}

leggi_spread <- function(foglio) {
  suppressMessages(read_excel(file_spread, sheet = foglio, skip = 2)) %>%
    rename(time = 1) %>%
    mutate(time = as.Date(time)) %>%
    filter(!is.na(time)) %>%
    select(time, any_of(names(colori))) %>%
    pivot_longer(-time, names_to = "country", values_to = "spread") %>%
    filter(!is.na(spread))
}

grafico_spread <- function(dati, titolo, sottotitolo) {
  ggplot(dati, aes(time, spread, colour = country)) +
    eventi_layer() +
    geom_line(linewidth = 0.7) +
    scale_colour_manual(values = colori) +
    scale_x_date(breaks = seq(as.Date("2000-01-01"), as.Date("2024-01-01"), by = "4 years"),
                 date_labels = "%Y", expand = c(0.01, 0)) +
    labs(title = titolo, subtitle = sottotitolo, x = NULL, y = "Punti base",
         caption = "Fonte: elaborazione dell'autore su dati Investing.com. Aree grigie: crisi del debito sovrano e crisi pandemica.") +
    tema
}

# -----------------------------------------------
# Figura 1 — Spread dei Paesi periferici
# -----------------------------------------------
perif <- leggi_spread("2000-2025 periferici") %>%
  mutate(country  = factor(country, levels = c("Italia", "Spagna", "Portogallo", "Grecia")),
         pannello = factor(ifelse(country == "Grecia", "Grecia", "Italia, Spagna e Portogallo"),
                           levels = c("Italia, Spagna e Portogallo", "Grecia")))

fig1 <- grafico_spread(perif, "Spread sovrani dei Paesi periferici",
                       "Differenziale del decennale rispetto al Bund tedesco, 2000-2025") +
  facet_wrap(~ pannello, ncol = 1, scales = "free_y")

# -----------------------------------------------
# Figura 2 — Spread dei Paesi core
# -----------------------------------------------
core <- leggi_spread("2000-2025 core") %>%
  mutate(country = factor(country, levels = c("Francia", "Belgio", "Austria", "Paesi Bassi", "Finlandia")))

fig2 <- grafico_spread(core, "Spread sovrani dei Paesi core",
                       "Differenziale del decennale rispetto al Bund tedesco, 2000-2025")

# -----------------------------------------------
# Figura 3 — Controfattuale per Paese (2015-2025)
# -----------------------------------------------
paesi_cf <- c("Italia", "Spagna", "Portogallo", "Grecia")

cf <- bind_rows(lapply(paesi_cf, function(p) {
  suppressMessages(read_excel(file_cf, sheet = paste("Dati e grafico -", p), skip = 2)) %>%
    select(1:10) %>%
    setNames(c("time", "osservato", "stock_app", "pepp", "stock_pepp",
               "cumulati", "comp_app", "comp_pepp", "compressione", "controfattuale")) %>%
    mutate(time = as.Date(time), country = p) %>%
    filter(!is.na(time), !is.na(osservato))
})) %>%
  mutate(con_app = osservato + comp_app,
         country = factor(country, levels = paesi_cf))

fig3 <- ggplot(cf, aes(time)) +
  eventi_layer(dal = as.Date("2015-01-01")) +
  geom_ribbon(aes(ymin = osservato, ymax = con_app, fill = "Effetto APP")) +
  geom_ribbon(aes(ymin = con_app, ymax = controfattuale, fill = "Effetto PEPP")) +
  geom_line(aes(y = controfattuale, colour = "Spread senza APP e PEPP"), linewidth = 0.6, linetype = "22") +
  geom_line(aes(y = osservato, colour = "Spread osservato"), linewidth = 0.7) +
  facet_wrap(~ country, ncol = 2, scales = "free_y") +
  scale_fill_manual(values = c("Effetto APP" = "#9ec5f4", "Effetto PEPP" = "#f5b48f")) +
  scale_colour_manual(values = c("Spread osservato" = "#0b0b0b", "Spread senza APP e PEPP" = "#d03b3b"),
                      guide = guide_legend(override.aes = list(linetype = c("solid", "22")))) +
  scale_x_date(breaks = seq(as.Date("2015-01-01"), as.Date("2025-01-01"), by = "2 years"),
               date_labels = "%Y", expand = c(0.01, 0)) +
  labs(title = "Quanto hanno compresso gli spread APP e PEPP",
       subtitle = "Spread osservato e controfattuale in assenza degli acquisti BCE, Paesi periferici, 2015-2025",
       x = NULL, y = "Punti base", caption = fonte) +
  tema

# -----------------------------------------------
# Figura 4 — Compressione a giugno 2020 (picco degli acquisti PEPP)
# -----------------------------------------------
giugno20 <- cf %>%
  filter(time == as.Date("2020-06-01")) %>%
  select(country, comp_app, comp_pepp) %>%
  pivot_longer(-country, names_to = "programma", values_to = "pb") %>%
  mutate(programma = factor(ifelse(programma == "comp_app", "APP", "PEPP"), levels = c("PEPP", "APP")),
         country   = factor(country, levels = rev(paesi_cf)))

totali <- giugno20 %>% group_by(country) %>% summarise(pb = sum(pb))

fig4 <- ggplot(giugno20, aes(pb, country, fill = programma)) +
  geom_col(width = 0.6, colour = "white", linewidth = 0.6) +
  geom_text(data = totali, inherit.aes = FALSE,
            aes(x = pb, y = country, label = paste0(round(pb), " pb")),
            hjust = -0.15, size = 4, fontface = "bold") +
  scale_fill_manual(values = c("APP" = "#2a78d6", "PEPP" = "#eb6834"),
                    breaks = c("APP", "PEPP"), labels = c("APP (stock, uguale per tutti)", "PEPP (acquisti mirati)")) +
  scale_x_continuous(expand = expansion(mult = c(0, 0.15))) +
  labs(title = "Giugno 2020: il PEPP va dove serve",
       subtitle = "Compressione stimata dello spread per programma, punti base",
       x = NULL, y = NULL, caption = fonte) +
  tema +
  theme(panel.grid.major.y = element_blank(),
        panel.grid.major.x = element_line(colour = "grey90"),
        axis.text.y = element_text(size = 12, colour = "grey15"))

# -----------------------------------------------
# Salvataggio
# -----------------------------------------------
salva <- function(grafico, nome, altezza) {
  ggsave(file.path("figure", paste0(nome, ".svg")), grafico, width = 9, height = altezza)
  ggsave(file.path("figure", paste0(nome, ".png")), grafico, width = 9, height = altezza, dpi = 200, bg = "white")
}
salva(fig1, "fig1_spread_periferici", 7)
salva(fig2, "fig2_spread_core", 5)
salva(fig3, "fig3_controfattuale_periferici", 7)
salva(fig4, "fig4_compressione_giugno2020", 4)

cat("Grafici salvati nella cartella figure/\n")
