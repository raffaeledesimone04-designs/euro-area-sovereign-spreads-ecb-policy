# Sovereign spread drivers in the Euro Area (2000–2025)

**A fixed-effects panel analysis of macroeconomic fundamentals, fiscal policy and ECB monetary policy, with an APP/PEPP counterfactual**

Tesi: *Gli spread sovrani nell'Unione Economica e Monetaria (2000–2025). Un'analisi empirica degli effetti di politica fiscale e monetaria*

Tesi di laurea in Economia e Finanza, Sapienza Università di Roma (A.A. 2025–2026)
Autore: **Raffaele De Simone** · Relatore interno: Prof. Paolo D'Imperio · Relatrice esterna: Dott.ssa Bianca Giannini
Tesi svolta durante il tirocinio presso il Ministero dell'Economia e delle Finanze.

---

> **English summary** — This repository contains the R code of my degree thesis on the drivers of euro area sovereign spreads (10-year yield vs. the German Bund), January 2000 – April 2025. A country fixed-effects panel model on 9 euro area countries relates spreads to macroeconomic fundamentals, fiscal variables and ECB conventional and unconventional policy (deposit rate, CBPP, LTRO, APP, PEPP), following Afonso, Jalles and Kazemi (2020). Markets largely ignored fundamentals before 2008 (R² 0.15) and priced them heavily afterwards (R² 0.76). A counterfactual exercise shows APP and PEPP acted as complements: APP compressed spreads uniformly, while PEPP, free from the capital key, targeted Italy and Spain at the height of the 2020 shock.

## Domanda di ricerca

Indagare le determinanti degli spread sovrani nell'area euro, la loro evoluzione nelle diverse fasi di mercato e quantificare il contributo della politica monetaria della BCE nella compressione di questo differenziale. Lo spread è la differenza di rendimento tra il titolo di Stato decennale di un Paese dell'area euro e il Bund tedesco, in punti base.

## Dati e metodo

$$spread_{it} = \alpha_i + \beta' X_{it} + \gamma' FP_{it} + \delta' MP_{it} + \varepsilon_{it}$$

Panel mensile di **9 Paesi dell'area euro** (Italia, Spagna, Portogallo, Grecia, Francia, Belgio, Austria, Paesi Bassi, Finlandia) da gennaio 2000 ad aprile 2025, per **2.712 osservazioni**. Il modello è un panel a effetti fissi di Paese ($\alpha_i$), seguendo Afonso, Jalles e Kazemi (2020); il test di Hausman porta a preferire gli effetti fissi agli effetti casuali.

| Variabile | Costruzione | Unità |
|---|---|---|
| **Spread** (variabile dipendente) | rendimento del decennale del Paese *i* meno rendimento del Bund tedesco di pari scadenza | punti base |
| **Variabili di mercato** ($X$) | | |
| Produzione industriale relativa (IP) | differenza logaritmica rispetto alla Germania dell'indice destagionalizzato e corretto per i giorni lavorativi: $[\ln(IP_{it}) - \ln(IP_{DE,t})] \times 100$ | punti percentuali |
| Tasso di cambio effettivo reale (REER) | numero indice in livello, deflazionato con l'IPC (2010 = 100); un valore di 110 indica una competitività di prezzo peggiore del 10% rispetto al 2010 | punti indice |
| Incertezza globale (VIX) | indice di volatilità implicita sull'S&P 500, comune a tutti i Paesi | punti indice |
| Liquidità (BID_ASK) | differenza tra prezzo di acquisto e di vendita del decennale, convertita da punti percentuali in punti base (× 100) | punti base |
| **Variabili fiscali** ($FP$) | | |
| Differenza debito/PIL (DEBT_DIFF) | debito lordo/PIL del Paese *i* meno quello della Germania | p.p. di PIL |
| Differenza saldo di bilancio (OB_DIFF) | saldo netto delle amministrazioni pubbliche/PIL del Paese *i* meno quello della Germania | p.p. di PIL |
| Procedura per disavanzo eccessivo (EDP) | variabile evento: +1 nel mese di apertura, −1 nel mese di chiusura, 0 negli altri mesi | evento |
| **Variabili monetarie** ($MP$) | | |
| Tasso sui depositi BCE (DF_liv) | livello dell'ultimo giorno del mese, comune a tutti i Paesi | % |
| Acquisti di prima generazione (QE1) | stock cumulato di CBPP1, CBPP2 e LTRO, comune a tutti i Paesi | mld € |
| Asset Purchase Programme (APP) | stock cumulato di PSPP, CSPP, CBPP3 e ABSPP, comune a tutti i Paesi (regola della *capital key*) | mld € |
| Pandemic Emergency Purchase Programme (PEPP) | acquisti netti mensili nel Paese *i* (flusso), specifici per Paese | mld € |

