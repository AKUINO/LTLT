// ============================================================================
// PLAN : PANIER INOX 304 TIG OPTIMISE 12 BOUTEILLES 1L (SANS SEPARATEURS)
// Fichier : 1_panier_12x1L_385.scad (100% ASCII)
// Adapte a la cuve Ø_int = 385 mm x H_int = 327 mm (couvercle enfonce de 12 mm)
// ============================================================================
// MODE D'EMPLOI :
//   1. Choisir la vue dans `mode_affichage` ci-dessous :
//      - "dans_cuve"      : Panier + 12 bouteilles 1L + sondes dans cuve 385x327
//      - "assemblage"     : Panier inox seul (avec option bouteilles & coupe)
//      - "eclate"         : Vue 3D eclatee des pieces inox (grille, cerceaux, poignees)
//      - "2d_tous_debits" : Planche 2D des cerceaux developpes, grille et poignees
//      - "2d_cerceaux"    : Les 3 cerceaux developpes (1159.2 x 5 mm)
//      - "2d_grille_fond" : Barreaux de fond + 3 traverses + passant sonde
//      - "2d_montants"    : 6 montants verticaux + 2 poignees laterales cintrees
//   2. Export decoupe / debit TIG : F6 (Rendu) -> Fichier -> Exporter -> DXF / SVG.
// ============================================================================

mode_affichage      = "assemblage"; // <--- CHOISIR LA VUE OU LE DEBIT 2D
afficher_bouteilles = true;        // true = montre les 12 bouteilles 1L + double sonde
coupe_panier        = false;       // true = coupe a 180 degres
ecart_eclate        = 80;          // Espacement en mode "eclate" (mm)

$fn = 72;

// ----------------------------------------------------------------------------
// 1. COTES PRINCIPALES VERROUILLEES (en mm)
// ----------------------------------------------------------------------------
cuve_diam_int       = 385.0; // Diametre interieur cuve
cuve_hauteur_int    = 327.0; // Hauteur interieure totale cuve
enfoncement_couvercle = 12.0;// Jupe du couvercle descendant dans la cuve
hauteur_utile_max   = cuve_hauteur_int - enfoncement_couvercle; // 315.0 mm sous couvercle

panier_diam_ext     = 374.0; // Jeu radial 5.5 mm / paroi cuve (385 mm)
fil_cerceau         = 5.0;   // Rond Inox 304 Ø 5 mm
panier_diam_moyen   = panier_diam_ext - fil_cerceau;     // 369.0 mm
panier_diam_int     = panier_diam_ext - 2 * fil_cerceau; // 364.0 mm

pieds_hauteur       = 15.0;  // Surelevation fond grille pour circulation d'eau chaude
hauteur_cerceau_bas = 15.0;
hauteur_cerceau_mil = 130.0;
hauteur_cerceau_haut= 230.0; // Maintient le haut du corps des bouteilles (epaulement a 190 mm)

// 2 poignees laterales fixes soudees au TIG (rond Inox 304 Ø 8 mm)
// Culminent a Z = 295 mm -> 20 mm de garde sous le couvercle enfonce (315 mm)
// et 25 mm au-dessus des bouchons de bouteilles (270 mm)
fil_poignee         = 8.0;
hauteur_poignee_z   = 295.0;
largeur_poignee     = 110.0; // Passage confortable pour main gantee
deport_poignee_x    = 175.0; // Position X des poignees (dans le croissant libre entre bouteilles)

bouteille_diam      = 88.0;  // Bouteille verre standard 1L (86 a 88 mm)
bouteille_hauteur   = 255.0; // Posee sur fond Z=15 -> bouchon a Z = 270 mm

// Empilement optimal exact (Graham/Fodor) de 12 bouteilles Ø 88 mm dans Ø_int = 364 mm
// (3 bouteilles centrales en triangle + 9 bouteilles peripheriques, jeu >= 0.8 mm entre bouteilles)
positions_bouteilles = [
    [   0.00,   51.27], // 1  (triangle central - bouteille temoin ouverte pour sonde)
    [ -44.20,  129.02], // 2  (couronne externe)
    [  44.20,  129.02], // 3  (couronne externe)
    [ -88.80,   51.27], // 4  (couronne externe)
    [ -44.40,  -25.63], // 5  (triangle central)
    [ -89.63, -102.79], // 6  (couronne externe)
    [-133.83,  -25.04], // 7  (couronne externe)
    [   0.00, -102.54], // 8  (couronne externe)
    [  44.40,  -25.63], // 9  (triangle central)
    [ 133.83,  -25.04], // 10 (couronne externe)
    [  89.63, -102.79], // 11 (couronne externe)
    [  88.80,   51.27]  // 12 (couronne externe)
];

