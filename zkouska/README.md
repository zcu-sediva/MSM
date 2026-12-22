# Zkouška z předmětu KMA/MSM 2026/2027 — co vás čeká

Zkouška má **teoretickou část** (písemný test) a **praktickou část** (práce na počítači s ústní obhajobou). Obě části se konají v jeden den po sobě, mezi nimi je přibližně hodinová přestávka na opravu testu.

| Část | Čas | Body | Minimum | Povolené pomůcky |
|---|---|---|---|---|
| Teoretická | 60 minut | max 30 | 15 | jedna strana A5 vlastnoručních poznámek |
| Praktická (vč. ústní obhajoby) | 90 minut | max 30 | 15 | libovolné materiály, Python nebo MATLAB |

Nesplnění minima v kterékoli části znamená celkový výsledek *nevyhověl/a*. K bodům ze zkoušky se přičítají body ze semestrálních úloh (max 30) a za aktivitu (max 10), viz [sylabus](https://portal.zcu.cz/portal/studium/courseware/kma/msm).

---

## 1. Teoretická část (60 minut, 30 bodů)

**Struktura testu**

- **Otázky 1–6 (každá 4 body):** uzavřené otázky s nabídkou možností a)–d). Označte správné odpovědi a svou volbu **stručně zdůvodněte** (stačí 1–2 věty, krátký výpočet nebo protipříklad).
- **Otázka 7 (6 bodů):** otevřená otázka. Odpovídáte vlastními slovy, popíšete princip metody, její předpoklady a použití.

**Z čeho se otázky vybírají**

Uzavřené otázky vycházejí z **kontrolních otázek k přednáškám P01–P12**, které máte na k dispozici. Opakujte zejména:

- vícerozměrné náhodné veličiny: marginální a podmíněné rozdělení, nezávislost, střední hodnota, varianční matice,
- vícerozměrné normální rozdělení a jeho lineární transformace,
- generování náhodných veličin (inverzní transformace, zamítací metoda, Choleského rozklad),
- popis vícerozměrných dat, standardizace, vizualizace, odlehlá pozorování (Mahalanobisova vzdálenost, robustní metody),
- testy o střední hodnotě, p-hodnota, ANOVA, kontingenční tabulky,
- korelace (párová, parciální, mnohonásobná, pořadové koeficienty),
- lineární regrese, multikolinearita, výběr proměnných, regularizace (ridge, lasso),
- diskriminační analýza a klasifikace.

Otevřená otázka je z témat druhé poloviny semestru: **regresní modely a jejich předpoklady, multikolinearita a její řešení, penalizovaná regrese, diskriminační analýza**.

**Jak se připravit:** projděte si kontrolní otázky ke všem přednáškám a u každé možnosti si umějte zdůvodnit, *proč* platí nebo neplatí. Vyzkoušejte si ukázkovou teoretickou písemku.

---

## 2. Praktická část (90 minut, 30 bodů)

**Struktura**

- **Příklad 1 (15 bodů) – vícerozměrné rozdělení a simulace** (navazuje na úlohu 1). Pro zadanou sdruženou hustotu:
  - načrtnete definiční obor,
  - odvodíte marginální hustoty a distribuční funkce, střední hodnoty, rozptyly a kovarianci,
  - vygenerujete náhodný výběr (zvolenou metodu popíšete a zdůvodníte),
  - porovnáte histogramy a empirické distribuční funkce s teoretickými, spočítáte odhady a intervaly spolehlivosti, ukážete vliv rozsahu výběru,
  - spočítáte teoreticky i simulací pravděpodobnost zadaného jevu.
- **Příklad 2 (15 bodů) – analýza reálných dat.** Dostanete datový soubor a otázku, na kterou máte odpovědět. Příklad bude z jednoho z těchto témat:
  1. **porovnání skupin** – jednorozměrné i vícerozměrné testy o poloze, ANOVA, neparametrické testy, mnohonásobné porovnávání, MANOVA, Hotellingův test (úloha 2),
  2. **závislosti a regrese** – korelace a parciální korelace, lineární regresní model a jeho diagnostika, multikolinearita, výběr proměnných (stepwise, lasso) (úloha 3),
  3. **kontingenční tabulky** – testy nezávislosti, poměr šancí, vrstvené tabulky, Mantelův–Haenszelův postup, log-lineární modely (přednáška a cvičení P08),
  4. **diskriminační analýza** – LDA a QDA, ověření předpokladů, matice záměn, chybovost v křížové validaci (přednáška a cvičení P12).

**Průběh a odevzdání**

- Pracujete v **Pythonu nebo MATLABu**, můžete používat libovolné materiály (vlastní kód z úloh, notebooky z cvičení, dokumentaci).
- Kód okomentujte, grafy opatřete popisky os a legendou.
- Na konci uložíte kód (`.py`, `.ipynb` nebo `.m`) a obrázky na courseware do adresáře `Prijmeni_jmeno_zk`.
- Součástí praktické části je **ústní obhajoba**: vysvětlíte, proč jste zvolili danou metodu, jaké má předpoklady a jak interpretujete výsledky. Zhruba polovina bodů je právě za volbu metody a interpretaci, ne jen za výpočet.

**Jak se připravit:** mějte připravený a funkční kód ze všech tří semestrálních úloh a z notebooků ke cvičením (zejména P08 a P12). Zkuste si ukázkovou praktickou písemku (PDF) v časovém limitu 90 minut.

---
*Blanka Šedivá, KMA/MSM 2026/2027*