I differenziali fiscali sono costruiti rispetto alla Germania per coerenza con la variabile dipendente: i coefficienti misurano l'effetto di uno scostamento relativo e non di un livello assoluto. Le serie fiscali annuali sono riportate a frequenza mensile attribuendo a ogni mese il valore dell'anno.

## Grafici

![Spread periferici](figure/fig1_spread_periferici.svg)

![Spread core](figure/fig2_spread_core.svg)

*Nei grafici degli spread le aree grigie indicano la crisi del debito sovrano (maggio 2010, primo programma di assistenza alla Grecia – settembre 2012, annuncio delle OMT) e la crisi pandemica (marzo 2020 – giugno 2021). Le linee tratteggiate segnano tre interventi della BCE: l'annuncio delle **OMT** (settembre 2012), l'avvio degli acquisti dell'**APP** (marzo 2015) e l'avvio del **PEPP** (marzo 2020). Nel grafico dei Paesi periferici, come nella tesi, Italia e Spagna sono sull'asse sinistro, Portogallo e Grecia sull'asse destro.*


## Risultati

Variabile dipendente: spread sovrano a dieci anni rispetto alla Germania, in punti base. Errori standard robusti tra parentesi. \*, \*\* e \*\*\* indicano la significatività al 10%, 5% e 1%; ns = non significativo. Il coefficiente indica la variazione dello spread, in punti base, associata a un aumento unitario del regressore.

### Tavola 1 — Campione completo, finestre temporali e robustezza senza il 2020

