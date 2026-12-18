# AKUINO / LTLT — Modulaire Pasteuriseereenheid op Lage Temperatuur (12 L)

"Open hardware"-apparatuur voor LTLT-pasteurisatie (*Low Temperature Long Time*: $65\text{ °C}$ gedurende $30\text{ min}$ en opwarming tot $80\text{ °C}$ voor yoghurt/*Sow*), ontworpen voor ambachtelijke en semi-ambachtelijke fruit- (sap) of zuivelverwerking in West-Afrika (context Senegal: verse melk, *Sow*, yoghurt) of elders, en aanpasbaar voor sappen of soepen.

> **Projectstatus & Prijsbeleid:** De hardware-architectuur, OpenSCAD-plannen en de energie-/financiële simulator zijn open en hieronder gedocumenteerd. Het handelsmerk AKUINO is onderhandelbaar onder licentie.

---

## 1. Context: Gebruikers en Productie-ecosysteem

### 1.1 Profiel van de eindgebruikers

- **Doelgroep:** Kleine zuivelverwerkingsbedrijven, dorpscoöperaties en vrouwengroepen die partijen van $10\text{ tot }100\text{ liter/dag}$ verwerken ($1\text{ tot }2\text{ pasteurisatiestations}$ parallel die elk $1\text{ tot }8\text{ cycli}$ van $12\text{ L}$ uitvoeren).
- **Belangrijkste productie:** Het grootste deel van het verwerkte volume is bestemd voor **zure gefermenteerde melkproducten** (*Sow*, stand- of roeryoghurt, $\text{uiteindelijke pH } \approx 4,4\text{–}4,6$); de rest wordt verkocht als verse gepasteuriseerde melk.
- **Operationele beperkingen:**
  - Afwezigheid of hoge kosten van elektriciteit: gebruik van verschillende soorten branders: butaangas of biogas.
  - Afwezigheid van stromend water onder druk of een betrouwbaar netwerk: de installatie werkt met schone waterreserves (niet noodzakelijk drinkbaar voor secundaire circuits).
  - Zelfstandig onderhoud door de operator zonder speciaal gereedschap.

### 1.2 Capaciteiten en beperkingen van lokale fabrikanten

Het ontwerp is afgestemd op kleine metaalbewerkings- en blikslagerswerkplaatsen in secundaire stedelijke centra in West-Afrika:

- **Beschikbaar gereedschap:** Guillotineschaar of knabbelschaar, handmatige driewalsenbuigmachine, basis lasapparaat voor elektrodelassen (MMA) en RVS TIG-lassen, kolomboormachine, blindklinktang.
- **Materiaalaanvoer:**
  - **Zwart staal, gegalvaniseerd staal en aluminiumplaat ($1\text{ tot }2\text{ mm}$):** Lokaal verkrijgbaar tegen beheersbare kosten.
  - **Roestvast staal (RVS) 304:** Duur en geïmporteerd; het gebruik ervan is strikt beperkt tot de wanden die in contact komen met het hete water van de au bain-marie.
  - **Leidingwerk en elastomeren:** Standaard messing koppelingen met gasdraad ($1"$ / DN25) en flexibele slangen van **voedselveilige hittebestendige siliconen** ($\ge 95\text{ °C}$ continu) om flexibele verbindingen zonder complex buigwerk mogelijk te maken.

---

## 2. Behoeften van gebruikers, Technische compromissen en Oplossingen

<img src="docs/LTLT_IA-Design2-mail.jpeg" title="" alt="" data-align="center" />

<u>12 flessen in de kuip van de pasteurisator plaatsen of eruit halen</u>

Elke architectuurkeuze vloeit voort uit een expliciete afweging tussen investeringskosten, thermische prestaties, voedselveiligheid en repareerbaarheid.

| Operationele behoefte                                                              | Technische beperking / Compromis                                                                                                                                                                                                                                                                                                                                                                                                          | Gekozen oplossing in `AKUINO/LTLT`                                                                                                                                                                                                                                                                                          |
|:---------------------------------------------------------------------------------- |:----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |:--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **1. Pasteurisatie en fermentatie zonder herbesmetting**                           | RVS 304 is te duur om meerdere bussen aan te schaffen. Ambachtelijk aluminium is betaalbaar en een uitstekende geleider ($\lambda = 237\text{ W/m}\cdot\text{K}$), maar **corrodeert door putcorrosie bij contact met melkzuur** ($\text{pH } 4,5$). Een polypropyleen emmer (`PP`, code `5`) is daarentegen zuurbestendig tot $85\text{ °C}$, maar geleidt warmte slecht ($\lambda = 0,22\text{ W/m}\cdot\text{K}$) en wordt zacht bij hitte. | **Universele kuip ($\varnothing\ 385 \times 320\text{ mm}$)** geschikt voor vaten, emmers of een flessenmand.<br/>Op de flessen kan een verzwaring worden geplaatst die hun afstand fixeert en ze stabiliseert.<br/>In de mand kunnen ook houders worden geplaatst om te pasteuriseren zakjes uit elkaar te houden. |
| **2. Energieterugwinning**                                                         | Er is gekozen om energie per vat te bewaren (en niet via heetwatercirculatie): deze vaten kunnen het beste afgedekt en geïsoleerd worden. Een waterreserve die wordt verwarmd met zonne-energie (of iets anders) kan nuttig zijn, maar is niet verplicht.                                                                                                                                                                                   | **Voorverwarmings- / voorkoelingsemmer** maakt het mogelijk de vaten voor te verwarmen VOORDAT ze de kuip ingaan en voor te koelen DAARNA.<br/>Andere emmers met koud water dienen om de vaten terug te brengen tot nabij kamertemperatuur voordat ze de koelkast ingaan.                                                 |
| **3. Nauwkeurige waterdosering volgens het melkvolume ($10\text{ tot }20\text{ kg}$)** | Afhankelijk van of de vaten afwezig zijn (warm voorvullen) of ondergedompeld, verandert het waterniveau in de kuip voor hetzelfde volume.                                                                                                                                                                                                                                                                                                 | **Vaste maatlat in de kuip met schaalverdeling van `1` tot `10`** + **gelamineerde papieren referentietabel** die voor elke hoeveelheid melk het te bereiken cijfer aangeeft *leeg* en *met vaten*.                                                                                                                          |
| **4. Bestandheid tegen verbrandingsgassen, brander en sondes**                     | De gassen uit de ringvormige schoorsteen ($22\text{ mm}$) komen bij de rand van het deksel naar buiten met $150\text{–}200\text{ °C}$; een geïntegreerde brander is complex om te repareren.                                                                                                                                                                                                                                               | **Onbrandbaar sandwichdeksel ($20\text{ mm}$)** van dunne RVS-platen ($1\text{ mm}$) geklonken rond een stijve isolerende kern ($18\text{ mm}$) + **in de handel verkrijgbare gietijzeren gasbrander** onder een driepoot met open windscherm + **digitale thermometer met dubbele draadsonde** door de bovenkant van de kuip. |

### Geïsoleerde bufferemmer (voorverwarmen/voorkoelen)
Om warmteverlies tussen opeenvolgende batches te beperken zonder extra leidingwerk, wordt aanbevolen de bufferemmer te isoleren:
* **Aanbevolen afmetingen:** Cilindrische emmer van voedselveilig polypropyleen (PP, code 5), **20 L** (diameter bodem ~300–330 mm, hoogte ~330–350 mm), waardoor de mand of flessen er comfortabel in kunnen worden ondergedompeld.

* **Economische isolatie:** Buitenschaal van gesloten-celschuim (vergelijkbaar met kampeermatten/vloermatten, **10 tot 15 mm** dik) of steenwol onder een aluminium dampremmende laag/deksel, bevestigd met twee verwijderbare banden.

* **Deksel:** Origineel emmerdeksel bekleed met een isolerende schijf (schuim of 15 mm kurk) om verdamping te voorkomen wanneer de emmer tussen de cycli niet in gebruik is.

---

## 3. Hydraulische en Thermische Architectuur van het Systeem

```mermaid
flowchart LR
    subgraph PREP ["1. Voorbereiding & Voorverwarming"]
        PROD["Melk / Sap\n(11 tot 12 L)"]
        EMB["12 flessen TO48\nof 44 zakjes 250 mL\nin de mand Ø 364 mm"]
        PROD --> EMB
    end

    subgraph PAST ["2. LTLT-pasteurisator (Au bain-marie)"]
        CUVE["Geïsoleerde au bain-marie kuip\nØ 385 x 327 mm\n(315 mm nuttig)"]
        GAZ["Afneembare gas- / biogasbrander\n+ windscherm"]
        SONDE["Digitale dubbele sonde\n(Bain-marie + controlefles)"]
        LEST["Verzwaringsplaat\n(bevestiging & stabiliteit)"]
        GAZ -.->|Verwarmt 65–80 °C| CUVE
        SONDE --- CUVE
        LEST --- CUVE
    end

    subgraph RECUP ["3. Energieterugwinning"]
        SEAU_PREC["Voorverwarmings- /\nvoorkoelingsemmer\n(Afgedekt & geïsoleerd)"]
    end

    subgraph FROID ["4. Koeling & Opslag"]
        SEAU_FR["Emmers met water op kamertemperatuur\n(Brengt naar 43 °C of < 30 °C)"]
        ENS["Directe enting\n(yoghurt / Sow)"]
        FRIGO["Koelkast\n(6 °C)"]
    end

    EMB ==>|"1. Voorverwarming"| SEAU_PREC
    SEAU_PREC ==>|"2. Onderdompeling & roeren"| CUVE
    CUVE ==>|"3. Voorkoeling"| SEAU_PREC
    SEAU_PREC ==>|"4. Eindkoeling"| SEAU_FR
    SEAU_FR -->|"Bij gefermenteerde melk"| ENS
    SEAU_FR -->|"Bij verse melk / sap"| FRIGO
    ENS -->|"Na incubatie"| FRIGO

```
---

## 4. Structuur van de Repository en OpenSCAD-modules (`.scad`-bestanden)

### 4.1 Parametrisch mechanisch ontwerp

Het volledige mechanische ontwerp is opgesplitst in **verschillende op zichzelf staande OpenSCAD-scripts**. Elk script bevat bovenaan het bestand een keuzeschakelaar `mode_affichage` waarmee direct kan worden geschakeld tussen:

- `"assemblage"`: Volledig gemonteerde weergave (met optie voor doorsnede om interne onderdelen te inspecteren).
- `"eclate"`: 3D-explosietekening voor de montagewerkplaats.
- `"2d_..."`: Vlakke uitslagen op de neutrale lijn, klaar voor **DXF / SVG**-export (*F6 → Bestand → Exporteren*).
1. **`2_....scad`:** RVS au bain-marie kuip $\varnothing\ 385 \times 320\text{ mm}$, ringvormige rookgasschoorsteen ($22\text{ mm}$), steenwolisolatie $40\text{ mm}$ onder omwonden aluminium dampscherm, driepoot met open windscherm voor afneembare gietijzeren gasbrander, sandwichdeksel en maatlat.

2. **`1_....scad`:** RVS draadmand $\varnothing\ 374 \times 230\text{ mm}$ met handgrepen voor het eenvoudig plaatsen / verwijderen van de volledige inhoud.

3. **`6_....scad`:** Mal om 12 flessen op hun plaats te houden in de mand. Andere mallen kunnen nuttig zijn voor andere verpakkingen.

4. **`7_....scad`:** Netwerk van houders voor maximaal 44 zakjes van 250 mL (twee lagen van 22 zakjes), oftewel 11 liter.

### 4.2 Energie-, prijs- en onzekerheidssimulatie (`ROI/`)

- **`ROI/simulateur_ltlt_roi.py`:** Op zichzelf staand Python-script (alleen standaardbibliotheek) dat de thermische en waterbalans modelleert voor droog seizoen / regenseizoen ($100\text{ L/dag}$), de beloningsstructuur van de actoren in de coöperatieve keten en een **Monte-Carlo-analyse ($10\,000\text{ scenario's}$ op betrouwbaarheidsintervallen van $80\ \%$)** om de kostenrisico's en de terugverdientijd af te bakenen.
- **`docs/nomenclature_debits.md`:** Volledige tabellen met zaag-/snijmaten van platen op de neutrale lijn (DXF-referenties) en inkooplijst voor leidingwerk/ijzerwaren.

---

## 5. Snel Bedieningsprotocol (Standaardcyclus 12 L)

1. **Vullen van de au bain-marie:** Raadpleeg de gelamineerde tabel (*markering leeg*), voeg schoon water toe (bij voorkeur warm) om de kuip te vullen met warm water uit de werkplaats volgens het vereiste volume, stel het alarm van de sonde in op de gewenste instelwaarde + 3 °C en steek de gasbrander aan.
   De voorverwarmingsemmer wordt ook gevuld met hetzelfde volume warm water uit de boiler van de werkplaats (thermische zonnepanelen aanbevolen).
   De vaten moeten door de voorverwarmings- (voorkoelings-)emmer gaan om energie terug te winnen, maar ook om te voorkomen dat ze barsten.
2. **Onderdompeling en verwarming:** Laat de mand (flessen met doppen losjes erop gelegd maar niet vastgedraaid) of de RVS-vaten zakken in de au bain-marie en plaats het deksel op de kuip. Verwarm de melk tot **$65\text{ °C}$** ($30\text{ min}$) of **$75\text{ °C}$** (sap) of **$80\text{ °C}$** (yoghurt/*Sow*) terwijl u de mand af en toe draait om voorzichtig te roeren. Zet de brander lager zodra de temperatuur is bereikt.
3. **Koeling en energieterugwinning:** Zet het gas uit. Verplaats de mand of de vaten naar de voorverwarmings-/voorkoelingsemmer. Verplaats ze vervolgens naar een emmer op kamertemperatuur totdat de melk is afgekoeld tot **$43\text{ °C}$** (enting yoghurt/*Sow*) of **$< 30\text{ °C}$** (verse melk om in de koelkast te zetten).
4. **Enten zonder overgieten:** Voordat u de dop van de flessen vastdraait of door de vaten gedeeltelijk te openen, direct in het vat enten en het originele deksel sluiten voor de incubatie.
5. **In de koelkast zetten voor bewaring**: deze is veel beter bij 6 °C dan bij 7 °C of hoger.

---

## 6. Auteurschap, Open-Source Licenties en Handelsmerkvermelding

- **Hardware-architectuur:** Geïsoleerde au bain-marie LTLT-pasteurisator ($12\text{ L}$)
- **Oorspronkelijk ontwerp & auteurschap:** Christophe Dupriez — **AKUINO** ([https://www.akuino.net](https://www.akuino.net))
- **Hardwarelicentie (CAD-plannen, OpenSCAD-scripts, stuklijst):** [CERN-OHL-S v2](https://ohwr.org/cern_ohl_s_v2.txt) (*CERN Open Hardware Licence — Strongly Reciprocal*)
- **Documentatielicentie (handleidingen, gidsen, simulator en schema's):** [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/deed.nl) (*Creative Commons Naamsvermelding-GelijkDelen 4.0 Internationaal*)

> **HANDELSMERKVERMELDING:** « **AKUINO** » is een beschermd handelsmerk. Deze licentie staat de vervaardiging, wijziging en verkoop van de apparatuur toe onder voorwaarde dat elke wijziging onder dezelfde licentie (`CERN-OHL-S v2`) wordt gepubliceerd, maar verleent **GEEN** recht om de namen, logo's of conformiteitslabels « AKUINO » te gebruiken zonder voorafgaande schriftelijke toestemming.
