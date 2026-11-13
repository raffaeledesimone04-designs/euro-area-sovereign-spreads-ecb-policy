# ============================================================
# 06 — GRAFICI: spread sovrani e controfattuale
# Tesi: Gli spread sovrani nell'UEM (2000-2025) — Raffaele De Simone
# Richiede 01-05. Salva i grafici in figure/ (SVG e PNG).
# ============================================================

library(ggplot2)
library(dplyr)

dir.create("figure", showWarnings = FALSE)

# Colori per Paese (fissi in tutti i grafici)
colori <- c(
  "Italia" = "#2a78d6", "Spagna" = "#eb6834", "Portogallo" = "#1baf7a",
  "Grecia" = "#eda100", "Francia" = "#6250d6", "Belgio" = "#e87ba4",
  "Austria" = "#008300", "Paesi Bassi" = "#e34948", "Finlandia" = "#52514e"
)

# Eventi di politica monetaria e fasi di crisi
eventi <- data.frame(
  data  = as.Date(c("2012-07-01", "2015-03-01", "2020-03-01")),
  label = c("OMT", "APP", "PEPP")
)
crisi <- data.frame(
  inizio = as.Date(c("2010-05-01", "2020-03-01")),
  fine   = as.Date(c("2012-08-01", "2021-06-01"))
)

tema <- theme_minimal(base_size = 12) +
  theme(
    panel.grid.minor   = element_blank(),
    panel.grid.major.x = element_blank(),
    legend.position    = "top",
    legend.title       = element_blank(),
    plot.title         = element_text(face = "bold"),
    plot.caption       = element_text(colour = "grey40", hjust = 0),
    strip.text         = element_text(face = "bold", hjust = 0)
  )

base_spread <- function(dati, titolo) {
  ggplot(dati, aes(time, spread, colour = country)) +
    geom_rect(data = crisi, inherit.aes = FALSE,
              aes(xmin = inizio, xmax = fine, ymin = -Inf, ymax = Inf),
              fill = "grey92") +
    geom_vline(data = eventi, aes(xintercept = data),
               linetype = "dashed", colour = "grey55", linewidth = 0.4) +
    geom_line(linewidth = 0.6) +
    scale_colour_manual(values = colori) +
    scale_x_date(breaks = seq(as.Date("2000-01-01"), as.Date("2024-01-01"), by = "4 years"),
                 date_labels = "%Y", expand = c(0.01, 0)) +
    labs(title = titolo, x = NULL, y = "Spread vs Bund (punti base)",
         caption = "Linee tratteggiate: OMT (2012), APP (2015), PEPP (2020). Aree grigie: crisi del debito sovrano e crisi pandemica.") +
    tema
}

# -----------------------------------------------
# Figura 1 — Paesi periferici (Grecia in un pannello separato: scala diversa)
# -----------------------------------------------
perif <- panel_stima %>%
  filter(country %in% c("Italia", "Spagna", "Portogallo", "Grecia")) %>%
  mutate(pannello = factor(ifelse(country == "Grecia", "Grecia (scala propria)", "Italia, Spagna e Portogallo"),
                           levels = c("Italia, Spagna e Portogallo", "Grecia (scala propria)")),
         country  = factor(country, levels = c("Italia", "Spagna", "Portogallo", "Grecia")))

fig1 <- base_spread(perif, "Spread sovrani dei Paesi periferici (2000-2025)") +
  facet_wrap(~ pannello, ncol = 1, scales = "free_y")

# -----------------------------------------------
# Figura 2 — Paesi core
# -----------------------------------------------
core <- panel_stima %>%
  filter(country %in% c("Francia", "Belgio", "Austria", "Paesi Bassi", "Finlandia")) %>%
  mutate(country = factor(country, levels = c("Francia", "Belgio", "Austria", "Paesi Bassi", "Finlandia")))

fig2 <- base_spread(core, "Spread sovrani dei Paesi core (2000-2025)")

# -----------------------------------------------
# Figura 3 — Italia: spread osservato e controfattuale senza APP e PEPP
# -----------------------------------------------
ita <- df_perif %>%
  filter(country == "Italia", time >= as.Date("2015-01-01")) %>%
  mutate(con_app  = spread - effetto_app,                 # osservato + componente APP
         contro   = spread - effetto_app - effetto_pepp)  # + componente PEPP

fig3 <- ggplot(ita, aes(time)) +
  geom_ribbon(aes(ymin = spread,  ymax = con_app, fill = "Componente APP")) +
  geom_ribbon(aes(ymin = con_app, ymax = contro,  fill = "Componente PEPP")) +
  geom_line(aes(y = contro, colour = "Spread controfattuale"), linewidth = 0.7, linetype = "22") +
  geom_line(aes(y = spread, colour = "Spread osservato"), linewidth = 0.7) +
  scale_fill_manual(values = c("Componente APP" = "#9ec5f4", "Componente PEPP" = "#f5b48f")) +
  scale_colour_manual(values = c("Spread osservato" = "#0b0b0b", "Spread controfattuale" = "#d03b3b")) +
  scale_x_date(date_breaks = "1 year", date_labels = "%Y", expand = c(0.01, 0)) +
  labs(title = "Italia: spread osservato e controfattuale senza APP e PEPP",
       x = NULL, y = "Spread vs Bund (punti base)",
       caption = "Controfattuale = spread osservato - (beta_APP x stock APP + beta_PEPP x acquisti PEPP), coefficienti del modello 2000-2025.") +
  tema

# -----------------------------------------------
# Salvataggio
# -----------------------------------------------
salva <- function(grafico, nome, altezza) {
  ggsave(file.path("figure", paste0(nome, ".svg")), grafico, width = 9, height = altezza)
  ggsave(file.path("figure", paste0(nome, ".png")), grafico, width = 9, height = altezza, dpi = 200, bg = "white")
}
salva(fig1, "fig1_spread_periferici", 7)
salva(fig2, "fig2_spread_core", 5)
salva(fig3, "fig3_controfattuale_italia", 5)

cat("Grafici salvati nella cartella figure/\n")
