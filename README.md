# Gli spread sovrani nell'Unione Economica e Monetaria (2000–2025)

**Un'analisi empirica degli effetti di politica fiscale e monetaria**

Tesi di laurea in Economia e Finanza, Sapienza Università di Roma (A.A. 2025–2026)
Autore: **Raffaele De Simone** · Relatori: Prof. Paolo D'Imperio, Prof.ssa Bianca Giannini

---

> **English summary** — This repository contains the R code of my degree thesis on the drivers of euro area sovereign spreads (10-year yield vs. the German Bund), January 2000 – April 2025. A country fixed-effects panel model on 9 euro area countries relates spreads to macroeconomic fundamentals, fiscal variables and ECB conventional and unconventional policy (deposit rate, CBPP, LTRO, APP, PEPP), following Afonso, Jalles and Kazemi (2020). Markets largely ignored fundamentals before 2008 (R² 0.17) and priced them heavily afterwards (R² 0.75). A counterfactual exercise shows APP and PEPP acted as complements: APP compressed spreads uniformly, while PEPP, free from the capital key, targeted Italy and Spain at the height of the 2020 shock.

## Domanda di ricerca

Come è cambiata nel tempo la sensibilità degli spread sovrani dell'area euro ai fondamentali macroeconomici e fiscali? E quanto hanno contribuito gli strumenti convenzionali e non convenzionali della BCE (tasso sui depositi, CBPP, LTRO, APP, PEPP) a contenerli?

## Dati e metodo

- **Panel mensile**: 9 Paesi dell'area euro (Italia, Spagna, Portogallo, Grecia, Francia, Belgio, Austria, Paesi Bassi, Finlandia), gennaio 2000 – aprile 2025.
- **Variabile dipendente**: spread del decennale rispetto al Bund tedesco, in punti base.
- **Regressori**:
  - *mercato e macro*: produzione industriale relativa alla Germania, tasso di cambio effettivo reale (REER), VIX, bid-ask spread;
  - *politica fiscale*: differenziali di debito/PIL, saldo di bilancio e partite correnti rispetto alla Germania, procedura per disavanzo eccessivo (EDP);
  - *politica monetaria BCE*: tasso sui depositi (DF), QE1 (CBPP1 + CBPP2 + LTRO), stock APP, acquisti PEPP per Paese.
- **Stimatore**: panel a effetti fissi di Paese (`plm`, modello *within*), seguendo l'impostazione di Afonso, Jalles e Kazemi (2020).
- **Estensioni**: stima su tre finestre temporali (2000–07, 2008–19, 2020–25), robustezza escludendo il 2020 e analisi controfattuale sugli spread dei Paesi periferici in assenza di APP e PEPP.

## Grafici

![Spread periferici](figure/fig1_spread_periferici.svg)

![Spread core](figure/fig2_spread_core.svg)

![Controfattuale Paesi periferici](figure/fig3_controfattuale_periferici.svg)

![Compressione giugno 2020](figure/fig4_compressione_giugno2020.svg)

## Risultati

### Tavola 1 — Modello sul campione completo e confronto con Afonso et al. (2020)

Variabile dipendente: spread decennale vs Bund (punti base). Errori standard tra parentesi. \*, \*\*, \*\*\*: significatività al 10%, 5%, 1%.

| Variabile | Afonso et al. (2020) | 2000–2025 | 2000–2025 senza 2020 |
|---|---|---|---|
| **Mercato e fondamentali** | | | |
| Produzione industriale relativa (IP) | −9,70\*\* (3,40) | −2,77\*\*\* (0,24) | −2,56\*\*\* (0,25) |
| Tasso di cambio reale (REER) | −3,24 (3,00) | +7,62\*\*\* (0,66) | +8,01\*\*\* (0,67) |
| Incertezza globale (VIX) | +0,31 (0,60) | +1,53\*\*\* (0,28) | +2,03\*\*\* (0,31) |
| Liquidità (bid-ask) | +6,19\*\*\* (0,79) | +7,19\*\*\* (0,11) | +7,13\*\*\* (0,11) |
| **Politica fiscale** | |  | |
| Differenza debito/PIL | +5,94\*\*\* (1,70) | +2,09\*\*\* (0,23) | +2,63\*\*\* (0,24) |
| Differenza saldo di bilancio | −20,59\*\*\* (6,00) | −7,31\*\*\* (0,99) | −6,87\*\*\* (1,00) |
| Procedura disavanzo eccessivo (EDP) | +59,54\*\* (23,40) | +46,16\*\*\* (15,11) | +43,27\*\*\* (15,16) |
| **Politica monetaria** | |  | |
| Tasso sui depositi BCE | −66,44\*\* (21,20) | +1,12 (1,88) | −0,01 (1,92) |
| Acquisti di prima generazione (QE1) | −0,150 (0,100) | +0,111\*\*\* (0,010) | +0,111\*\*\* (0,010) |
| APP (stock, mld €) | — | −0,0105\*\*\* (0,0026) | −0,0125\*\*\* (0,0027) |
| PEPP (acquisti mensili, mld €) | — | −5,12\*\*\* (1,24) | −4,68\*\*\* (1,60) |
| **R²** | 0,599 | 0,738 | 0,745 |
| **Osservazioni** | 1.940 | 2.715 | 2.607 |

### Tavola 2 — Analisi per finestre temporali

