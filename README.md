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

## Risultati principali

| | 2000–2025 | 2000–2007 | 2008–2019 | 2020–2025 |
|---|---|---|---|---|
| R² | 0,738 | 0,166 | 0,754 | 0,523 |
| Osservazioni | 2.715 | 843 | 1.296 | 576 |

- **Prima del 2008 i fondamentali non venivano prezzati** (R² 0,17, nessun fondamentale significativo): è la conferma empirica dell'*underpricing* del rischio sovrano. Con la crisi i mercati si "svegliano" e produzione, competitività e saldo di bilancio diventano fortemente significativi (R² 0,75).
- **Conti pubblici**: sul campione completo, un punto di PIL in più di saldo di bilancio rispetto alla Germania riduce lo spread di circa 7 pb; l'apertura di una procedura per disavanzo eccessivo lo alza di circa 46 pb.
- **APP e PEPP sono complementari**: l'APP comprime gli spread in modo uniforme (circa 30–36 pb per tutti i Paesi nei momenti chiave), mentre il PEPP, potendo derogare alla *capital key*, agisce in modo mirato. A giugno 2020 la compressione stimata attribuibile al PEPP è di circa 110 pb per l'Italia e 69 pb per la Spagna, contro 13–16 pb per Portogallo e Grecia.

Le tabelle complete, con il confronto con Afonso et al. (2020), sono prodotte dagli script in `R/`.

## Grafici

**Spread sovrani dei Paesi periferici rispetto al Bund**
![Spread periferici](figure/fig1_spread_periferici.svg)

**Spread sovrani dei Paesi core rispetto al Bund**
![Spread core](figure/fig2_spread_core.svg)

**Italia: spread osservato e controfattuale senza APP e PEPP**
![Controfattuale Italia](figure/fig3_controfattuale_italia.svg)

*I grafici sono generati dallo script `R/06_grafici.R`. Il codice corrisponde alla versione finale dei dati (ottobre 2026), per cui alcuni valori possono differire leggermente da quelli riportati nel testo della tesi.*

## Struttura del repository

```
├── run_all.R                     esegue l'intera analisi in ordine
├── R/
│   ├── 01_dati_e_panel.R         lettura del dataset e costruzione del panel
│   ├── 02_modello_completo.R     modello a effetti fissi 2000–2025
│   ├── 03_finestre_temporali.R   stime 2000–07, 2008–19, 2020–25
│   ├── 04_robustezza_no2020.R    ristima senza lo shock pandemico
│   ├── 05_controfattuale.R       spread senza APP e PEPP (Paesi periferici)
│   └── 06_grafici.R              grafici (ggplot2) salvati in figure/
├── data/
│   └── README.md                 descrizione del dataset e delle fonti
└── figure/                       grafici generati da R/06_grafici.R
```

## Come riprodurre l'analisi

1. Installare i pacchetti: `install.packages(c("readxl", "dplyr", "tidyr", "plm", "ggplot2", "svglite"))`
2. Inserire `master_dataset_europa.xlsx` nella cartella `data/` (vedi `data/README.md`).
3. Impostare la cartella del repository come working directory e lanciare `source("run_all.R")`.

## Fonti dei dati

Investing.com, Bloomberg, Fondo Monetario Internazionale, Eurostat, FRED, ECB Data Portal.

## Riferimento principale

Afonso, A., Jalles, J. T., & Kazemi, M. (2020). *The effects of macroeconomic, fiscal and monetary policy announcements on sovereign bond spreads.* International Review of Law and Economics, 63.

## Contatti

Raffaele De Simone
