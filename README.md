# AKUINO / LTLT — Unité Modulaire de Pasteurisation Basse Température (20–25 L)

Système open-source de pasteurisation LTLT (*Low Temperature Long Time* : 65°C pendant 30 min) conçu pour la transformation laitière artisanale et semi-artisanale en Afrique de l'Ouest (contexte Sénégal : lait frais, *Sow*, yaourt).

## 1\. Mise en contexte : Utilisateurs et Écosystème de Fabrication

### 1.1 Profil des utilisateurs finaux

* **Cible :** Petites unités de transformation laitière, coopératives villageoises et groupements féminins traitant des lots de 10 à 25 litres **par cycle** d’environ une heure.  
* **Production dominante :** Une grande partie du volume transformé est destinée aux **laits fermentés acides** (*Sow*, yaourt étuvé ou brassé, pH final \+/- 4,5), le reste étant vendu en lait frais pasteurisé.  
* **Contraintes d'exploitation :**  
  * Coût énergétique élevé (gaz butane) et accès intermittent ou absent à l'électricité (les réseaux 12V/220V doivent être exclus des fonctions critiques).  
  * Absence d'eau sous pression réseau fiable : l'installation doit fonctionner avec des réserves d'eau propres (non nécessairement potables pour les circuits secondaires) en **écoulement gravitaire**.  
  * Environnement difficile à contrôler parfaitement (poussière, mouches, chaleur…)  
  * Maintenance autonome par l'opérateur sans outillage spécialisé.

### 1.2 Capacités et contraintes des fabricants locaux

La conception est calibrée pour les ateliers de chaudronnerie légère et de ferblanterie présents dans les centres urbains secondaires au Sénégal :

* **Outillage disponible :** Cisaille guillotine ou grignoteuse, rouleuse manuelle à trois rouleaux, poste à souder à l'arc (MMA) et TIG inox de base, perceuse à colonne, pince à riveter.  
* **Approvisionnement matière :**  
  * **Acier noir, acier galvanisé et aluminium en feuille (1 à 2 mm) :** Disponibles localement à coût maîtrisé.  
  * **Acier inoxydable 304 :** Coûteux et importé ; son usage est strictement cantonné aux parois en contact avec l'eau chaude du bain-marie, aux couvercles et à l'agitateur.  
  * **Plomberie et élastomères :** Raccords laiton standard en pas gaz ($1"$ / DN25) et tuyaux souples en **silicone alimentaire haute température** ( \< 95 °C en continu) pour assurer des liaisons flexibles sans cintrage complexe.

---

## 2\. Besoins des utilisateurs, Compromis techniques et Solutions

Chaque choix d'architecture résulte d'un arbitrage explicite entre coût d'investissement, performance thermique, sécurité sanitaire et réparabilité.

| Besoin opérationnel | Contrainte / Compromis d'ingénierie | Solution retenue dans `AKUINO/LTLT` |
| :---- | :---- | :---- |
| **1\. Pasteurisation et fermentation sans recontamination** | L'inox 304 est trop cher pour multiplier les bidons. L'aluminium artisanal est abordable et excellent conducteur ($\lambda = 237\text{ W/m}\cdot\text{K}$), mais **se corrode par piqûres au contact de l'acide lactique** ($\text{pH } 4,5$). Aucun revêtement artisanal (huile cuite, cire) ne tient à $75\text{ °C}$ sous agitation. À l'inverse, un seau en polypropylène (PP) résiste à l'acide mais conduit mal la chaleur ($\lambda = 0,22\text{ W/m}\cdot\text{K}$) et s'assouplit à chaud. | **Cuve universelle ($\varnothing\ 385 \times 420\text{ mm}$)** acceptant trois configurations sans transvasement après pasteurisation :<br>1\. **Bidon Alu artisanal** ($20\text{–}25\text{ L}$, $\varnothing\ 300\text{ mm}$) nu pour le lait frais, ou doublé d'un **sachet PEHD/PP** couplé par film d'eau pour les laits fermentés.<br>2\. **Bidon Inox 304 importé** ($20\text{–}25\text{ L}$).<br>3\. **Seau PP alimentaire** ($\varnothing\ 330 \times 330\text{ mm}$) coiffé d'un **chapeau adaptateur alu** ($\varnothing\ 370 \rightarrow \varnothing\ 200\text{ mm}$) rigidifiant le rebord et permettant un brassage doux continu. |
| **2\. Récupération d'énergie thermique et solaire** | Chauffer $15\text{ L}$ d'eau froide à chaque cycle gaspille du gaz butane et rejette de l'eau chaude précieuse lors du refroidissement à $43\text{ °C}$. | **Stratification et recyclage en boucle :** Lors du refroidissement, l'eau chaude de surface du bain-marie est aspirée par un **flotteur** et remontée par pompe manuelle vers un **ballon atmosphérique isolé de $40\text{ L}$** fixé en hauteur au mur, lui-même préchauffé en thermosiphon par un capteur solaire à tubes sous vide. |
| **3\. Écoulements rapides sans réseau sous pression** | Sous faible hauteur de chute ($30\text{ à }80\text{ cm}$), les petits diamètres ($\varnothing\ 12\text{–}15\text{ mm}$) génèrent trop de pertes de charge et piègent des bulles d'air. | **Tuyauterie gravitaire large en $1"$ (DN25, $\varnothing\ 25\text{ mm}$ int.)** en tuyaux souples silicone $95\text{ °C}$, avec injection de l'eau froide par le point bas via une **colonne verticale ouverte ($\varnothing\ 63\text{ mm}$)** formant vase communicant et casse-pression. |
| **4\. Dosage précis de l'eau selon le volume de lait ($10\text{ à }20\text{ kg}$)** | Selon que le bidon est absent (pré-remplissage chaud) ou immergé, la hauteur d'eau dans la cuve change pour un même volume, rendant un repère unique faux. | **Colonne latérale fixe ($\varnothing\ 63\text{ mm}$) graduée de `1` à `10`** de façon permanente \+ **fiche de correspondance papier plastifiée** indiquant pour chaque poids de lait le chiffre à viser *à vide* et *avec bidon*. |
| **5\. Tenue aux gaz de combustion et coûts d'isolation** | Les gaz de la cheminée annulaire ($22\text{ mm}$) sortent à $150\text{–}200\text{ °C}$ en périphérie du couvercle : les mousses polymères et joints silicone en périphérie fondent ou coûtent trop cher. | **Demi-couvercles sandwichs incombustibles ($20\text{ mm}$)** : deux tôles fines d'inox ($1\text{ mm}$) assemblées par rivets pop autour d'une âme isolante rigide de récupération ($18\text{ mm}$ : chute de laine de roche haute densité, liège ou bois CTBX). |
| **6\. Maintenance du brûleur et mesure de température** | Un brûleur intégré est difficile à réparer ; un doigt de gant traversant la cheminée expose la sonde aux flammes et complique l'étanchéité. | **Réchaud gaz fonte du commerce complet** glissé sous un trépied à pare-vent ouvert (remplaçable en 2 secondes) \+ **thermomètre numérique à double sonde filaire** passant par le sommet (une sonde bain-marie, une sonde glissée dans la tige creuse de l'agitateur). |

