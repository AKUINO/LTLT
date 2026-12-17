# Nomenclature Générale et Débits d'Atelier (`AKUINO/LTLT`)

> **Architecture matérielle :** Pasteurisateur bain-marie isolé LTLT ($12\text{ L}$) et périphériques solaires/gravitaires  
> **Conception initiale & paternité :** Christophe Dupriez — AKUINO (`https://www.akuino.net`)  
> **Licence matérielle :** CERN-OHL-S v2 *(CERN Open Hardware Licence — Strongly Reciprocal)*  
> **Documentation & guides :** CC BY-SA 4.0 *(Creative Commons Attribution — Partage à l'Identique)*  
> **Avis de marque :** « AKUINO » est une marque protégée. La présente licence autorise la fabrication, la modification et la vente de l'équipement sous réserve de publier toute modification sous la même licence, mais n'accorde pas le droit d'utiliser les noms, logos ou labels de conformité « AKUINO » sans accord écrit préalable.

---

Ce document recense l'ensemble des pièces à découper, souder ou acheter pour fabriquer une unité complète de pasteurisation LTLT (bain-marie $\varnothing\ 385 \times 327\text{ mm}$, $315\text{ mm}$ utiles sous couvercle).

> **Note sur les cotes :** Les découpes laser de tôle inox sont prévues pour une épaisseur de **$1,5\text{ mm}$** (avec encoches à $1,7\text{ mm}$ pour le jeu d'emboîtement).

---

## 1. Module 1 — Panier de manutention (`1_panier.scad`)

| Repère | Désignation               | Matière                                             | Qté | Dimensions / Cotes clés                                                               | Notes fabrication                                                                         |
|:------ |:------------------------- |:--------------------------------------------------- |:---:|:------------------------------------------------------------------------------------- |:----------------------------------------------------------------------------------------- |
| P1     | Cerceaux structurels      | Rond Inox 304 $\varnothing\ 5\text{ mm}$            | 3   | $\varnothing_{\text{ext}}\ 374\text{ mm}$ ($\varnothing_{\text{int}}\ 364\text{ mm}$) | Cintrés, soudés bout à bout (fond à $Z = 15\text{ mm}$, $130\text{ mm}$, $230\text{ mm}$) |
| P2     | Grille de fond & montants | Rond Inox 304 $\varnothing\ 4\text{ à }5\text{ mm}$ | —   | Hauteur utile $230\text{ mm}$                                                         | Soudure TIG, pieds surélevant le fond à $15\text{ mm}$                                    |
| P3     | Poignées de levage        | Rond Inox 304 $\varnothing\ 5\text{ mm}$            | 2   | Latérales                                                                             | Sans arête vive, dégagées pour le passage du couvercle                                    |

---

## 2. Module 2 — Cuve Bain-Marie, Isolant & Couvercle (`2_cuve.scad`)

| Repère | Désignation                  | Matière                                                        | Qté | Dimensions / Cotes clés                                              | Notes fabrication                                                                            |
|:------ |:---------------------------- |:-------------------------------------------------------------- |:---:|:-------------------------------------------------------------------- |:-------------------------------------------------------------------------------------------- |
| C1     | Cuve bain-marie              | Tôle Inox 304 ($1,0\text{ à }1,5\text{ mm}$)                   | 1   | $\varnothing_{\text{int}}\ 385 \times H_{\text{int}}\ 327\text{ mm}$ | Roulée, soudée TIG étanche ; plafond à $315\text{ mm}$ (couvercle enfoncé de $12\text{ mm}$) |
| C2     | Enveloppe cheminée annulaire | Tôle acier noir / alu                                          | 1   | Jeu annulaire $22\text{ mm}$                                         | Autour de la cuve C1 pour la circulation des fumées ($150\text{–}200\text{ °C}$)             |
| C3     | Isolation thermique          | Laine de roche                                                 | —   | Épaisseur $40\text{ mm}$                                             | Haute température, entre la cheminée et le pare-vapeur                                       |
| C4     | Pare-vapeur extérieur        | Tôle aluminium ($0,8\text{ à }1,0\text{ mm}$)                  | 1   | Cerclé sur C3                                                        | Protège la laine de roche de l'humidité                                                      |
| C5     | Trépied à pare-vent ouvert   | Acier noir / cornière                                          | 1   | Adapté au réchaud                                                    | Accueille le réchaud gaz fonte amovible                                                      |
| C6     | Couvercle sandwich           | Tôles Inox 304 ($1\text{ mm}$) + âme isolante ($18\text{ mm}$) | 1   | Ép. totale $20\text{ mm}$, emboîtement $-12\text{ mm}$               | Riveté ; incombustible ; encoche/passage pour sondes                                         |
| C7     | Règle de niveau graduée      | Plat Inox 304                                                  | 1   | Graduations `1` à `10`                                               | Fixée à l'intérieur de la cuve (correspondance papier plastifiée)                            |

---

## 3. Module 6 — Tôle perforée de lestage & d'égouttage TO48 (`6_tole_lest_bouteilles_2d.scad`)

| Repère | Désignation                          | Matière                                    | Qté | Dimensions / Cotes clés                                                                     | Notes fabrication                                                                                                                                                                                                                        |
|:------ |:------------------------------------ |:------------------------------------------ |:---:|:------------------------------------------------------------------------------------------- |:---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| L1     | Tôle triangulaire à sommets arrondis | Tôle Inox 304 ($1,5\text{ à }2\text{ mm}$) | 1   | $\varnothing\ 368\text{ mm}$ *(ou **$358\text{ mm}$** pour usage universel dans le panier)* | Découpe laser DXF. 3 coupes droites à $r = 149,35\text{ mm}$ ($60^\circ, 180^\circ, 300^\circ$). 12 trous $\varnothing\ 52\text{ mm}$ (3 triangle central + 9 périphériques, entraxe min $89,5\text{ mm}$). Ébavurage soigné obligatoire |
| L2     | Poignée / bouton central             | Inox 304 + visserie M8                     | 1   | Trou central $\varnothing\ 8,2\text{ mm}$                                                   | Optionnel, amovible (permet de retourner la tôle pour l'égouttage des 12 bouteilles)                                                                                                                                                     |

---

## 4. Module 7 — Support laser 2 étages pour sachets PE 250 mL (`7_support_sachets_250ml.scad`)

Quantités ci-dessous indiquées **pour 1 étage** (22 sachets = $5,5\text{ L}$). **Multiplier par 2 pour la capacité complète** (44 sachets = $11,0\text{ L}$).

| Repère DXF | Désignation                     | Matière                       | Qté / étage | Qté / 2 étages | Dimensions (mm)              | Notes fabrication                                                                                               |
|:---------- |:------------------------------- |:----------------------------- |:-----------:|:--------------:|:---------------------------- |:--------------------------------------------------------------------------------------------------------------- |
| S1         | Disque de fond perforé          | Inox 304, ép. $1,5\text{ mm}$ | 1           | 2              | $\varnothing\ 360\text{ mm}$ | Trous $\varnothing\ 12\text{ mm}$ en quinconce ($\approx 50\%$ vide), 4 mortaises $10,2 \times 2,2\text{ mm}$   |
| S2         | Cloison longitudinale centrale  | Inox 304, ép. $1,5\text{ mm}$ | 1           | 2              | $264 \times 85\text{ mm}$    | 9 encoches hautes ($1,7\text{ mm}$), 8 ouïes $\varnothing\ 20\text{ mm}$                                        |
| S3         | Cloison longitudinale latérale  | Inox 304, ép. $1,5\text{ mm}$ | 2           | 4              | $264 \times 85\text{ mm}$    | 9+2 encoches hautes ($1,7\text{ mm}$), 8 ouïes $\varnothing\ 20\text{ mm}$                                      |
| S4         | Cloison transversale courante   | Inox 304, ép. $1,5\text{ mm}$ | 7           | 14             | $204 \times 85\text{ mm}$    | 3 encoches basses ($1,7\text{ mm}$), 2 ouïes oblongues $56 \times 26\text{ mm}$                                 |
| S5         | Cloison transversale de bord    | Inox 304, ép. $1,5\text{ mm}$ | 2           | 4              | $204 \times 85\text{ mm}$    | 3 encoches basses + 2 encoches hautes, 2 ouïes oblongues                                                        |
| S6         | Lame extrémité longitudinale    | Inox 304, ép. $1,5\text{ mm}$ | 4           | 8              | $39 \times 85\text{ mm}$     | 1 encoche basse + 1 encoche haute                                                                               |
| S7         | Lame extrémité transversale     | Inox 304, ép. $1,5\text{ mm}$ | 2           | 4              | $108 \times 85\text{ mm}$    | 2 encoches basses, 1 ouïe oblongue                                                                              |
| S8         | Lame flanc transversale         | Inox 304, ép. $1,5\text{ mm}$ | 4           | 8              | $72 \times 85\text{ mm}$     | 1 encoche basse + 2 encoches hautes                                                                             |
| S9         | Lame flanc longitudinale        | Inox 304, ép. $1,5\text{ mm}$ | 4           | 8              | $108 \times 85\text{ mm}$    | 2 encoches basses, 1 ouïe oblongue                                                                              |
| S10        | Montant périphérique d'empilage | Inox 304, ép. $1,5\text{ mm}$ | 4           | 8              | $16 \times 146\text{ mm}$    | Tenon bas $10 \times 4\text{ mm}$, sommet arrondi, trou $\varnothing\ 6\text{ mm}$. 4 points TIG sur le fond S1 |

---

## 5. Achats du commerce, Emballages & Quincaillerie

| Désignation                        | Spécification                                                         | Qté      | Rôle                                                                     |
|:---------------------------------- |:--------------------------------------------------------------------- |:--------:|:------------------------------------------------------------------------ |
| Réchaud gaz fonte                  | Modèle commerce butane/biogaz                                         | 1        | Source de chauffe amovible sous trépied C5                               |
| Thermomètre numérique double sonde | Filaire, avec alarme                                                  | 1        | Suivi bain-marie + bouteille témoin                                      |
| Bouteilles en verre                | Culot $\varnothing\ 89\text{ mm}$, bague Twist-Off **TO48**           | 12       | Conditionnement lait frais / jus ($12\text{ L}$/cycle)                   |
| Capsules TO48                      | Étanchéité alimentaire                                                | 12+      | Fermeture des bouteilles                                                 |
| Gaine polyéthylène (PEBD)          | Tubulaire **$100\text{ mm}$ à plat**, ép. $50\text{–}70\ \mu\text{m}$ | 1 bobine | Sachets $250\text{ mL}$ (44/cycle = $11\text{ L}$)                       |
| Seaux de transfert                 | Alimentaires, avec couvercle (isolables)                              | 2 à 3    | 1 seau pré-chauffe/pré-refroidissement + 1 à 2 seaux d'eau à T° ambiante |
| Boulonnerie Inox 304               | Vis M8 + rondelles + écrou borgne / bouton                            | 1 kit    | Fixation poignée centrale L2                                             |
| Rivets pop                         | Inox ou alu (étanches)                                                | —        | Assemblage du couvercle sandwich C6                                      |