| Variabile | 2000–2007 | 2008–2019 | 2020–2025 | 2021–2025 senza 2020 |
|---|---|---|---|---|
| Produzione industriale relativa (IP) | −0,32 | −10,63\*\*\* | +0,25 | +0,50\*\* |
| Tasso di cambio reale (REER) | −0,62 | +15,86\*\*\* | −0,82 | +1,09 |
| Incertezza globale (VIX) | +0,14 | +2,09\*\*\* | +1,75\*\*\* | +2,03\*\*\* |
| Liquidità (bid-ask) | +7,84\*\*\* | +5,89\*\*\* | +6,94\*\*\* | +4,34\*\*\* |
| Differenza debito/PIL | +0,36 | −0,85 | +0,71\*\*\* | −0,09 |
| Differenza saldo di bilancio | +1,11 | −9,41\*\*\* | −4,37\*\*\* | −6,63\*\*\* |
| Procedura disavanzo eccessivo (EDP) | +0,54 | +32,32 | +15,24 | +18,96\* |
| Tasso sui depositi BCE | +9,36\*\*\* | −35,20\*\*\* | +7,74\*\*\* | +7,50\*\*\* |
| Acquisti di prima generazione (QE1) | non attivo | −0,032\* | non attivo | non attivo |
| APP (stock, mld €) | non attivo | −0,0145\*\* | +0,0449\*\*\* | +0,0595\*\*\* |
| PEPP (acquisti mensili, mld €) | non attivo | non attivo | −0,78\*\* | −1,67\*\*\* |
| **R²** | 0,166 | 0,754 | 0,523 | 0,533 |
| **Osservazioni** | 843 | 1.296 | 576 | 468 |

### Tavola 3 — Spread osservato e controfattuale in tre momenti chiave (punti base)

| Paese | Data | Osservato | Effetto APP | Effetto PEPP | Senza APP e PEPP |
|---|---|---|---|---|---|
| Italia | giu 2020 | 170,0 | 30,4 | 109,7 | 310,0 |
|  | dic 2021 | 147,5 | 34,4 | 41,7 | 223,6 |
|  | giu 2022 | 187,6 | 36,0 | 7,0 | 230,6 |
| Spagna | giu 2020 | 94,5 | 30,4 | 68,5 | 193,3 |
|  | dic 2021 | 74,2 | 34,4 | 29,1 | 137,8 |
|  | giu 2022 | 119,4 | 36,0 | 1,3 | 156,8 |
| Portogallo | giu 2020 | 94,0 | 30,4 | 13,4 | 137,7 |
|  | dic 2021 | 65,2 | 34,4 | 2,5 | 102,1 |
|  | giu 2022 | 116,8 | 36,0 | 2,1 | 154,9 |
| Grecia | giu 2020 | 180,4 | 30,4 | 15,9 | 226,6 |
|  | dic 2021 | 134,0 | 34,4 | 4,1 | 172,5 |
|  | giu 2022 | 304,9 | 36,0 | −1,6 | 339,3 |

### In sintesi

- **Prima del 2008 i fondamentali non venivano prezzati** (R² 0,17): è la conferma empirica dell'*underpricing* del rischio sovrano. Con la crisi i mercati si "svegliano" e produzione, competitività e saldo di bilancio diventano fortemente significativi (R² 0,75).
- **I conti pubblici contano**: un punto di PIL in più di saldo di bilancio rispetto alla Germania riduce lo spread di circa 7 pb; l'apertura di una procedura per disavanzo eccessivo lo alza di circa 46 pb.
- **APP e PEPP sono complementari**: l'APP comprime gli spread in modo uniforme (30–36 pb per tutti i Paesi), mentre il PEPP, potendo derogare alla *capital key*, agisce in modo mirato: a giugno 2020 circa 110 pb per l'Italia e 69 pb per la Spagna, contro 13–16 pb per Portogallo e Grecia.

## Struttura del repository

```
├── run_all.R                     esegue l'intera analisi in ordine
├── R/
│   ├── 01_dati_e_panel.R         lettura del dataset e costruzione del panel
│   ├── 02_modello_completo.R     modello a effetti fissi 2000–2025
│   ├── 03_finestre_temporali.R   stime 2000–07, 2008–19, 2020–25
│   ├── 04_robustezza_no2020.R    ristima senza lo shock pandemico
│   ├── 05_controfattuale.R       spread senza APP e PEPP (Paesi periferici)
│   └── 06_grafici.R              grafici della tesi (ggplot2) salvati in figure/
├── data/
│   └── README.md                 descrizione dei dati e delle fonti
└── figure/                       grafici generati da R/06_grafici.R
```

## Come riprodurre l'analisi

1. Installare i pacchetti: `install.packages(c("readxl", "dplyr", "tidyr", "plm", "ggplot2", "svglite"))`
2. Inserire nella cartella `data/` i file Excel descritti in `data/README.md`.
3. Impostare la cartella del repository come working directory e lanciare `source("run_all.R")`.

## Fonti dei dati

Investing.com, Bloomberg, Fondo Monetario Internazionale, Eurostat, FRED, ECB Data Portal.

## Riferimento principale

Afonso, A., Jalles, J. T., & Kazemi, M. (2020). *The effects of macroeconomic, fiscal and monetary policy announcements on sovereign bond spreads.* International Review of Law and Economics, 63.

## Contatti

Raffaele De Simone
