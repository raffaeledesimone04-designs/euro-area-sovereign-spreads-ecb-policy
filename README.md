# Sovereign spread drivers in the Euro Area (2000–2025)

**A fixed-effects panel analysis of macroeconomic fundamentals, fiscal policy and ECB monetary policy, with an APP/PEPP counterfactual**

Raffaele De Simone · Sapienza University of Rome · Supervisors: Prof. Paolo D'Imperio, Dr. Bianca Giannini

---

What drives euro area sovereign spreads, how has their sensitivity to fundamentals changed across market phases, and how much has ECB policy contributed to compressing them? This repository contains the R code and the charts of the analysis: a country fixed-effects panel on 9 euro area countries, January 2000 – April 2025, relating the 10-year spread over the German Bund to macroeconomic fundamentals, fiscal variables and ECB conventional and unconventional policy (deposit rate, CBPP, LTRO, APP, PEPP), followed by a counterfactual on the peripheral countries in the absence of APP and PEPP.

## Data and method

$$spread_{it} = \alpha_i + \beta' X_{it} + \gamma' FP_{it} + \delta' MP_{it} + \varepsilon_{it}$$

Monthly panel of **9 euro area countries** (Italy, Spain, Portugal, Greece, France, Belgium, Austria, Netherlands, Finland), January 2000 – April 2025, **2,712 observations**. Country fixed effects ($\alpha_i$), following Afonso, Jalles and Kazemi (2020); the Hausman test favours fixed over random effects. Estimated on the full sample, on three windows (2000–07, 2008–19, 2020–25) and excluding 2020 as a robustness check.

| Variable | Construction | Unit |
|---|---|---|
| **Spread** (dependent variable) | 10-year yield of country *i* minus the 10-year German Bund yield | basis points |
| **Market variables** ($X$) | | |
| Relative industrial production (IP) | log difference vs. Germany of the seasonally and calendar adjusted index: $[\ln(IP_{it}) - \ln(IP_{DE,t})] \times 100$ | percentage points |
| Real effective exchange rate (REER) | CPI-deflated index level (2010 = 100); 110 means price competitiveness 10% worse than in 2010 | index points |
| Global uncertainty (VIX) | implied volatility of the S&P 500, common to all countries | index points |
| Liquidity (BID_ASK) | bid-ask spread on the 10-year bond, converted from percentage points to basis points (× 100) | basis points |
| **Fiscal variables** ($FP$) | | |
| Debt-to-GDP differential (DEBT_DIFF) | gross debt/GDP of country *i* minus that of Germany | p.p. of GDP |
| Budget balance differential (OB_DIFF) | general government net lending/GDP of country *i* minus that of Germany | p.p. of GDP |
| Excessive deficit procedure (EDP) | event variable: +1 in the month the procedure opens, −1 when it closes, 0 otherwise | event |
| **Monetary variables** ($MP$) | | |
| ECB deposit facility rate (DF_liv) | end-of-month level, common to all countries | % |
| First-generation purchases (QE1) | cumulative stock of CBPP1, CBPP2 and LTRO, common to all countries | € bn |
| Asset Purchase Programme (APP) | cumulative stock of PSPP, CSPP, CBPP3 and ABSPP, common to all countries (capital key) | € bn |
| Pandemic Emergency Purchase Programme (PEPP) | monthly net purchases in country *i* (flow), country-specific | € bn |

Fiscal variables are built relative to Germany, consistently with the dependent variable. Annual fiscal series are carried to monthly frequency.

## Charts

![Peripheral spreads](figure/fig1_spread_periferici.svg)

![Core spreads](figure/fig2_spread_core.svg)

*Shaded areas: sovereign debt crisis (May 2010 – September 2012) and pandemic crisis (March 2020 – June 2021). Dashed lines: start or announcement of ECB instruments — CBPP1 (Jul 2009), SMP (May 2010), CBPP2 and 3-year LTRO (Nov–Dec 2011), OMT (Sep 2012), APP (Mar 2015), PEPP (Mar 2020), TPI (Jul 2022). Peripheral chart: Italy and Spain on the left axis, Portugal and Greece on the right axis.*

![Counterfactual](figure/fig3_controfattuale_periferici.svg)

![June 2020 compression](figure/fig4_compressione_giugno2020.svg)

## Results

Dependent variable: 10-year sovereign spread vs. Germany, basis points. Robust standard errors in parentheses. \*, \*\*, \*\*\* = significant at 10%, 5%, 1%; ns = not significant.

### Table 1 — Full sample, time windows and robustness excluding 2020