| Variabile | Completo 2000–25 | 2000–07 | 2008–19 | 2020–25 | Completo escl. 2020 | 2021–25 escl. 2020 |
|---|---|---|---|---|---|---|
| **Fondamentali** | | | | | | |
| Produzione industriale relativa (IP) | −3,06\*\*\* (0,244) | −0,53 ns (0,383) | −9,90\*\*\* (0,860) | +0,25 ns (0,169) | −2,85\*\*\* (0,251) | +0,505\* (0,268) |
| Tasso di cambio reale (REER) | +6,75\*\*\* (0,677) | −0,47 ns (0,718) | +16,73\*\*\* (1,752) | −0,82 ns (0,667) | +7,12\*\*\* (0,685) | +1,09 ns (0,837) |
| Incertezza globale (VIX) | +1,09\*\*\* (0,288) | +0,52\* (0,274) | +2,46\*\*\* (0,513) | +1,75\*\*\* (0,141) | +1,54\*\*\* (0,312) | +2,03\*\*\* (0,263) |
| Liquidità di mercato (BID_ASK) | +7,37\*\*\* (0,113) | +8,82\*\*\* (3,111) | +6,01\*\*\* (0,138) | +6,94\*\*\* (0,975) | +7,31\*\*\* (0,113) | +4,34\*\*\* (1,283) |
| **Politica fiscale** | | | | | | |
| Differenza debito/PIL (DEBT_DIFF) | +1,99\*\*\* (0,234) | +0,25 ns (0,333) | +0,85\*\*\* (0,134) | +0,71\*\*\* (0,167) | +2,52\*\*\* (0,246) | −0,090 ns (0,223) |
| Differenza saldo di bilancio (OB_DIFF) | −10,67\*\*\* (0,960) | +0,67 ns (0,490) | −7,05\*\*\* (0,292) | −4,37\*\*\* (0,944) | −10,32\*\*\* (0,977) | −6,63\*\*\* (1,068) |
| Procedura disavanzo eccessivo (EDP) | +43,23\*\*\* (15,477) | +1,15 ns (11,01) | +38,56\* (20,31) | +15,24 ns (10,039) | +40,38\*\*\* (15,546) | +18,96\* (9,679) |
| **Politica monetaria** | | | | | | |
| Tasso sui depositi (DF_liv) | −1,13 ns (2,000) | +9,76\*\*\* (2,392) | −4,30\*\*\* (1,451) | +7,74\*\*\* (0,814) | −2,03 ns (2,044) | +7,50\*\*\* (1,058) |
| Acquisti di prima generazione (QE1) | −0,341\*\* (0,146) | non attivo | −0,63\*\*\* (0,230) | non attivo | −0,299\* (0,165) | non attivo |
| Programma di acquisto di attività (APP) | −0,0176\*\*\* (0,0027) | non attivo | −0,0125\*\* (0,0058) | +0,0449\*\*\* (0,0043) | −0,0194\*\*\* (0,0028) | +0,0595\*\*\* (0,0063) |
| Programma pandemico (PEPP) | −4,20\*\*\* (1,267) | non attivo | non attivo | −5,41\*\* (2,436) | −4,62\*\* (1,89) | −5,42\*\*\* (0,405) |
| **R²** | 0,726 | 0,150 | 0,758 | 0,523 | 0,733 | 0,533 |
| **Osservazioni** | 2.712 | 840 | 1.296 | 576 | 2.604 | 468 |

Unità: p.p. = punti percentuali di differenza rispetto alla Germania; punti indice = variazione di un punto dell'indice; pb = punti base; EDP = +1 apertura della procedura, −1 chiusura, 0 altrimenti; mld € = miliardi di euro.

**Campione completo 2000–2025.** I fondamentali macroeconomici, fiscali e gli interventi della BCE spiegano il 73% della variabilità degli spread (R² = 0,726), con segni coerenti con la letteratura e con Afonso et al. (2020). Un miglioramento di un punto percentuale del saldo di bilancio rispetto alla Germania riduce lo spread di circa 10 punti base, l'apertura di una procedura per disavanzo eccessivo lo aumenta di oltre 40. L'unica variabile non significativa è il tasso sui depositi: in venticinque anni la relazione tra tasso e spread ha cambiato più volte segno (tassi in rialzo fino al 2007, tagli fino a −0,50% nel 2019, rialzi fino al 4% nel 2023) e, stimando un unico coefficiente, gli effetti opposti si compensano.

**2000–2007: il rischio sovrano è sottoprezzato.** Il modello spiega solo il 15% della variabilità degli spread. Il valore basso non è un limite della stima ma la conferma empirica dell'underpricing (Gibson et al., 2014): né la produzione industriale, né il cambio reale, né il debito o il saldo di bilancio risultano significativi. I mercati trattavano il debito periferico e quello tedesco come equivalenti; contano solo la liquidità (bid-ask) e il tasso di policy.

**2008–2019: i mercati si "svegliano".** Con la crisi si attiva il meccanismo di *wake-up call* (Beirne e Fratzscher, 2013): l'R² sale a 0,76 e produzione industriale, competitività e saldo di bilancio diventano fortemente significativi. Il tasso sui depositi ha segno negativo: nonostante i tagli della BCE gli spread periferici continuavano ad allargarsi, segno che la politica convenzionale da sola non bastava. Gli strumenti non convenzionali (QE1 e poi APP) mostrano invece un effetto di compressione significativo.

