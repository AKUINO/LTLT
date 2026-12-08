# Nomenclature Générale et Débits d'Atelier (`AKUINO/LTLT`)

Ce document regroupe les cotes de débit matière (développées à la fibre neutre) et la liste d'approvisionnement standardisée pour une unité complète de pasteurisation LTLT $20\text{–}25\text{ L}$.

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
| `2d_ame_couvercles` | Demi-couvercles (âme) | Isolant rigide récupéré $18\text{ mm}$ | Demi-anneau $\varnothing\ 386 / \varnothing\ 212$ | 2 | Laine de roche haute densité, liège ou CTBX ; rivets pop inox + ruban alu. |
| `2d_pattes_plots` | Brides colonne de niveau | Plat acier/inox $16 \times 2\text{ mm}$ | $240 \times 16$ | 2 | Fixation colonne $\varnothing\ 63\text{ mm}$ sur les feuillards extérieurs (boulons M6). |

### 1.2 Module 2 : Agitateur et Chapeau Seau PP (`2_agitateur_et_chapeau_seau.scad`)

| Repère DXF | Pièce | Matière & Épaisseur | Dimensions de découpe (mm) | Qté | Opérations d'atelier |
| :--- | :--- | :--- | :---: | :---: | :--- |
| `2d_chapeau_rondelle` | Rondelle chapeau seau | Aluminium $2\text{ mm}$ | Anneau $\varnothing\ 370 / \varnothing\ 196$ | 1 | Emboîtement sur seau PP $\varnothing\ 330\text{ mm}$. |
| `2d_chapeau_viroles` | Jupe inférieure chapeau | Aluminium $2\text{ mm}$ | $1156 \times 25$ | 1 | Roulée à $\varnothing\ 370\text{ mm}$, soudée/rivetée sous la rondelle. |
| `2d_chapeau_viroles` | Col supérieur chapeau | Aluminium $2\text{ mm}$ | $622 \times 80$ | 1 | Roulé à $\varnothing\ 200\text{ mm}$, soudé sur la rondelle. |
| `2d_couvercle_agit` | Couvercle de traitement | Inox 304 $1,5\text{ mm}$ | Disque $\varnothing\ 205$ + rebord $18\text{ mm}$ | 1 | Perçage central $\varnothing\ 20\text{ mm}$ pour collerette montante. |
| — | Collerette fixe couvercle | Tube inox 304 $\varnothing\ 22 \times 1,5\text{ mm}$ | $L = 240$ | 1 | Soudée verticalement au centre du couvercle. |
| `2d_disque_agitateur` | Disque lisseur-agitateur | Inox 304 $2\text{ mm}$ | Disque $\varnothing\ 160$ | 1 | 20 trous $\varnothing\ 9\text{ mm}$ (8 sur $\varnothing\ 72$, 12 sur $\varnothing\ 124$), ébavurage soigné. |
| — | Tige-sonde centrale | Tube inox 304 $\varnothing\ 12 \times 1,5\text{ mm}$ | $L = 580$ | 1 | Bouchée étanche en bas au niveau du disque ; ouverte en haut pour la sonde. |
| — | Cloche sanitaire & Poignée | Tube inox $\varnothing\ 32 \times 250$ + rond $\varnothing\ 16 \times 160$ | $L = 250$ et $160$ | 1 + 1 | Cloche soudée étanche sous la poignée en T (coulisse sur collerette $\varnothing\ 22$). |

### 1.3 Module 3 : Consoles Murales Ballon 40 L (`3_reserve_eau_chaude.scad`)

| Repère DXF | Pièce | Profilé acier noir | Dimensions (mm) | Qté |
| :--- | :--- | :--- | :---: | :---: |
| `2d_supports_muraux` | Platines murales | Fer plat $50 \times 6\text{ mm}$ | $450 \times 50$ *(4 trous $\varnothing\ 10$)* | 2 |
| `2d_supports_muraux` | Bras horizontaux | Tube carré $40 \times 40 \times 3\text{ mm}$ | $L = 380$ | 2 |
| `2d_supports_muraux` | Goussets de renfort | Tôle acier $5\text{–}6\text{ mm}$ | Triangle $260 \times 260$ | 2 |

---

## 2. Plomberie Gravitaire $1"$ (DN25) et Équipements du Commerce

* **Tuyauterie souple haute température :** $5\text{ à }6\text{ m}$ de tuyau **silicone alimentaire translucide $\varnothing\ 25 \times 33\text{ mm}$** (tenue continue $\ge 95\text{–}200\text{ °C}$).
* **Raccorderie Laiton / Inox $1"$ (DN25) :**
  * $3 \times$ passe-parois filetés $1"$ (dont $1$ long de $80\text{–}100\text{ mm}$ pour la traversée cuve + cheminée + isolant) avec joints fibre/silicone.
  * $1 \times$ rondelle pare-flamme acier/inox ($\varnothing\ 65 / 34\text{ mm}$) + $1 \times$ contre-écrou $1"$ + mastic réfractaire $1200\text{ °C}$.
  * $3 \times$ tés égaux femelles $1"$, $4 \times$ vannes à boisseau sphérique $1"$ (passage intégral), $10 \times$ embouts cannelés mâles $1" \times \varnothing\ 25\text{ mm}$ et $12 \times$ colliers inox ($25\text{–}40\text{ mm}$).
* **Colonne de niveau & injection froide :** Tube rigide PVC PN16 (ou inox) $\varnothing\ 63\text{ mm}$ ($L = 450\text{ mm}$) + bouchon fond $\varnothing\ 63\text{ mm}$ + réduction $\varnothing\ 63 \rightarrow 1"$.
* **Récipients de traitement (au choix selon budget/usage) :**
  * Bidon laitier standard $20\text{–}25\text{ L}$ en Aluminium ($\varnothing\ 300\text{ mm}$ corps, $\varnothing\ 355\text{ mm}$ anses, col $\varnothing\ 200\text{ mm}$) + sachets alimentaires PEHD/PP ($60\text{–}100\ \mu\text{m}$) pour doublure acide.
  * Bidon laitier $20\text{–}25\text{ L}$ en Inox 304.
  * Seau alimentaire cylindrique $20\text{ L}$ en Polypropylène (`PP`, code `5`, $\varnothing\ 330 \times 330\text{ mm}$).
* **Thermique, Contrôle et Pompage :**
  * Réchaud gaz fonte complet du commerce ($3$ robinets laiton, couronne $\varnothing\ 210\text{ mm}$) + détendeur butane.
  * Thermomètre numérique de cuisson à **double sonde filaire** (câbles tressés inox $250\text{ °C}$).
  * Rouleau de laine de roche $40\text{ mm}$ ($1,6\text{ m} \times 0,5\text{ m}$) + pare-vapeur aluminium + $3$ feuillards métalliques + ruban adhésif aluminium haute température.
  * Ballon chauffe-eau récupéré $\sim 40\text{ L}$ + capteur solaire thermique à tubes sous vide (thermosiphon) + fût plastique propre $60\text{–}100\text{ L}$ pour la réserve froide.
  * Pompe de transfert haute température ($\ge 85\text{ °C}$) : pompe manuelle métallique du commerce ou fabrication selon `5_pompe_transfert_amovible.scad`.
