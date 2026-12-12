# AKUINO / LTLT — Unité Modulaire de Pasteurisation Basse Température (20–25 L)

Système open-source de pasteurisation LTLT (*Low Temperature Long Time* : $63\text{ °C}$ pendant $30\text{ min}$ ou $68\text{ °C}$ pendant $15\text{ min}$, et montée jusqu'à $80\text{ °C}$ pour le yaourt/*Sow*) conçu pour la transformation laitière artisanale et semi-artisanale en Afrique de l'Ouest (contexte Sénégal : lait frais, *Sow*, yaourt) et adaptable aux jus ou soupes.

> **Statut du projet & Politique de tarification :** L'architecture matérielle, les plans OpenSCAD et le simulateur énergétique/financier sont ouverts et documentés ci-dessous. Les tarifs publics de commercialisation et les mensualités de micro-crédit sont volontairement réservés jusqu'à la réception du devis ferme de chaudronnerie locale (atelier partenaire) et la clôture du banc d'essai instrumenté sur prototype.

---

## 1. Mise en contexte : Utilisateurs et Écosystème de Fabrication

### 1.1 Profil des utilisateurs finaux

* **Cible :** Petites unités de transformation laitière, coopératives villageoises et groupements féminins traitant des lots de $20\text{ à }160\text{ litres/jour}$ ($1\text{ à }2\text{ postes}$ de pasteurisation en parallèle effectuant $1\text{ à }4\text{ cycles}$ de $20\text{ L}$ chacun).
* **Production dominante :** La majorité du volume transformé est destinée aux **laits fermentés acides** (*Sow*, yaourt étuvé ou brassé, $\text{pH final } \approx 4,4\text{–}4,6$), le reste étant vendu en lait frais pasteurisé.
* **Contraintes d'exploitation :**
  * Coût énergétique élevé (gaz butane) et accès intermittent ou absent à l'électricité (les réseaux 12 V / 220 V sont exclus des fonctions critiques).
  * Absence d'eau sous pression réseau fiable : l'installation fonctionne avec des réserves d'eau propres (non nécessairement potables pour les circuits secondaires) en **écoulement gravitaire pur**.
  * Maintenance autonome par l'opérateur sans outillage spécialisé.

### 1.2 Capacités et contraintes des fabricants locaux

La conception est calibrée pour les ateliers de chaudronnerie légère et de ferblanterie présents dans les centres urbains secondaires d'Afrique de l'Ouest :

* **Outillage disponible :** Cisaille guillotine ou grignoteuse, rouleuse manuelle à trois rouleaux, poste à souder à l'arc (MMA) et TIG inox de base, perceuse à colonne, pince à riveter.
* **Approvisionnement matière :**
  * **Acier noir, acier galvanisé et aluminium en feuille ($1\text{ à }2\text{ mm}$) :** Disponibles localement à coût maîtrisé.
  * **Acier inoxydable 304 :** Coûteux et importé ; son usage est strictement cantonné aux parois en contact avec l'eau chaude du bain-marie, aux demi-couvercles et à l'agitateur.
  * **Plomberie et élastomères :** Raccords laiton standard en pas gaz ($1"$ / DN25) et tuyaux souples en **silicone alimentaire haute température** ($\ge 95\text{ °C}$ en continu) pour assurer des liaisons flexibles sans cintrage complexe.

---

## 2. Besoins des utilisateurs, Compromis techniques et Solutions

Chaque choix d'architecture résulte d'un arbitrage explicite entre coût d'investissement, performance thermique, sécurité sanitaire et réparabilité.

| Besoin opérationnel | Contrainte / Compromis d'ingénierie | Solution retenue dans `AKUINO/LTLT` |
| :--- | :--- | :--- |
| **1. Pasteurisation et fermentation sans recontamination** | L'inox 304 est trop cher pour multiplier les bidons. L'aluminium artisanal est abordable et excellent conducteur ($\lambda = 237\text{ W/m}\cdot\text{K}$), mais **se corrode par piqûres au contact de l'acide lactique** ($\text{pH } 4,5$). À l'inverse, un seau en polypropylène (`PP`, code `5`) résiste à l'acide jusqu'à $85\text{ °C}$ mais conduit mal la chaleur ($\lambda = 0,22\text{ W/m}\cdot\text{K}$) et s'assouplit à chaud. | **Cuve universelle ($\varnothing\ 385 \times 420\text{ mm}$)** acceptant trois configurations sans transvasement après pasteurisation :<br>1. **Bidon Alu artisanal** ($20\text{–}25\text{ L}$, $\varnothing\ 300\text{ mm}$) nu pour le lait frais, ou doublé d'un **sachet PEHD/PP** couplé par film d'eau pour les laits fermentés.<br>2. **Bidon Inox 304 importé** ($20\text{–}25\text{ L}$).<br>3. **Seau PP alimentaire** ($\varnothing\ 330 \times 330\text{ mm}$) coiffé d'un **chapeau adaptateur alu** ($\varnothing\ 370 \rightarrow \varnothing\ 200\text{ mm}$) rigidifiant le rebord et permettant un brassage doux continu (manipulation du seau uniquement après redescente du bain-marie à $\le 43\text{ °C}$). |
| **2. Récupération d'énergie et chauffe solaire « Sud »** | Les capteurs solaires à tubes sous vide importés (« modèle Nord ») sont coûteux et fragiles. De plus, un piquage solaire haut dans le ballon désamorce dès que le niveau d'eau baisse lors des lavages. | **Réserve verticale isolée ($40\text{ L}$ pour 1 poste ; $100\text{–}120\text{ L}$ pour 2 postes)** placée en hauteur, couplée en thermosiphon direct à un **capteur plan artisanal vitré** (caisson tôle/bois, isolant $40\text{ mm}$, tôle noire mate, serpentin cuivre/PEHD $\varnothing\ 16\text{ mm}$, vitre simple $4\text{ mm}$) posé plus bas. À l'intérieur du ballon, une **cheminée de stratification** (entrée basse à $25\text{ \%}$ de hauteur) maintient le thermosiphon amorcé même à faible niveau, tandis qu'une **aspiration flottante** puise toujours la strate supérieure la plus chaude. |
| **3. Eau de lavage à température maîtrisée** | L'eau stockée en haut de la réserve atteint $70\text{–}80\text{ °C}$ (risque de brûlure et de déformation des pots plastiques au lavage). | **Double robinet mélangeur de lavage en façade** (une sortie commune, deux manettes) : la manette chaude puise via le flotteur de surface, la manette froide/tiède puise au point bas absolu du ballon. |
| **4. Écoulements rapides sans réseau sous pression** | Sous faible hauteur de chute ($30\text{ à }80\text{ cm}$), les petits diamètres ($\varnothing\ 12\text{–}15\text{ mm}$) génèrent trop de pertes de charge et piègent des bulles d'air. | **Tuyauterie gravitaire large en $1"$ (DN25, $\varnothing\ 25\text{ mm}$ int.)** en tuyaux souples silicone $95\text{ °C}$, avec injection de l'eau froide par le point bas via une **colonne verticale ouverte ($\varnothing\ 63\text{ mm}$)** formant vase communicant et casse-pression. |
| **5. Dosage précis de l'eau selon le volume de lait ($10\text{ à }20\text{ kg}$)** | Selon que le bidon est absent (pré-remplissage chaud) ou immergé, la hauteur d'eau dans la cuve change pour un même volume. | **Colonne latérale fixe ($\varnothing\ 63\text{ mm}$) graduée de `1` à `10`** + **fiche de correspondance papier plastifiée** indiquant pour chaque poids de lait le chiffre à viser *à vide* et *avec bidon*. |
| **6. Tenue aux gaz de combustion, brûleur et sondes** | Les gaz de la cheminée annulaire ($22\text{ mm}$) sortent à $150\text{–}200\text{ °C}$ en périphérie du couvercle ; un brûleur intégré est complexe à réparer. | **Demi-couvercles sandwichs incombustibles ($20\text{ mm}$)** en tôles fines d'inox ($1\text{ mm}$) rivetées autour d'une âme isolante rigide ($18\text{ mm}$) + **réchaud gaz fonte du commerce** glissé sous un trépied à pare-vent ouvert + **thermomètre numérique à double sonde filaire** passant par le sommet (bain-marie + tige creuse de l'agitateur). |

---

## 3. Architecture Hydraulique et Thermique du Système

```mermaid
flowchart LR
    subgraph FROID ["4. Source Eau Froide"]
        RF["Réservoir surélevé\nEau propre"]
    end

    subgraph PAST ["1. Pasteurisateur LTLT & 2. Agitateur"]
        COL["Colonne niveau\nØ 63 mm (1..10)"]
        CUVE["Cuve Bain-Marie\nØ 385 x 420 mm"]
        REC["Récipient 20-25 L\n(Bidon ou Seau PP)"]
        GAZ["Réchaud Gaz Amovible\n+ Cheminée isolée"]
        FLOT1["Flotteur d'aspiration\n(Tranche chaude)"]
        GAZ -.->|Chauffe| CUVE
        CUVE <-->|Thermique| REC
        FLOT1 --- CUVE
    end

    subgraph POMPE ["5. Transfert"]
        PM["Pompe à main 85°C\n(Démontable)"]
    end

    subgraph CHAUD ["3. Réserve Eau Chaude Verticale (Murale Haute)"]
        BAL["Ballon atmosphérique\nisolé (Cheminée stratif.\n+ Aspiration flottante)"]
        SOL["Capteur plan artisanal\nvitré (Posé plus bas)"]
        ROB["Double robinet mélangeur\n(Chaud surface / Froid fond)"]
        SOL <-->|Thermosiphon direct| BAL
        BAL --- ROB
    end

    RF ==>|"Gravitaire 1'' (Refroidissement)"| COL
    COL <==>|"Vase communicant 1''"| CUVE
    FLOT1 ==>|"Silicone 95°C"| PM
    PM ==>|"Refoulement haut"| BAL
    BAL ==>|"Gravitaire 1'' (Pré-remplissage)"| CUVE
    ROB ==>|"Eau mitigée 55-65°C"| LAV["Poste de lavage\n(Bidons, pots, bouteilles)"]
```

---

## 4. Structure du Dépôt et Modules OpenSCAD (`cad/`)

### 4.1 Conception mécanique paramétrique (`cad/`)

L'ensemble de la conception mécanique est découpé en **cinq scripts OpenSCAD autonomes**. Chaque script intègre en tête de fichier un sélecteur `mode_affichage` permettant de basculer instantanément entre :
* `"assemblage"` : Vue montée complète (avec option de coupe pour inspecter les organes internes).
* `"eclate"` : Vue éclatée 3D pour l'atelier de montage.
* `"2d_..."` : Développés à plat à la fibre neutre prêts pour l'export **DXF / SVG** (*F6 → Fichier → Exporter*).

1. **`cad/1_pasteurisateur_ltlt.scad` :** Cuve bain-marie inox $\varnothing\ 385 \times 420\text{ mm}$, cheminée annulaire de fumées ($22\text{ mm}$), isolation laine de roche $40\text{ mm}$ sous pare-vapeur alu cerclé, trépied à pare-vent ouvert pour réchaud gaz fonte amovible, demi-couvercles sandwichs et colonne de niveau graduée $\varnothing\ 63\text{ mm}$.
2. **`cad/2_agitateur_et_chapeau_seau.scad` :** Agitateur-piston manuel inox (disque perforé $\varnothing\ 160\text{ mm}$, tige creuse porte-sonde $\varnothing\ 12\text{ mm}$, cloche télescopique sanitaire $\varnothing\ 32\text{ mm}$) et chapeau adaptateur aluminium ($\varnothing\ 370 \rightarrow \varnothing\ 200\text{ mm}$) pour seau PP $20\text{ L}$.
3. **`cad/3_reserve_eau_chaude.scad` :** Ballon vertical atmosphérique isolé fixé sur consoles murales, cheminée interne de stratification (piquage bas à $25\text{ \%}$), aspiration flottante interne, double robinet mélangeur de lavage en façade et capteur solaire plan artisanal vitré en thermosiphon.
4. **`cad/4_source_eau_froide.scad` :** Réservoir d'eau propre surélevé sur châssis métallique ($H = 650\text{ mm}$) avec collecteur $1"$ à double vanne (alimentation basse de la colonne de refroidissement et puisage rinçage).
5. **`cad/5_pompe_transfert_amovible.scad` :** Pompe manuelle haute température ($85\text{ °C}$) démontable sans outil (corps inox $\varnothing\ 54\text{ mm}$, clapets à bille inox/PTFE, joint piston silicone $95\text{ °C}$) et flotteur d'aspiration de surface.

### 4.2 Simulation énergétique, tarification et incertitudes (`sim/`)

* **`sim/simulateur_ltlt_roi.py` :** Script Python autonome (bibliothèque standard uniquement) modélisant le bilan thermique et hydrique saison sèche / saison des pluies ($160\text{ L/jour}$), la structure de rétribution des acteurs de la filière coopérative et une **analyse Monte-Carlo ($10\,000\text{ scénarios}$ sur intervalles de confiance à $80\ \%$)** pour borner les risques de coût et le temps de retour sur investissement.
* **`docs/nomenclature_debits.md` :** Tableaux complets des cotes de débit tôle à la fibre neutre (repères DXF) et liste d'achats plomberie/quincaillerie.

---

## 5. Protocole d'Exploitation Rapide (Cycle Type 20 L)

1. **Pré-remplissage chaud :** Consulter la fiche plastifiée (*repère à vide*), ouvrir la vanne de la réserve solaire pour remplir la cuve en eau chaude, allumer le réchaud gaz.
2. **Immersion et chauffe :** Descendre le bidon (ou le seau PP coiffé de son chapeau alu) dans le bain-marie, poser les deux demi-couvercles sandwichs et l'agitateur-piston équipé de sa sonde. Monter le lait à **$63\text{ °C}$** ($30\text{ min}$), **$68\text{ °C}$** ($15\text{ min}$) ou **$80\text{ °C}$** (yaourt/*Sow*) en brassant doucement.
3. **Refroidissement et récupération d'énergie :** Couper le gaz. Actionner la pompe à main pour remonter l'eau chaude de surface vers la réserve murale tout en ouvrant progressivement l'arrivée d'eau froide par le bas de la colonne graduée jusqu'à ramener le lait à **$43\text{ °C}$** (ensemencement yaourt/*Sow*) ou **$< 30\text{ °C}$** (lait frais).
4. **Ensemencement sans transvasement :** Retirer l'agitateur (et le chapeau alu le cas échéant), ensemencer directement dans le récipient et fermer son couvercle d'origine pour l'étuvage.

---

## 6. Paternité, Licences Open-Source et Avis de Marque

* **Architecture matérielle :** Pasteurisateur bain-marie isolé LTLT ($20\text{ L}$) et périphériques modulaires
* **Conception initiale & paternité :** Christophe Dupriez — **AKUINO** ([https://www.akuino.net](https://www.akuino.net))
* **Licence matérielle (plans CAO, scripts OpenSCAD, nomenclature) :** [CERN-OHL-S v2](https://ohwr.org/cern_ohl_s_v2.txt) (*CERN Open Hardware Licence — Strongly Reciprocal*)
* **Licence documentaire (guides, manuels, simulateur et schémas) :** [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/deed.fr) (*Creative Commons Attribution — Partage à l'Identique 4.0 International*)

> **AVIS DE MARQUE :** « **AKUINO** » est une marque protégée. La présente licence autorise la fabrication, la modification et la vente de l'équipement sous réserve de publier toute modification sous la même licence (`CERN-OHL-S v2`), mais **N'ACCORDE PAS** le droit d'utiliser les noms, logos ou labels de conformité « AKUINO » sans accord écrit préalable.