**2020–2025: prevale la politica monetaria.** I fondamentali reali perdono rilevanza (R² = 0,52) e gli spread sono guidati dagli interventi di policy e dall'avversione al rischio globale. Il PEPP comprime gli spread (−5,41 pb per miliardo di acquisti mensili), confermando la sua funzione anti-frammentazione (Altavilla et al., 2021). Il segno positivo dell'APP non è causale: dal 2023 lo stock si riduce (quantitative tightening) mentre gli spread scendono con la normalizzazione post-pandemica.

**Robustezza: esclusione del 2020.** Ristimando il modello senza le osservazioni del 2020, i risultati restano invariati. L'R² del campione completo sale da 0,726 a 0,733; nella finestra 2021–2025 il coefficiente del PEPP resta stabile (da −5,41 a −5,42) e diventa significativo all'1%, e anche il segno positivo dell'APP si conferma, a riprova che è legato al quantitative tightening e non alla volatilità del 2020.

### Tavola 2 — Analisi controfattuale: compressione dello spread dovuta ad APP e PEPP (punti base)

$$\text{Spread controfattuale}_{it} = \text{Spread osservato}_{it} - (\beta_{APP} \times APP_t + \beta_{PEPP} \times PEPP_{it})$$

con $\beta_{APP} = -0{,}0176$ (campione completo) e $\beta_{PEPP} = -5{,}41$ (finestra 2020–2025, l'unica in cui il programma è stato operativo). L'APP è comune a tutti i Paesi (regola della *capital key*), il PEPP è specifico per Paese.

| Paese | Data | Spread osservato | Effetto APP | Effetto PEPP | Effetto complessivo | Spread controfattuale |
|---|---|---|---|---|---|---|
| Italia | giu 2020 | 169,9 | 51,0 | 116,0 | 167,0 | 336,9 |
|  | fine 2021 | 147,5 | 57,8 | 44,1 | 101,9 | 249,4 |
|  | giu 2022 | 187,7 | 60,5 | 7,4 | 67,8 | 255,5 |
| Spagna | giu 2020 | 94,5 | 51,0 | 72,4 | 123,4 | 217,9 |
|  | fine 2021 | 74,2 | 57,8 | 30,8 | 88,6 | 162,9 |
|  | giu 2022 | 119,5 | 60,5 | 1,4 | 61,9 | 181,4 |
| Portogallo | giu 2020 | 94,0 | 51,0 | 14,2 | 65,2 | 159,2 |
|  | fine 2021 | 65,2 | 57,8 | 2,6 | 60,5 | 125,7 |
|  | giu 2022 | 116,8 | 60,5 | 2,3 | 62,7 | 179,5 |
| Grecia | giu 2020 | 180,3 | 51,0 | 16,8 | 67,8 | 248,2 |
|  | fine 2021 | 134,0 | 57,8 | 4,3 | 62,2 | 196,2 |
|  | giu 2022 | 304,9 | 60,5 | −1,7 | 58,8 | 363,7 |

I tre momenti sono il picco degli acquisti PEPP (giugno 2020), la fine del 2021 (acquisti PEPP in conclusione) e il picco dello stock APP (giugno 2022). Il risultato più rilevante è la compressione operata dal PEPP a giugno 2020, mese di massima tensione: oltre 160 punti base per l'Italia (a fronte di 21,4 miliardi di acquisti in quel solo mese) e circa 120 per la Spagna, contro 65–68 per Portogallo e Grecia. L'asimmetria riflette la concentrazione mirata degli acquisti sui Paesi più a rischio, resa possibile dalla deroga alla *capital key*. Nel momento di stock massimo dell'APP (giugno 2022) la componente comune spiega da sola circa 60 punti base di compressione per tutti i Paesi: i due strumenti sono complementari.

![Controfattuale Paesi periferici](figure/fig3_controfattuale_periferici.svg)

![Compressione giugno 2020](figure/fig4_compressione_giugno2020.svg)

*Fonte dei grafici: elaborazione dell'autore su dati Investing.com, BCE e stime del modello panel a effetti fissi.*

## Risultati in sintesi

**1. La sensibilità dei mercati ai fondamentali cambia nel tempo.** Tra il 2000 e il 2007 nessun fondamentale è significativo e il modello spiega appena il 15% della variabilità degli spread: è la conferma empirica dell'*underpricing* del rischio sovrano. Con lo shock del 2008 si attiva la *wake-up call* dei mercati, l'R² sale a 0,758 e produzione industriale, competitività esterna e saldo di bilancio diventano fortemente significativi. Nella fase 2020–2025 i fondamentali reali perdono rilevanza e gli spread sono guidati dagli interventi di policy e dall'avversione al rischio globale (R² = 0,523).

**2. Conti pubblici e politica monetaria convenzionale.** Sull'intero periodo il peggioramento dei fondamentali e delle finanze pubbliche amplia i differenziali: un punto di PIL in più di saldo di bilancio rispetto alla Germania riduce lo spread di circa 10 punti base, l'apertura di una procedura per disavanzo eccessivo lo aumenta di oltre 40. Il tasso sui depositi della BCE cambia invece segno nelle tre fasi: durante la crisi del debito i tagli dei tassi non sono bastati a contenere gli spread, ed è da qui che nasce il ricorso agli strumenti non convenzionali. I risultati restano invariati escludendo il 2020.

**3. APP e PEPP sono complementari.** Nel giugno 2020, mese di massima tensione, la compressione stimata supera i 160 punti base per l'Italia e si attesta intorno ai 120 per la Spagna, contro i 65–68 di Portogallo e Grecia; in questa fase è dovuta soprattutto al PEPP (116, 72, 14 e 17 punti base), mentre l'APP contribuisce in modo uniforme con circa 51 punti base. Nel giugno 2022 la componente comune dell'APP spiega da sola 60,5 punti base per tutti i Paesi. L'APP ha agito in modo omogeneo e strutturale; il PEPP, potendo derogare alla *capital key*, è intervenuto in modo mirato e tempestivo dove il rischio di frammentazione era più acuto.

**Implicazioni di policy.** Attraverso strumenti flessibili e mirati come il PEPP, la BCE agisce di fatto come prestatore di ultima istanza per i mercati sovrani. Preservarne la piena operatività è cruciale per prevenire dinamiche di frammentazione finanziaria nell'area euro.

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

## Riferimenti bibliografici

- Abbate, A., & Thaler, D. (2023). Optimal monetary policy with the risk-taking channel. *European Economic Review*, 152, 104333.
- Afonso, A., & Jalles, J. T. (2019). Quantitative easing and sovereign yield spreads: euro-area time-varying evidence. *Journal of International Financial Markets, Institutions and Money*, 58, 208–224.
- Afonso, A., Jalles, J. T., & Kazemi, M. (2020). The effects of macroeconomic, fiscal and monetary policy announcements on sovereign bond spreads. *International Review of Law and Economics*, 63, 105924.
- Alesina, A., De Broeck, M., Prati, A., & Tabellini, G. (1992). Default risk on government debt in OECD countries. *Economic Policy*, 7(15), 427–463.
- Altavilla, C., Lemke, W., Linzert, T., Tapking, J., & von Landesberger, J. (2021). *Assessing the efficacy, efficiency and potential side effects of the ECB's monetary policy instruments since 2014* (ECB Occasional Paper n. 278).
- Altavilla, C., Pagano, M., & Simonelli, S. (2017). Bank exposures and sovereign stress transmission. *Review of Finance*, 21(6), 2103–2139.
- Arghyrou, M., & Kontonikas, A. (2012). The EMU sovereign-debt crisis: fundamentals, expectations and contagion. *Journal of International Financial Markets, Institutions and Money*, 22(4), 658–677.
- Arnold, I. J. M. (2023). The activation conditions of the Transmission Protection Instrument: Flawed by design? *Intereconomics*, 58(5), 254–259.
- Balduzzi, P., Brancati, E., Brianti, M., & Schiantarelli, F. (2023). Political risk, populism and the economy. *The Economic Journal*, 133(653), 1677–1704.
- Banca d'Italia. (2024). *Rapporto sulla stabilità finanziaria*, n. 1/2024.
- Beber, A., Brandt, M., & Kavajecz, K. (2009). Flight-to-quality or flight-to-liquidity? Evidence from the euro-area bond market. *The Review of Financial Studies*, 22(3), 925–957.
- Beirne, J., & Fratzscher, M. (2013). The pricing of sovereign risk and contagion during the European sovereign debt crisis. *Journal of International Money and Finance*, 34, 60–82.
- Bernanke, B., Reinhart, V., & Sack, B. (2004). Monetary policy alternatives at the zero bound: An empirical assessment. *Brookings Papers on Economic Activity*, 2004(2), 1–78.
- Bernoth, K., & Erdogan, B. (2012). Sovereign bond yield spreads: A time-varying coefficient approach. *Journal of International Money and Finance*, 31(3), 639–656.
- Carnazza, G., & Liberati, P. (2021). The asymmetric impact of the pandemic crisis on interest rates on public debt in the Eurozone. *Journal of Policy Modeling*, 43(3), 521–542.
- Codogno, L., Favero, C., & Missale, A. (2003). Yield spreads on EMU government bonds. *Economic Policy*, 18(37), 503–532.
- De Santis, R. A. (2016). *Impact of the asset purchase programme on euro area government bond yields using market news* (ECB Working Paper n. 1939).
- Draghi, M. (2012, 26 luglio). *Speech at the Global Investment Conference*. European Central Bank, Londra.
- Eser, F., & Schwaab, B. (2016). Evaluating the impact of unconventional monetary policy measures: Empirical evidence from the ECB's Securities Markets Programme. *Journal of Financial Economics*, 119(1), 147–167.
- European Central Bank. (2009, 4 giugno). *Purchase programme for covered bonds*.
- European Central Bank. (2011, 3 novembre). *ECB announces details of its new covered bond purchase programme (CBPP2)*.
- European Central Bank. (2015, 22 gennaio). *ECB announces expanded asset purchase programme*.
- European Central Bank. (2020). *Pandemic emergency purchase programme (PEPP)*. https://www.ecb.europa.eu/mopo/implement/pepp/html/index.en.html
- European Central Bank. (2022, 21 luglio). *The Transmission Protection Instrument*.
- European Central Bank. (2024). *What is the deposit facility rate?* ECB Explainers.
- European Central Bank. (2025a). *Asset purchase programmes*.
- European Central Bank. (2025b). *Key ECB interest rates*. ECB Data Portal.
- Gibson, H. D., Hall, S. G., & Tavlas, G. S. (2014). Fundamentally wrong: Market pricing of sovereigns and the Greek financial crisis. *Journal of Macroeconomics*, 39, 405–419.
- Gourinchas, P.-O., Philippon, T., & Vayanos, D. (2017). The analytics of the Greek crisis. *NBER Macroeconomics Annual*, 31(1), 1–81.
- Gross, M., & Kok, C. (2013). *Measuring contagion potential among sovereigns and banks using a mixed-cross-section GVAR* (ECB Working Paper n. 1570).
- Hausman, J. A. (1978). Specification tests in econometrics. *Econometrica*, 46(6), 1251–1271.
- Kalan, F., Popescu, M., & Reynaud, J. (2018). *Thou shalt not breach: The impact on sovereign spreads of noncomplying with the EU fiscal rules* (IMF Working Paper n. 18/87).
- Palomba, G. (2008). *Econometria dei dati panel*. Carocci Editore.
- Poghosyan, T. (2014). Long-run and short-run determinants of sovereign bond yields in advanced economies. *Economic Systems*, 38(1), 100–114.
- Rostagno, M., Altavilla, C., Carboni, G., Lemke, W., Motto, R., Saint Guilhem, A., & Yiangou, J. (2019). *A tale of two decades: The ECB's monetary policy at 20* (ECB Working Paper n. 2346).

## Contatti

Raffaele De Simone
