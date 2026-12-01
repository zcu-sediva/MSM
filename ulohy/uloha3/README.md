# Zadání úlohy 3 — KMA/MSM 2026/2027

**Téma:** Vztahy a vazby ve vícerozměrných datech — korelace, parciální korelace, regresní modely, multikolinearita, výběr proměnných

**Zadáno:** 1. 12. 2026 (přednáška 10) &nbsp;|&nbsp; **Odevzdání:** 22. 12. 2026

## Zadání

Cílem práce je demonstrovat znalost metod pro popis a modelování vztahů mezi proměnnými ve vícerozměrných datech — od měr závislosti přes parciální korelace až po vícerozměrný regresní model a výběr proměnných. Výsledky interpretujte v kontextu dat.

1. **Volba dat**
   - Zvolte vícerozměrnou datovou sadu s alespoň pěti spojitými proměnnými, z nichž jednu lze přirozeně považovat za vysvětlovanou (závisle proměnnou).
   - Věnujte pozornost dostatečnému počtu pozorování (orientačně alespoň 100) a zdůvodněte volbu vysvětlované proměnné.
   - *Příklad: [Wine Quality](https://archive.ics.uci.edu/dataset/186/wine+quality) — 11 fyzikálně-chemických vlastností vína a jeho hodnocení, [Auto MPG](https://archive.ics.uci.edu/dataset/9/auto+mpg) — spotřeba automobilů a jejich technické parametry, nebo California Housing (`sklearn.datasets.fetch_california_housing`). Další datové sady lze najít např. na [UCI Machine Learning Repository](https://archive.ics.uci.edu/) nebo [OpenML](https://www.openml.org/).*

2. **Párové míry závislosti**
   - Pro všechny dvojice proměnných spočtěte Pearsonův, Spearmanův a Kendallův korelační koeficient.
   - Otestujte jejich významnost a pro vybrané dvojice zkonstruujte intervaly spolehlivosti (např. pomocí Fisherovy z-transformace).
   - Diskutujte rozdíly mezi koeficienty — lineární vs. monotónní závislost, vliv odlehlých pozorování.
   - Výsledky vizualizujte, např. maticí bodových grafů a heatmapou korelační matice.
   - *Příklad: u dat Wine Quality porovnáváme Pearsonův a Spearmanův koeficient mezi obsahem alkoholu a hustotou vína a zjišťujeme, které vlastnosti nejsilněji souvisejí s hodnocením.*

3. **Parciální korelace**
   - Spočtěte matici parciálních korelačních koeficientů a porovnejte ji s maticí párových korelací z bodu 2.
   - Najděte a interpretujte alespoň jeden případ zdánlivé (nebo naopak skryté) závislosti, kdy se korelace po odstranění vlivu ostatních proměnných výrazně změní.
   - Výsledky vizualizujte, např. heatmapou parciálních korelací vedle heatmapy párových korelací nebo grafem (sítí) významných parciálních vazeb.

4. **Kopule** *(volitelné, rozšiřující)*
   - Pro vybranou dvojici proměnných převeďte data na pseudo-pozorování (pořadí), zvolte a odhadněte vhodnou kopuli a diskutujte koncovou závislost (tail dependence).
   - Výsledky vizualizujte bodovým grafem pseudo-pozorování a porovnáním s daty nasimulovanými z odhadnuté kopule.

5. **Vícerozměrný regresní model**
   - Sestavte lineární regresní model pro zvolenou vysvětlovanou proměnnou.
   - Uveďte odhady parametrů, jejich intervaly spolehlivosti a testy významnosti, koeficient determinace (i adjustovaný) a interpretaci koeficientů.
   - Ověřte předpoklady modelu — normalitu a homoskedasticitu reziduí, linearitu, vlivná pozorování.
   - Výsledky vizualizujte, např. grafem reziduí proti vyrovnaným hodnotám, Q-Q grafem reziduí a grafem vlivných pozorování (Cookova vzdálenost, leverage).

6. **Multikolinearita**
   - Posuďte multikolinearitu pomocí VIF, čísla podmíněnosti a korelační matice regresorů; propojte závěry s výsledky z bodů 2 a 3.
   - Diskutujte dopad multikolinearity na odhady a jejich rozptyly.

7. **Výběr proměnných a srovnání modelů**
   - Proveďte výběr proměnných krokovou regresí (stepwise, např. podle AIC/BIC) a penalizovanou regresí (lasso, příp. ridge) s volbou parametru křížovou validací.
   - Porovnejte výsledné modely s plným modelem podle počtu proměnných, R²adj, AIC/BIC a predikční chyby (RMSE) na testovacích datech nebo v křížové validaci.
   - Výsledky vizualizujte, např. grafem regularizační cesty koeficientů lasso, závislostí chyby křížové validace na parametru penalizace a grafem predikovaných proti skutečným hodnotám.

## Software a odevzdání

- Úlohu lze zpracovat v **Pythonu** nebo **MATLABu**; jiný software je možný jen po předchozí domluvě s vyučujícími.
- Rozsah a forma odevzdávané práce (poster + kód) se řídí [obecnými požadavky na semestrální práce](../README.md).
- Do STAGu odevzdává každý student/ka **poster i kód** v adresáři `Prijmeni_jmeno_03`; u dvojic oba stejnou verzi.

---
*Blanka Šedivá, KMA/MSM 2026/2027*