| Variable | Full 2000–25 | 2000–07 | 2008–19 | 2020–25 | Full excl. 2020 | 2021–25 |
|---|---|---|---|---|---|---|
| **Fundamentals** | | | | | | |
| IP | −3.06\*\*\* (0.244) | −0.53 ns (0.383) | −9.90\*\*\* (0.860) | +0.25 ns (0.169) | −2.85\*\*\* (0.251) | +0.505\* (0.268) |
| REER | +6.75\*\*\* (0.677) | −0.47 ns (0.718) | +16.73\*\*\* (1.752) | −0.82 ns (0.667) | +7.12\*\*\* (0.685) | +1.09 ns (0.837) |
| VIX | +1.09\*\*\* (0.288) | +0.52\* (0.274) | +2.46\*\*\* (0.513) | +1.75\*\*\* (0.141) | +1.54\*\*\* (0.312) | +2.03\*\*\* (0.263) |
| BID_ASK | +7.37\*\*\* (0.113) | +8.82\*\*\* (3.111) | +6.01\*\*\* (0.138) | +6.94\*\*\* (0.975) | +7.31\*\*\* (0.113) | +4.34\*\*\* (1.283) |
| **Fiscal policy** | | | | | | |
| DEBT_DIFF | +1.99\*\*\* (0.234) | +0.25 ns (0.333) | +0.85\*\*\* (0.134) | +0.71\*\*\* (0.167) | +2.52\*\*\* (0.246) | −0.090 ns (0.223) |
| OB_DIFF | −10.67\*\*\* (0.960) | +0.67 ns (0.490) | −7.05\*\*\* (0.292) | −4.37\*\*\* (0.944) | −10.32\*\*\* (0.977) | −6.63\*\*\* (1.068) |
| EDP | +43.23\*\*\* (15.477) | +1.15 ns (11.01) | +38.56\* (20.31) | +15.24 ns (10.039) | +40.38\*\*\* (15.546) | +18.96\* (9.679) |
| **Monetary policy** | | | | | | |
| DF_liv | −1.13 ns (2.000) | +9.76\*\*\* (2.392) | −4.30\*\*\* (1.451) | +7.74\*\*\* (0.814) | −2.03 ns (2.044) | +7.50\*\*\* (1.058) |
| QE1 | −0.341\*\* (0.146) | not active | −0.63\*\*\* (0.230) | not active | −0.299\* (0.165) | not active |
| APP | −0.0176\*\*\* (0.0027) | not active | −0.0125\*\* (0.0058) | +0.0449\*\*\* (0.0043) | −0.0194\*\*\* (0.0028) | +0.0595\*\*\* (0.0063) |
| PEPP | −4.20\*\*\* (1.267) | not active | not active | −5.41\*\* (2.436) | −4.62\*\* (1.89) | −5.42\*\*\* (0.405) |
| **R²** | 0.726 | 0.150 | 0.758 | 0.523 | 0.733 | 0.533 |
| **Observations** | 2,712 | 840 | 1,296 | 576 | 2,604 | 468 |

### Table 2 — Counterfactual: spread compression due to APP and PEPP (basis points)

$$\text{Counterfactual spread}_{it} = \text{Observed spread}_{it} - (\beta_{APP} \times APP_t + \beta_{PEPP} \times PEPP_{it})$$

with $\beta_{APP} = -0.0176$ (full sample) and $\beta_{PEPP} = -5.41$ (2020–25 window).

| Country | Date | Observed | APP effect | PEPP effect | Total effect | Counterfactual |
|---|---|---|---|---|---|---|
| Italy | Jun 2020 | 169.9 | 51.0 | 116.0 | 167.0 | 336.9 |
|  | End 2021 | 147.5 | 57.8 | 44.1 | 101.9 | 249.4 |
|  | Jun 2022 | 187.7 | 60.5 | 7.4 | 67.8 | 255.5 |
| Spain | Jun 2020 | 94.5 | 51.0 | 72.4 | 123.4 | 217.9 |
|  | End 2021 | 74.2 | 57.8 | 30.8 | 88.6 | 162.9 |
|  | Jun 2022 | 119.5 | 60.5 | 1.4 | 61.9 | 181.4 |
| Portugal | Jun 2020 | 94.0 | 51.0 | 14.2 | 65.2 | 159.2 |
|  | End 2021 | 65.2 | 57.8 | 2.6 | 60.5 | 125.7 |
|  | Jun 2022 | 116.8 | 60.5 | 2.3 | 62.7 | 179.5 |
| Greece | Jun 2020 | 180.3 | 51.0 | 16.8 | 67.8 | 248.2 |
|  | End 2021 | 134.0 | 57.8 | 4.3 | 62.2 | 196.2 |
|  | Jun 2022 | 304.9 | 60.5 | −1.7 | 58.8 | 363.7 |

## Key findings

1. **Markets' sensitivity to fundamentals changes over time** — from the underpricing of sovereign risk before 2008, to the wake-up call of the crisis, to policy-driven spreads after 2020.
2. **Public finances are priced, conventional policy is not enough** — budget balances and excessive deficit procedures move spreads, while rate cuts alone could not contain them during the debt crisis.
3. **APP and PEPP are complements** — the APP as a uniform, structural backstop; the PEPP, free from the capital key, as a targeted and timely anti-fragmentation tool.

## Repository structure

```
├── run_all.R                     runs the whole analysis in order
├── R/
│   ├── 01_dati_e_panel.R         data loading and panel construction
│   ├── 02_modello_completo.R     fixed-effects model, 2000–2025
│   ├── 03_finestre_temporali.R   2000–07, 2008–19, 2020–25 windows
│   ├── 04_robustezza_no2020.R    re-estimation excluding 2020
│   ├── 05_controfattuale.R       spreads without APP and PEPP
│   └── 06_grafici.R              charts (ggplot2), saved to figure/
├── data/
│   └── README.md                 data description and sources
└── figure/                       charts produced by R/06_grafici.R
```

## How to reproduce

1. Install the packages: `install.packages(c("readxl", "dplyr", "tidyr", "plm", "ggplot2", "svglite"))`
2. Put the Excel files described in `data/README.md` in `data/`.
3. Set the repository folder as working directory and run `source("run_all.R")`.

## Data sources

Investing.com, Bloomberg, IMF, Eurostat, FRED, ECB Data Portal.

## Contact

Raffaele De Simone