// ============================================================================
// 2. MODULES DE DEBITS 2D (DEVELOPPES & LONGS DE BARRES INOX 304)
// ============================================================================

module debit_2d_cerceaux() {
    L_c = PI * panier_diam_moyen; // 1159.2 mm
    for (i = [0 : 2]) {
        translate([0, i * 20]) square([L_c, fil_cerceau]);
    }
}

module debit_2d_grille_fond() {
    // 11 barreaux paralleles Ø 4 mm selon Y (pas 32 mm)
    idx_list = [-160 : 32 : 160];
    for (k = [0 : len(idx_list) - 1]) {
        x = idx_list[k];
        len_y = 2 * sqrt(max(0, pow(panier_diam_int / 2, 2) - pow(x, 2)));
        translate([0, k * 14]) square([len_y, 4]);
    }
    // 3 traverses soudees dessous Ø 5 mm selon X
    y_list = [-105, 0, 105];
    for (k = [0 : len(y_list) - 1]) {
        y = y_list[k];
        len_x = 2 * sqrt(max(0, pow(panier_diam_int / 2, 2) - pow(y, 2)));
        translate([0, 175 + k * 16]) square([len_x, 5]);
    }
    // 1 passant circulaire sonde bain-marie (developpe 50 x 3 mm)
    translate([0, 230]) square([50, 3]);
}

module debit_2d_montants_et_poignees() {
    // 6 montants verticaux Ø 5 mm (H = 230 mm)
    for (i = [0 : 5]) {
        translate([0, i * 15]) square([hauteur_cerceau_haut, fil_cerceau]);
    }
    // 2 poignees laterales en U inverse (developpe = 2 * 65 + 110 = 240 mm, rond Ø 8 mm)
    for (i = [0 : 1]) {
        translate([0, 110 + i * 22]) square([2 * (hauteur_poignee_z - hauteur_cerceau_haut) + largeur_poignee, fil_poignee]);
    }
}

// ============================================================================
// 3. SOUS-ENSEMBLES 3D DU PANIER INOX 304 TIG
// ============================================================================

module tore(d_moyen, d_fil) {
    rotate_extrude()
    translate([d_moyen / 2, 0, 0])
    circle(d = d_fil);
}

module piece_3d_grille_fond() {
    color("Silver") {
        // 11 barreaux paralleles Ø 4 mm (pas 32 mm -> chaque bouteille repose sur >= 2 barreaux)
        for (x = [-160 : 32 : 160]) {
            len_y = 2 * sqrt(max(0, pow(panier_diam_int / 2, 2) - pow(x, 2)));
            translate([x, 0, pieds_hauteur])
            rotate([90, 0, 0])
            cylinder(h = len_y, d = 4, center = true);
        }
        // 3 traverses soudees dessous Ø 5 mm
        for (y = [-105, 0, 105]) {
            len_x = 2 * sqrt(max(0, pow(panier_diam_int / 2, 2) - pow(y, 2)));
            translate([0, y, pieds_hauteur - 3])
            rotate([0, 90, 0])
            cylinder(h = len_x, d = 5, center = true);
        }
    }
}

module piece_3d_cage_et_montants(eclate_c = 0) {
    color("Silver") {
        // 3 cerceaux horizontaux Ø_ext = 374 mm
        z_cerceaux = [hauteur_cerceau_bas, hauteur_cerceau_mil, hauteur_cerceau_haut];
        for (k = [0 : 2]) {
            translate([0, 0, z_cerceaux[k] + k * eclate_c * 0.45])
            tore(panier_diam_moyen, fil_cerceau);
        }
        // 6 montants verticaux peripheriques (de Z=0 a Z=230 mm -> forment 6 pieds au sol)
        for (a = [30 : 60 : 330]) {
            rotate([0, 0, a])
            translate([panier_diam_moyen / 2, 0, 0])
            cylinder(h = hauteur_cerceau_haut, d = fil_cerceau);
        }
        // Anneau passant lateral pour la sonde de temperature bain-marie
        translate([0, -panier_diam_int / 2 + 6, hauteur_cerceau_mil + eclate_c * 0.45])
        tore(14, 3);
    }
}

