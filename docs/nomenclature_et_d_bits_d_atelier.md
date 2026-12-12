# Nomenclature Générale et Débits d'Atelier (`AKUINO/LTLT`)

> **Architecture matérielle :** Pasteurisateur bain-marie isolé LTLT ($20\text{ L}$) et périphériques solaires/gravitaires  
> **Conception initiale & paternité :** Christophe Dupriez — AKUINO (`https://www.akuino.net`)  
> **Licence matérielle :** CERN-OHL-S v2 *(CERN Open Hardware Licence — Strongly Reciprocal)*  
> **Documentation & guides :** CC BY-SA 4.0 *(Creative Commons Attribution — Partage à l'Identique)*  
> **Avis de marque :** « AKUINO » est une marque protégée. La présente licence autorise la fabrication, la modification et la vente de l'équipement sous réserve de publier toute modification sous la même licence, mais n'accorde pas le droit d'utiliser les noms, logos ou labels de conformité « AKUINO » sans accord écrit préalable.

---

Ce document regroupe les cotes de débit matière (développées à la fibre neutre) et la liste d'approvisionnement standardisée pour une unité complète de pasteurisation LTLT $20\text{–}25\text{ L}$ ainsi que son module de récupération d'eau chaude et de chauffage solaire artisanal (« modèle Sud »).

---

## 1. Débits de Tôles et Profilés Métalliques

### 1.1 Module 1 : Pasteurisateur LTLT (`1_pasteurisateur_ltlt.scad`)

| Repère DXF | Pièce | Matière & Épaisseur | Dimensions de découpe (mm) | Qté | Opérations d'atelier |
| :--- | :--- | :--- | :---: | :---: | :--- |
| `2d_cuve_virole` | Virole cuve bain-marie | Inox 304 (ou Alu) $1,5\text{–}2\text{ mm}$ | $1216 \times 420$ | 1 | Perçage $\varnothing\ 33\text{ mm}$ à $26\text{ mm}$ du bord bas ; roulage $\varnothing\ 385\text{ mm}$ int. |
| `2d_cuve_fond` | Fond de cuve bain-marie | Inox 304 (ou Alu) $1,5\text{–}2\text{ mm}$ | Disque $\varnothing\ 389$ | 1 | Soudure étanche sous la virole (test d'étanchéité avant montage cheminée). |
| `2d_cheminee` | Virole cheminée extérieure | Acier galva / Inox $1,5\text{–}2\text{ mm}$ | $1367 \times 440$ | 1 | Perçage $\varnothing\ 38\text{ mm}$ à $26\text{ mm}$ du bord bas ; roulage $\varnothing\ 433\text{ mm}$ int. |
| `2d_parevent` | Virole pare-vent ouverte | Acier ou Inox $2\text{ mm}$ | $1370 \times 150$ | 1 | Encoche frontale basse $270 \times 115\text{ mm}$ pour accès au réchaud gaz. |
| `2d_pattes_plots` | Pieds de trépied | Cornière acier $25 \times 25 \times 3\text{ mm}$ | $L = 185$ | 4 | Soudés à $90^\circ$ sur le pare-vent (bas du pare-vent à $35\text{ mm}$ du sol). |
| `2d_pattes_plots` | Plots de fond de cuve | Plat inox/alu $28 \times 2\text{ mm}$ | $90 \times 28$ | 4 | Pliés en U ($30 \times 30 \times 28\text{ mm}$), posés au fond sous le bidon. |
| `2d_pattes_plots` | Pattes-entretoises | Plat inox/acier $20 \times 2\text{–}3\text{ mm}$ | $65 \times 20$ | 8 | Pliées en Z (déport $22\text{ mm}$), 4 hautes + 4 basses, trous $\varnothing\ 6,5\text{ mm}$ (M6). |
| `2d_demi_couvercles` | Demi-couvercles (faces) | Tôle inox fine $0,8\text{–}1\text{ mm}$ | Demi-anneau $\varnothing\ 392 / \varnothing\ 206$ | 4 | Encoches poignées ($\varnothing\ 44\text{ mm}$) + 2 passages tuyaux ($\varnothing\ 36\text{ mm}$). |
| `2d_ame_couvercles` | Demi-couvercles (âme) | Isolant rigide $18\text{ mm}$ | Demi-anneau $\varnothing\ 386 / \varnothing\ 212$ | 2 | Laine de roche haute densité, liège ou CTBX ; rivets pop inox + ruban alu. |
| `2d_pattes_plots` | Brides colonne de niveau | Plat acier/inox $16 \times 2\text{ mm}$ | $240 \times 16$ | 2 | Fixation colonne $\varnothing\ 63\text{ mm}$ sur les feuillards extérieurs (boulons M6). |

---

### 1.2 Module 2 : Agitateur Sanitaire et Chapeau Seau PP (`2_agitateur_et_chapeau_seau.scad`)

| Repère DXF | Pièce | Matière & Épaisseur | Dimensions de découpe (mm) | Qté | Opérations d'atelier |
| :--- | :--- | :--- | :---: | :---: | :--- |
| `2d_chapeau_rondelle` | Rondelle chapeau seau | Aluminium $2\text{ mm}$ | Anneau $\varnothing\ 370 / \varnothing\ 196$ | 1 | Emboîtement sur seau PP $\varnothing\ 330\text{ mm}$ (rigidification mécanique). |
| `2d_chapeau_viroles` | Jupe inférieure chapeau | Aluminium $2\text{ mm}$ | $1156 \times 25$ | 1 | Roulée à $\varnothing\ 370\text{ mm}$, soudée/rivetée sous la rondelle. |
| `2d_chapeau_viroles` | Col supérieur chapeau | Aluminium $2\text{ mm}$ | $622 \times 80$ | 1 | Roulé à $\varnothing\ 200\text{ mm}$, soudé sur la rondelle (reçoit le couvercle inox). |
| `2d_couvercle_agit` | Couvercle de traitement | Inox 304 $1,5\text{ mm}$ | Disque $\varnothing\ 205$ + rebord $18\text{ mm}$ | 1 | Perçage central $\varnothing\ 20\text{ mm}$ pour collerette montante. |
| — | Collerette fixe couvercle | Tube inox 304 $\varnothing\ 22 \times 1,5\text{ mm}$ | $L = 240$ | 1 | Soudée verticalement au centre du couvercle. |
| `2d_disque_agitateur` | Disque lisseur-agitateur | Inox 304 $2\text{ mm}$ | Disque $\varnothing\ 160$ | 1 | 20 trous $\varnothing\ 9\text{ mm}$ (8 sur $\varnothing\ 72$, 12 sur $\varnothing\ 124$), ébavurage soigné. |
| — | Tige-sonde centrale | Tube inox 304 $\varnothing\ 12 \times 1,5\text{ mm}$ | $L = 580$ | 1 | Bouchée étanche en bas au niveau du disque ; ouverte en haut pour la sonde. |
| — | Cloche sanitaire & Poignée | Tube inox $\varnothing\ 32 \times 250$ + rond $\varnothing\ 16 \times 160$ | $L = 250$ et $160$ | 1 + 1 | Cloche soudée étanche sous la poignée en T (coulisse sur collerette $\varnothing\ 22$). |

---

### 1.3 Module 3 : Réserve Verticale d'Eau Chaude & Capteur Plan Artisanal (`3_reserve_eau_chaude.scad`)

Le dimensionnement de référence ci-dessous correspond à la configuration **1 poste ($40\text{ L}$ / capteur $0,5\text{ m}^2$)**. Les cotes entre crochets `[...]` indiquent l'adaptation pour une **mini-laiterie à 2 postes / $160\text{ L/jour}$ ($120\text{ L}$ / capteur $1,5\text{ m}^2$)**.

| Repère DXF | Pièce | Matière & Épaisseur | Dimensions de découpe (mm) | Qté | Opérations d'atelier |
| :--- | :--- | :--- | :---: | :---: | :--- |
| `2d_supports_muraux` | Platines murales ballon | Fer plat $50 \times 6\text{ mm}$ | $480 \times 50$ *(4 trous* $\varnothing\ 10$*)* | 2 | Chevillage lourd sur mur porteur (ou châssis au sol pour $120\text{ L}$). |
| `2d_supports_muraux` | Bras horizontaux ballon | Tube carré $40 \times 40 \times 3\text{ mm}$ | $L = 380$ `[480]` | 2 | Soudés à $90^\circ$ sur les platines murales. |
| `2d_supports_muraux` | Goussets de renfort | Tôle acier $5\text{–}6\text{ mm}$ | Triangle $260 \times 260$ | 2 | Soudés sous les bras horizontaux. |
| — | Virole cuve réserve | Inox 304 / Acier galva $1,5\text{ mm}$ | $1008 \times 580$ `[1322 x 850]` | 1 | Roulée à $\varnothing\ 320\text{ mm}$ `[420 mm]` ; évent libre au sommet (hors pression). |
| — | Jaquette extérieure ballon | Tôle galva / Alu $0,8\text{ mm}$ | $1260 \times 580$ `[1574 x 850]` | 1 | Roulée à $\varnothing\ 400\text{ mm}$ `[500 mm]` (enveloppe $40\text{ mm}$ d'isolant). |
| — | Cheminée de stratification | Tube inox / PVC-C HT $\varnothing\ 46\text{–}50\text{ mm}$ | $L = 445$ `[700]` | 1 | Tube interne vertical perforé recevant le retour solaire à $25\text{ \%}$ de hauteur. |
| `2d_supports_muraux` | Plaque absorbeur capteur | Tôle galva / Alu $1\text{–}1,5\text{ mm}$ | $560 \times 810$ `[2 x 560 x 1210]` | 1 `[2]` | Dégraissée et peinte en **noir mat haute température**. |
| — | Caisson capteur plan | Tôle galva pliée ou bois dur | $600 \times 850 \times 85$ `[2 x 600 x 1250 x 85]` | 1 `[2]` | Fond isolé ($40\text{ mm}$ laine de roche/coco) + feuillure vitrage + parcloses. |
| — | Serpentin capteur plan | Tube cuivre recuit ou PEHD noir $\varnothing\ 16\text{ mm}$ | $L \approx 5,5\text{ m}$ `[2 x 8,5 m]` | 1 `[2]` | 8 passes en pente montante continue (zéro poche d'air) fixées sur l'absorbeur. |
| — | Vitrage capteur plan | Verre clair simple $4\text{ mm}$ | $576 \times 826$ `[2 x 576 x 1226]` | 1 `[2]` | Découpe standard chez vitrier local, joint silicone périphérique. |

---

## 2. Plomberie Gravitaire $1"$ (DN25) et Équipements du Commerce

* **Tuyauterie souple haute température :** $6\text{ à }8\text{ m}$ de tuyau **silicone alimentaire translucide** $\varnothing\ 25 \times 33\text{ mm}$ (tenue continue $\ge 95\text{–}200\text{ °C}$), dont $1\text{ m}$ immergé dans la réserve chaude pour l'**aspiration flottante**.
* **Raccorderie Laiton / Inox $1"$ (DN25) :**
  * $5 \times$ passe-parois filetés $1"$ (dont $1$ long de $80\text{–}100\text{ mm}$ pour la traversée cuve + cheminée + isolant du pasteurisateur) avec joints fibre/silicone.
  * $1 \times$ rondelle pare-flamme acier/inox ($\varnothing\ 65 / 34\text{ mm}$) + $1 \times$ contre-écrou $1"$ + mastic réfractaire $1200\text{ °C}$.
  * $4 \times$ tés égaux femelles $1"$ (incluant le té central du **double robinet mélangeur de lavage**).
  * $6 \times$ vannes à boisseau sphérique $1"$ (passage intégral, dont les $2$ manettes rouge/bleue du mélangeur de lavage).
  * $14 \times$ embouts cannelés mâles $1" \times \varnothing\ 25\text{ mm}$ et $16 \times$ colliers inox ($25\text{–}40\text{ mm}$).
* **Organes internes de stratification et d'aspiration :**
  * $1 \times$ flotteur haute température PEHD/PP ($\varnothing\ 65\text{ mm}$) + crépine inox $\varnothing\ 28\text{ mm}$ (pour puiser la strate supérieure chaude dans la réserve).
  * $1 \times$ tube rigide PVC PN16 (ou inox) $\varnothing\ 63\text{ mm}$ ($L = 450\text{ mm}$) + bouchon fond $\varnothing\ 63\text{ mm}$ + réduction $\varnothing\ 63 \rightarrow 1"$ (colonne latérale graduée de niveau `1` à `10` sur le pasteurisateur).
* **Récipients de traitement (au choix selon budget/usage) :**
  * Bidon laitier standard $20\text{–}25\text{ L}$ en Aluminium ($\varnothing\ 300\text{ mm}$ corps, $\varnothing\ 355\text{ mm}$ anses, col $\varnothing\ 200\text{ mm}$) + sachets alimentaires PEHD/PP ($60\text{–}100\ \mu\text{m}$) pour doublure acide (*Sow*/yaourt).
  * Bidon laitier $20\text{–}25\text{ L}$ en Inox 304.
  * Seau alimentaire cylindrique $20\text{ L}$ en Polypropylène (`PP`, code `5`, $\varnothing\ 330 \times 330\text{ mm}$).
* **Thermique, Contrôle, Pompage et Collecte Ferme :**
  * Réchaud gaz fonte complet du commerce ($3$ robinets laiton, couronne $\varnothing\ 210\text{ mm}$) + détendeur butane.
  * Thermomètre numérique de cuisson à **double sonde filaire** (câbles tressés inox $250\text{ °C}$).
  * Rouleau de laine de roche $40\text{ mm}$ ($2,5\text{ m} \times 0,6\text{ m}$) + pare-vapeur aluminium + $3$ feuillards métalliques + ruban adhésif aluminium haute température.
  * Fût plastique propre $60\text{–}100\text{ L}$ sur châssis surélevé pour la réserve d'eau froide.
  * Pompe de transfert manuelle haute température ($\ge 85\text{ °C}$, joints Viton/silicone/laiton — selon `5_pompe_transfert_amovible.scad` ou modèle métallique du commerce).
  * Kits ferme laitière : entonnoirs à lait inox/PEHD ($\varnothing\ 200\text{–}250\text{ mm}$, embout $\varnothing\ 40\text{ mm}$) avec tamis filtrant amovible + toile filtrante lavable ($100\text{–}150\ \mu\text{m}$).