[English](README.en.md)  | [Nederlands](README.nl.md) | Français

# AKUINO / LTLT — Unité Modulaire de Pasteurisation Basse Température (12 L)

Équipement "open hardware" pour la pasteurisation LTLT (*Low Temperature Long Time* : $65\text{ °C}$ pendant $30\text{ min}$ et montée jusqu'à $80\text{ °C}$ pour le yaourt/*Sow*) conçu pour la transformation fruitière (jus) ou laitière artisanale et semi-artisanale en Afrique de l'Ouest (contexte Sénégal : lait frais, *Sow*, yaourt) ou ailleurs et adaptable aux jus ou soupes.

> **Statut du projet & Politique de tarification :** L'architecture matérielle, les plans OpenSCAD et le simulateur énergétique/financier sont ouverts et documentés ci-dessous. La marque de commerce AKUINO est négociable sous licence.

---

## 1. Mise en contexte : Utilisateurs et Écosystème de Fabrication

### 1.1 Profil des utilisateurs finaux

* **Cible :** Petites unités de transformation laitière, coopératives villageoises et groupements féminins traitant des lots de $10\text{ à }100\text{ litres/jour}$ ($1\text{ à }2\text{ postes}$ de pasteurisation en parallèle effectuant $1\text{ à }8\text{ cycles}$ de $12\text{ L}$ chacun).
* **Production dominante :** La majorité du volume transformé est destinée aux **laits fermentés acides** (*Sow*, yaourt étuvé ou brassé, $\text{pH final } \approx 4,4\text{–}4,6$), le reste étant vendu en lait frais pasteurisé.
* **Contraintes d'exploitation :**
  * Absence ou coût élevé de l'électricité: utilisation de différents types de réchaud: gaz butane ou bio-gaz.
  * Absence d'eau sous pression ou de réseau fiable : l'installation fonctionne avec des réserves d'eau propres (non nécessairement potables pour les circuits secondaires).
  * Maintenance autonome par l'opérateur sans outillage spécialisé.

### 1.2 Capacités et contraintes des fabricants locaux

La conception est calibrée pour les ateliers de chaudronnerie légère et de ferblanterie présents dans les centres urbains secondaires d'Afrique de l'Ouest :

* **Outillage disponible :** Cisaille guillotine ou grignoteuse, rouleuse manuelle à trois rouleaux, poste à souder à l'arc (MMA) et TIG inox de base, perceuse à colonne, pince à riveter.
* **Approvisionnement matière :**
  * **Acier noir, acier galvanisé et aluminium en feuille ($1\text{ à }2\text{ mm}$) :** Disponibles localement à coût maîtrisé.
  * **Acier inoxydable 304 :** Coûteux et importé ; son usage est strictement cantonné aux parois en contact avec l'eau chaude du bain-marie.
  * **Plomberie et élastomères :** Raccords laiton standard en pas gaz ($1"$ / DN25) et tuyaux souples en **silicone alimentaire haute température** ($\ge 95\text{ °C}$ en continu) pour assurer des liaisons flexibles sans cintrage complexe.

---

## 2. Besoins des utilisateurs, Compromis techniques et Solutions

<img src="docs/LTLT_IA-Design2-mail.jpeg" title="" alt="" data-align="center" />

<u>Déposer ou retirer 12 bouteilles dans la cuve du pasteurisateur</u>

Chaque choix d'architecture résulte d'un arbitrage explicite entre coût d'investissement, performance thermique, sécurité sanitaire et réparabilité.

| Besoin opérationnel                                                                | Contrainte / Compromis d'ingénierie                                                                                                                                                                                                                                                                                                                                                                                                           | Solution retenue dans `AKUINO/LTLT`                                                                                                                                                                                                                                                                                       |
|:---------------------------------------------------------------------------------- |:--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |:------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **1. Pasteurisation et fermentation sans recontamination**                         | L'inox 304 est trop cher pour multiplier les bidons. L'aluminium artisanal est abordable et excellent conducteur ($\lambda = 237\text{ W/m}\cdot\text{K}$), mais **se corrode par piqûres au contact de l'acide lactique** ($\text{pH } 4,5$). À l'inverse, un seau en polypropylène (`PP`, code `5`) résiste à l'acide jusqu'à $85\text{ °C}$ mais conduit mal la chaleur ($\lambda = 0,22\text{ W/m}\cdot\text{K}$) et s'assouplit à chaud. | **Cuve universelle ($\varnothing\ 385 \times 320\text{ mm}$)** acceptant des fûts, des seaux ou un panier pour bouteilles.<br/>Sur les bouteilles, on peut mettre un lest qui fixe leur espacement et qui les stabilise.<br/>Dans le panier, on peut aussi mettre des réceptacles pour espacer des sachets à pasteuriser. |
| **2. Récupération d'énergie**                                                      | On choisit de conserver l'énergie par récipient (et non par une circulation d'eau chaude): ceux-ci ont intérêt à être couverts et isolés. Une réserve d'eau chauffée à l'énergie solaire (ou autre) peut être utile mais n'est pas obligatoire.                                                                                                                                                                                               | **Seau de pré-chauffe / pré-refroidissement** permet de préchauffer les récipients AVANT d'entrer dans la cuve et de les prérefroidir APRÈS.<br/>D'autres seaux d'eau froide servent à ramener les récipients près de la température de la pièce avant mise au frigo.                                                     |
| **3. Dosage précis de l'eau selon le volume de lait ($10\text{ à }20\text{ kg}$)** | Selon que les récipents sont absents (pré-remplissage chaud) ou immergés, la hauteur d'eau dans la cuve change pour un même volume.                                                                                                                                                                                                                                                                                                           | **Règle fixe dans la cuve graduée de `1` à `10`** + **fiche de correspondance papier plastifiée** indiquant pour chaque quantité de lait le chiffre à viser *à vide* et *avec récipients*.                                                                                                                                |
| **4. Tenue aux gaz de combustion, brûleur et sondes**                              | Les gaz de la cheminée annulaire ($22\text{ mm}$) sortent à $150\text{–}200\text{ °C}$ en périphérie du couvercle ; un brûleur intégré est complexe à réparer.                                                                                                                                                                                                                                                                                | **Couvercle sandwich incombustible ($20\text{ mm}$)** en tôles fines d'inox ($1\text{ mm}$) rivetées autour d'une âme isolante rigide ($18\text{ mm}$) + **réchaud gaz fonte du commerce** glissé sous un trépied à pare-vent ouvert + **thermomètre numérique à double sonde filaire** passant par le sommet de la cuve. |

### Seau tampon isolé (Pré-chauffe / Pré-refroidissement)
Pour limiter les pertes thermiques entre deux lots successifs sans ajouter de plomberie, il est recommandé d'isoler le seau tampon :
* **Dimensions recommandées :** Seau alimentaire cylindrique en polypropylène (PP, code 5) de **20 L** (diamètre au sol ~300–330 mm, hauteur ~330–350 mm), permettant d'immerger confortablement le panier ou les bouteilles.
* **Isolation économique :** Enveloppe extérieure en mousse à cellules fermées (type tapis de sol / matelas camping **10 à 15 mm** d'épaisseur) ou laine de roche sous housse/pare-vapeur aluminium, maintenue par 2 sangles ou feuillards amovibles.
* **Couvercle :** Couvercle d'origine du seau doublé d'un disque isolant (mousse ou liège 15 mm) pour bloquer l'évaporation lorsque le seau est en attente entre deux cycles.

---

## 3. Architecture Hydraulique et Thermique du Système

```mermaid
flowchart LR
    subgraph PREP ["1. Préparation & Pré-chauffe"]
        PROD["Lait / Jus\n(11 à 12 L)"]
        EMB["12 bouteilles TO48\nou 44 sachets 250 mL\ndans le panier Ø 364 mm"]
        PROD --> EMB
    end

    subgraph PAST ["2. Pasteurisateur LTLT (Bain-Marie)"]
        CUVE["Cuve Bain-Marie isolée\nØ 385 x 327 mm\n(315 mm utiles)"]
        GAZ["Réchaud gaz / biogaz\namovible + pare-vent"]
        SONDE["Double sonde numérique\n(Bain-marie + bouteille témoin)"]
        LEST["Tôle de lestage\n(maintien & stabilité)"]
        GAZ -.->|Chauffe 65–80 °C| CUVE
        SONDE --- CUVE
        LEST --- CUVE
    end

    subgraph RECUP ["3. Récupération d'énergie"]
        SEAU_PREC["Seau de pré-chauffe /\npré-refroidissement\n(Couvert & isolé)"]
    end

    subgraph FROID ["4. Refroidissement & Stockage"]
        SEAU_FR["Seaux d'eau à T° ambiante\n(Ramène à 43 °C ou < 30 °C)"]
        ENS["Ensemencement direct\n(yaourt / Sow)"]
        FRIGO["Réfrigérateur\n(6 °C)"]
    end

    EMB ==>|"1. Pré-chauffe"| SEAU_PREC
    SEAU_PREC ==>|"2. Immersion & brassage"| CUVE
    CUVE ==>|"3. Pré-refroidissement"| SEAU_PREC
    SEAU_PREC ==>|"4. Refroidissement final"| SEAU_FR
    SEAU_FR -->|"Si lait fermenté"| ENS
    SEAU_FR -->|"Si lait frais / jus"| FRIGO
    ENS -->|"Après étuvage"| FRIGO
```

---

## 4. Structure du Dépôt et Modules OpenSCAD (`fichiers .scad`)

### 4.1 Conception mécanique paramétrique

L'ensemble de la conception mécanique est découpé en **différents scripts OpenSCAD autonomes**. Chaque script intègre en tête de fichier un sélecteur `mode_affichage` permettant de basculer instantanément entre :

* `"assemblage"` : Vue montée complète (avec option de coupe pour inspecter les organes internes).
* `"eclate"` : Vue éclatée 3D pour l'atelier de montage.
* `"2d_..."` : Développés à plat à la fibre neutre prêts pour l'export **DXF / SVG** (*F6 → Fichier → Exporter*).
1. **`2_....scad` :** Cuve bain-marie inox $\varnothing\ 385 \times 320\text{ mm}$, cheminée annulaire de fumées ($22\text{ mm}$), isolation laine de roche $40\text{ mm}$ sous pare-vapeur alu cerclé, trépied à pare-vent ouvert pour réchaud gaz fonte amovible, couvercle sandwich et règle graduée.

2. **`1_....scad` :** Panier en fils inox $\varnothing\ 374 \times 230\text{ mm}$ avec poignées pour dépôt / retrait facile de tout le contenu.

3. **`6_....scad` :** Masque pour maintenir en place 12 bouteilles dans le panier. D'autres masques peuvent être utiles pour d'autres emballages.

4. **`7_....scad` :** Réseau de réceptacles pour mettre jusqu'à 44 sachets de 250mL (deux niveaux de 22 sachets) soit 11 litres.

### 4.2 Simulation énergétique, tarification et incertitudes (`ROI/`)

* **`ROI/simulateur_ltlt_roi.py` :** Script Python autonome (bibliothèque standard uniquement) modélisant le bilan thermique et hydrique saison sèche / saison des pluies ($100\text{ L/jour}$), la structure de rétribution des acteurs de la filière coopérative et une **analyse Monte-Carlo ($10\,000\text{ scénarios}$ sur intervalles de confiance à $80\ \%$)** pour borner les risques de coût et le temps de retour sur investissement.
* **`docs/nomenclature_debits.md` :** Tableaux complets des cotes de débit tôle à la fibre neutre (repères DXF) et liste d'achats plomberie/quincaillerie.

---

## 5. Protocole d'Exploitation Rapide (Cycle Type 12 L)

1. **Remplissage du bain-marie :** Consulter la fiche plastifiée (*repère à vide*), ajouter de l'eau propre (chaude si possible) pour remplir la cuve en eau chaude de l'atelier selon le volume requis, mettre l'alarme de la sonde à la valeur de consigne désirée + 3°C, allumer le réchaud gaz.
   On remplit aussi le seau de pré-chauffage avec le même volume d'eau chaude à partir du chauffe-eau de l'atelier (panneaux solaires thermiques recommandés).
   Les récipients doivent passer par le seau de pré-chauffage (pré-refroidissement) pour récupérer l'énergie mais aussi pour éviter leur claquage.
2. **Immersion et chauffe :** Descendre le panier (bouteilles avec bouchons déposés mais non vissés) ou les récipients inox dans le bain-marie, poser le couvercle de la cuve. Monter le lait à **$65\text{ °C}$** ($30\text{ min}$) ou **$75\text{ °C}$** (jus) ou **$80\text{ °C}$** (yaourt/*Sow*) en tournant le panier de temps en temps pour brasser doucement. Diminuer l'intensité du réchaud quand on est arrivé à température.
3. **Refroidissement et récupération d'énergie :** Couper le gaz. Transporter le panier ou les récipients vers le seau de pré-chauffage/pré-refroidissement. Puis le transférer vers un seau à la température de la pièce jusqu'à ramener le lait à **$43\text{ °C}$** (ensemencement yaourt/*Sow*) ou **$< 30\text{ °C}$** (lait frais à mettre au frigo).
4. **Ensemencement sans transvasement :** Avant de serrer le bouchon des bouteilles ou en ouvrant partiellement les récipients, ensemencer directement dans le récipient et fermer son couvercle d'origine pour l'étuvage.
5. **Mise au frigo pour la conservation** : celle-ci est bien meilleure à 6°C qu'à 7° ou plus.

---

## 6. Paternité, Licences Open-Source et Avis de Marque

* **Architecture matérielle :** Pasteurisateur bain-marie isolé LTLT ($12\text{ L}$)
* **Conception initiale & paternité :** Christophe Dupriez — **AKUINO** ([https://www.akuino.net](https://www.akuino.net))
* **Licence matérielle (plans CAO, scripts OpenSCAD, nomenclature) :** [CERN-OHL-S v2](https://ohwr.org/cern_ohl_s_v2.txt) (*CERN Open Hardware Licence — Strongly Reciprocal*)
* **Licence documentaire (guides, manuels, simulateur et schémas) :** [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/deed.fr) (*Creative Commons Attribution — Partage à l'Identique 4.0 International*)

> **AVIS DE MARQUE :** « **AKUINO** » est une marque protégée. La présente licence autorise la fabrication, la modification et la vente de l'équipement sous réserve de publier toute modification sous la même licence (`CERN-OHL-S v2`), mais **N'ACCORDE PAS** le droit d'utiliser les noms, logos ou labels de conformité « AKUINO » sans accord écrit préalable.