---

## 3\. Architecture Hydraulique et Thermique du Système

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
        FLOT["Flotteur d'aspiration\n(Tranche chaude)"]
        GAZ -.->|Chauffe| CUVE
        CUVE <-->|Thermique| REC
        FLOT --- CUVE
    end

    subgraph POMPE ["5. Transfert"]
        PM["Pompe à main 85°C\n(Démontable)"]
    end

    subgraph CHAUD ["3. Réserve Eau Chaude (40 L Murale)"]
        BAL["Ballon atmosphérique\nisolé (Haute hauteur)"]
        SOL["Capteur solaire\ntubes sous vide"]
        SOL <-->|Thermosiphon| BAL
    end

    RF ==>|"Gravitaire 1'' (Refroidissement)"| COL
    COL <==>|"Vase communicant 1''"| CUVE
    FLOT ==>|"Silicone 95°C"| PM
    PM ==>|"Refoulement haut"| BAL
    BAL ==>|"Gravitaire 1'' (Pré-remplissage)"| CUVE
    BAL ==>|"Gravitaire 1''"| LAV["Poste de lavage\n(Eau chaude)"]
```

&nbsp;

---

## 4\. Présentation des 5 Modules OpenSCAD (`cad/`)

L'ensemble de la conception mécanique est découpé en **cinq scripts OpenSCAD autonomes**. Chaque script intègre en tête de fichier un sélecteur `mode_affichage` permettant de basculer instantanément entre :

* `"assemblage"` : Vue montée complète (avec option de coupe pour inspecter les organes internes).  
* `"eclate"` : Vue éclatée 3D pour l'atelier de montage.  
* `"2d_..."` : Développés à plat à la fibre neutre prêts pour l'export **DXF / SVG** (*F6 → Fichier → Exporter*).

### Module 1 — `1_pasteurisateur_ltlt.scad` (Cœur thermique)

* **Cuve bain-marie :** Virole inox $\varnothing\ 385 \times 420\text{ mm}$ int. posée sur 4 plots de fond ($H = 28\text{ mm}$).
* **Cheminée et isolation :** Virole extérieure $\varnothing\ 433 \times 440\text{ mm}$ ménageant une lame de fumées de $22\text{ mm}$, reliée par 8 pattes-entretoises démontables, enveloppée de $40\text{ mm}$ de laine de roche à pare-vapeur aluminium cerclé par 3 feuillards.
* **Trépied et pare-vent :** Hauteur $185\text{ mm}$ avec ouverture frontale ($270 \times 115\text{ mm}$) accueillant un réchaud gaz fonte standard amovible.
* **Traversée basse unique $1"$ :** Manchon laiton/inox traversant la cuve et la cheminée (avec rondelle pare-flamme réfractaire) relié à un té de vidange totale et à la colonne verticale fixe $\varnothing\ 63\text{ mm}$.

### Module 2 — `2_agitateur_et_chapeau_seau.scad` (Brassage sanitaire & Adaptation seau)

* **Agitateur-piston manuel inox :** Disque perforé $\varnothing\ 160\text{ mm}$ (20 trous $\varnothing\ 9\text{ mm}$), tige centrale creuse $\varnothing\ 12\text{ mm}$ servant de doigt de gant pour la sonde lait, et **cloche télescopique sanitaire** ($\varnothing\ 32\text{ mm}$) coulissant autour d'une collerette montante ($H = 240\text{ mm}$) pour empêcher toute retombée de poussière ou condensation dans le lait.
* **Chapeau adaptateur aluminium pour seau PP :** Jupe $\varnothing\ 370 \times 25\text{ mm}$ coiffant le seau PP ($\varnothing\ 330\text{ mm}$), surmontée d'un col cylindrique $\varnothing\ 200 \times 80\text{ mm}$ qui rend le seau strictement compatible avec les demi-couvercles et l'agitateur des bidons laitiers.

### Module 3 — `3_reserve_eau_chaude.scad` (Stockage solaire mural)

* **Ballon atmosphérique $40\text{ L}$ :** Cuve récupérée isolée ($40\text{ mm}$), équipée d'un évent haut libre, fixée en hauteur au mur sur deux consoles triangulées.  
* **Boucle solaire thermosiphon :** Piquages latéraux bas et haut raccordés à un capteur solaire thermique à tubes sous vide placé en contrebas.  
* **Distribution gravitaire $1"$ :** Départ vers le sommet du pasteurisateur pour le pré-remplissage rapide et piquage au point bas pour le lavage à l'eau chaude.

### Module 4 — `4_source_eau_froide.scad` (Refroidissement et rinçage)

* **Réservoir surélevé :** Fût alimentaire propre ($60\text{–}100\text{ L}$) posé sur châssis métallique à $650\text{ mm}$ du sol.
* **Collecteur $1"$ à double vanne :** Une voie vers le bas de la colonne $\varnothing\ 63\text{ mm}$ du pasteurisateur (refroidissement par déplacement ascendant de l'eau chaude) et une voie de puisage pour le rinçage.

### Module 5 — `5_pompe_transfert_amovible.scad` (Remontée d'eau chaude à $85\text{ °C}$)

* **Architecture démontable sans outil :** Conception de secours en tube inox $\varnothing\ 54\text{ mm}$ avec bouchons démontables, bille clapet inox/PTFE ($\varnothing\ 22\text{ mm}$) et joint piston en silicone haute température ($95\text{ °C}$), couplée à un flotteur d'aspiration de surface avec crépine inox (remplaçable par toute pompe manuelle métallique du commerce tenant $85\text{ °C}$).

---

## 5\. Protocole d'Exploitation Rapide (Cycle Type 20 L)

1. **Pré-remplissage chaud :** Consulter la fiche plastifiée (*repère à vide*), ouvrir la vanne du ballon mural $40\text{ L}$ pour remplir la cuve en eau solaire chaude, allumer le réchaud gaz.
2. **Immersion et chauffe :** Descendre le bidon (ou le seau PP coiffé de son chapeau alu) dans le bain-marie, poser les deux demi-couvercles sandwichs et l'agitateur-piston équipé de sa sonde. Monter le lait à **$63\text{ °C}$** (maintien $30\text{ min}$) ou **$68\text{ °C}$** (maintien $15\text{ min}$) en brassant doucement.
3. **Refroidissement et récupération d'énergie :** Couper le gaz. Actionner la pompe à main pour aspirer l'eau chaude en surface vers le ballon mural tout en ouvrant progressivement l'arrivée d'eau froide par le bas de la colonne graduée jusqu'à ramener le lait à **$43\text{ °C}$** (ensemencement yaourt/*Sow*) ou **$< 30\text{ °C}$** (lait frais).  
4. **Ensemencement sans transvasement :** Retirer l'agitateur (et le chapeau alu le cas échéant), ensemencer directement dans le récipient et fermer son couvercle d'origine pour l'étuvage.