module piece_3d_poignees_laterales() {
    // 2 poignees fixes soudees au TIG sur le cerceau superieur (Z = 230 -> 295 mm)
    // Positionnees a X = +-175 mm (dans l'espace libre entre la paroi et les bouteilles)
    color("SteelBlue")
    for (sx = [-1, 1]) {
        px = sx * deport_poignee_x;
        // Deux montants verticaux de poignée (Y = -55 et Y = +55 mm)
        for (sy = [-1, 1]) {
            py = sy * (largeur_poignee / 2);
            translate([px, py, hauteur_cerceau_haut])
            cylinder(h = hauteur_poignee_z - hauteur_cerceau_haut, d = fil_poignee);
            // Coudes arrondis en haut
            translate([px, py, hauteur_poignee_z])
            sphere(d = fil_poignee);
            // Patte horizontale de liaison TIG vers le cerceau haut (R = 184.5 mm)
            x_cerceau = sx * sqrt(max(0, pow(panier_diam_moyen / 2, 2) - pow(py, 2)));
            hull() {
                translate([px, py, hauteur_cerceau_haut]) sphere(d = fil_poignee);
                translate([x_cerceau, py, hauteur_cerceau_haut]) sphere(d = fil_cerceau);
            }
        }
        // Barre horizontale de prehension (L = 110 mm a Z = 295 mm)
        translate([px, 0, hauteur_poignee_z])
        rotate([90, 0, 0])
        cylinder(h = largeur_poignee, d = fil_poignee, center = true);
    }
}

module piece_3d_bouteilles_et_sondes(eclate_b = 0) {
    if (afficher_bouteilles) {
        for (i = [0 : len(positions_bouteilles) - 1]) {
            pos = positions_bouteilles[i];
            translate([pos[0], pos[1], pieds_hauteur + 2 + eclate_b]) {
                color(i == 0 ? "LightCyan" : "WhiteSmoke", 0.58) {
                    cylinder(h = 175, d = bouteille_diam);
                    translate([0, 0, 175]) cylinder(h = 45, d1 = bouteille_diam, d2 = 34);
                    translate([0, 0, 220]) cylinder(h = 35, d = 34);
                }
                // Bouteille 0 ouverte pour passage sonde coeur de lait ; les 11 autres capsulees
                if (i > 0) {
                    color("Crimson")
                    translate([0, 0, 245]) cylinder(h = 14, d = 38);
                }
            }
        }
        // Double sonde silicone (Rouge = bouteille temoin #1, Bleue = bain-marie)
        p0 = positions_bouteilles[0];
        color("Red")
        translate([p0[0], p0[1], 110 + eclate_b * 1.4])
        cylinder(h = 235, d = 4.5);

        color("DodgerBlue")
        translate([0, -panier_diam_int / 2 + 6, 110 + eclate_b * 1.4])
        cylinder(h = 235, d = 4.5);
    }
}

module panier_complet(eclate_step = 0) {
    piece_3d_grille_fond();
    translate([0, 0, eclate_step * 0.6]) piece_3d_cage_et_montants(eclate_step);
    translate([0, 0, eclate_step * 1.7]) piece_3d_poignees_laterales();
    piece_3d_bouteilles_et_sondes(eclate_step * 2.5);
}

module cuve_reference_fantome() {
    // Cuve interieure Ø 385 x H 327 mm (fond interieur a Z = 0)
    color("RoyalBlue", 0.14)
    difference() {
        translate([0, 0, -2]) cylinder(h = cuve_hauteur_int + 2, d = cuve_diam_int + 4);
        cylinder(h = cuve_hauteur_int + 2, d = cuve_diam_int);
    }
    // Emprise basse du couvercle enfonce de 12 mm (de Z = 315 a Z = 327 mm)
    color("Orange", 0.18)
    translate([0, 0, hauteur_utile_max])
    difference() {
        cylinder(h = enfoncement_couvercle, d = cuve_diam_int - 2);
        translate([0, 0, -1]) cylinder(h = enfoncement_couvercle + 2, d = cuve_diam_int - 8);
    }
    // Niveau d'eau nominal (265 mm)
    color("DeepSkyBlue", 0.15)
    cylinder(h = 265, d = cuve_diam_int - 1);
}

// ============================================================================
// 4. SELECTEUR DE VUE PRINCIPAL
// ============================================================================

if (mode_affichage == "assemblage") {
    if (coupe_panier) {
        difference() {
            panier_complet(0);
            translate([-250, -250, -10]) cube([500, 250, 380]);
        }
    } else {
        panier_complet(0);
    }
}
else if (mode_affichage == "dans_cuve") {
    cuve_reference_fantome();
    if (coupe_panier) {
        difference() {
            panier_complet(0);
            translate([-250, -250, -10]) cube([500, 250, 380]);
        }
    } else {
        panier_complet(0);
    }
}
else if (mode_affichage == "eclate") {
    panier_complet(ecart_eclate);
}
else if (mode_affichage == "2d_cerceaux") {
    debit_2d_cerceaux();
}
else if (mode_affichage == "2d_grille_fond") {
    debit_2d_grille_fond();
}
else if (mode_affichage == "2d_montants") {
    debit_2d_montants_et_poignees();
}
else if (mode_affichage == "2d_tous_debits") {
    translate([0, 0])    debit_2d_cerceaux();
    translate([0, 80])   debit_2d_grille_fond();
    translate([420, 80]) debit_2d_montants_et_poignees();
}
