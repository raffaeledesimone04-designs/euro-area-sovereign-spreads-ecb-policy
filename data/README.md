# Dataset

Gli script di stima (01–05) leggono il file `data/master_dataset_europa.xlsx`, con un foglio per ciascuna serie (frequenza mensile, 2000–2025).

Lo script dei grafici (06) legge i file con i dati dei grafici della tesi:

- `data/Grafici spread sovrani.xlsx`: spread mensili vs Bund (fogli `2000-2025 periferici` e `2000-2025 core`);
- `data/Italia_Controfattuale3.xlsx`: spread osservato, componenti APP e PEPP e spread controfattuale per Italia, Spagna, Portogallo e Grecia (foglio `Scomposizione paesi`, con βAPP = −0,0176 e βPEPP = −5,41).

| Foglio | Contenuto | Unità |
|---|---|---|
| `Spread_10Y` | spread del decennale rispetto al Bund, per Paese | punti base |
| `IP` | produzione industriale destagionalizzata (2010 = 100) | indice |
| `REER` | tasso di cambio effettivo reale (2010 = 100) | indice |
| `VIX` | indice di volatilità implicita | indice |
| `BID_ASK` | differenziale denaro-lettera sui titoli decennali | punti percentuali |
| `Debt_GDP`, `OB`, `CAB` | debito/PIL, saldo di bilancio/PIL, partite correnti/PIL (annuali, riportati a mensili) | % del PIL |
| `EDP` | procedura per disavanzo eccessivo: +1 apertura, −1 chiusura, 0 altrimenti | evento |
| `DF_liv` | tasso sui depositi BCE, ultimo valore del mese | % |
| `CBPP1`, `CBPP2`, `D_LTRO` | stock dei programmi di prima generazione | mld € |
| `APP_aggregato` | acquisti netti mensili APP (cumulati nello script per ottenere lo stock) | mld € |
| `PEPP` | acquisti netti mensili PEPP per Paese | mld € |

**Fonti**: Investing.com, Bloomberg, FMI, Eurostat, FRED, ECB Data Portal.

Alcune serie provengono da fornitori commerciali (Bloomberg) i cui termini di utilizzo non consentono la redistribuzione pubblica dei dati grezzi: per questo i file non sono inclusi nel repository. È disponibile su richiesta per finalità di studio.
