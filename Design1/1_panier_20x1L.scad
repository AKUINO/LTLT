// ============================================================================
// PLAN 1 : PANIER INOX 20 BOUTEILLES 1L AVEC 2 BARRES-POIGNEES FIXES SOUDEES
// Fichier : 1_panier_20x1L.scad (100% ASCII)
// Compatible cuve bain-marie Ø 470 x H 300 mm & chariot palonnier 4 crochets
// ============================================================================
// MODE D'EMPLOI :
//   1. Choisir la vue dans `mode_affichage` ci-dessous :
//      - "assemblage"      : Panier complet (avec option bouteilles & coupe)
//      - "dans_cuve"       : Panier + 20 bouteilles + sondes dans la cuve Ø 470
//      - "eclate"          : Vue 3D eclatee de tous les sous-ensembles inox
//      - "2d_tous_debits"  : Planche 2D des cerceaux developpes et barreaux
//      - "2d_cerceaux"     : Les 3 cerceaux developpes (1443.6 x 5 mm)
//      - "2d_grille_fond"  : Barreaux de fond + 3 traverses + etrier sonde
//      - "2d_montants"     : 8 montants + 4 supports poignees + 2 barres fixes
//   2. Export decoupe / debit : F6 (Rendu) -> Fichier -> Exporter -> DXF / SVG.
// ============================================================================

mode_affichage      = "assemblage"; // <--- CHOISIR LA VUE OU LE DEBIT 2D
afficher_bouteilles = true;        // true = montre les 20 bouteilles 1L + double sonde
coupe_panier        = false;       // true = coupe a 180 degres
ecart_eclate        = 95;          // Espacement en mode "eclate" (mm)

$fn = 72;

// ----------------------------------------------------------------------------
// 1. COTES PRINCIPALES VERROUILLEES (en mm)
// ----------------------------------------------------------------------------
panier_diam_int     = 458;
fil_cerceau         = 5.0;   // Rond inox 304 Ø 5 mm
panier_diam_moyen   = panier_diam_int + fil_cerceau;   // 463 mm
panier_diam_ext     = panier_diam_int + 2*fil_cerceau; // 468 mm (jeu 1 mm/cote dans cuve 470)

pieds_hauteur       = 15;    // Surelevation du fond grille pour circulation d'eau
hauteur_cerceau_bas = 15;
hauteur_cerceau_mil = 135;
hauteur_cerceau_haut= 235;   // Sous le rebord cuve (300 mm)

// Barres-poignees fixes soudees (remplacent les oeillets + tiges)
ecart_barres        = 304;   // Carre 304 x 304 mm (degage le chargement central)
barre_poignee_z     = 282;   // 12 mm au-dessus des bouchons (270 mm), 6 mm sous couvercle (288 mm)
fil_poignee         = 10.0;  // Rond inox Ø 10 mm

bouteille_diam      = 88;
bouteille_hauteur   = 255;   // Base a Z=15 -> sommet bouchon a Z=270 mm

// Coordonnees optimisees en quinconce (1 + 6 + 13 = 20 bouteilles Ø 88 mm dans Ø 458 mm)
positions_bouteilles = [
    [   0.00,    0.00], // 0 : Bouteille temoin centrale (ouverte pour sonde)
    [  88.50,    0.00], [  44.25,   76.64], [ -44.25,   76.64],
    [ -88.50,    0.00], [ -44.25,  -76.64], [  44.25,  -76.64],
    [ 183.86,    0.00], [ 162.80,   85.44], [ 104.44,  151.31],
    [  22.16,  182.52], [ -65.20,  171.91], [-137.62,  121.92],
    [-178.52,   44.00], [-178.52,  -44.00], [-137.62, -121.92],
    [ -65.20, -171.91], [  22.16, -182.52], [ 104.44, -151.31],
    [ 162.80,  -85.44]
];

// ============================================================================
// 2. MODULES DE DEBITS 2D (DEVELOPPES & LONGS DE BARRES)
// ============================================================================

module debit_2d_cerceaux() {
    L_c = PI * panier_diam_moyen; // 1454.6 mm
    for (i = [0 : 2]) {
        translate([0, i * 20]) square([L_c, fil_cerceau]);
    }
}

module debit_2d_grille_fond() {
    // 13 barreaux paralleles Ø 4 mm selon Y
    idx_list = [-210 : 35 : 210];
    for (k = [0 : len(idx_list) - 1]) {
        x = idx_list[k];
        len_y = 2 * sqrt(max(0, pow(panier_diam_int / 2, 2) - pow(x, 2)));
        translate([0, k * 14]) square([len_y, 4]);
    }
    // 3 traverses perpendiculaires Ø 5 mm selon X
    y_list = [-120, 0, 120];
    for (k = [0 : len(y_list) - 1]) {
        y = y_list[k];
        len_x = 2 * sqrt(max(0, pow(panier_diam_int / 2, 2) - pow(y, 2)));
        translate([0, 200 + k * 16]) square([len_x, 5]);
    }
    // 1 etrier central de guidage sonde (Ø 4 mm)
    translate([0, 255]) square([panier_diam_int, 4]);
}

module debit_2d_montants_et_poignees() {
    // 8 montants verticaux Ø 5 mm (H = 235 mm)
    for (i = [0 : 7]) {
        translate([0, i * 15]) square([hauteur_cerceau_haut, fil_cerceau]);
    }
    // 4 chandelles de poignees Ø 10 mm (L = 65 mm) + 4 pattes radiales (20 mm)
    for (i = [0 : 3]) {
        translate([260, i * 20]) square([65, fil_poignee]);
        translate([340, i * 20]) square([20, fil_poignee]);
    }
    // 2 barres-poignees horizontales fixes Ø 10 mm (L = 314 mm hors-tout)
    for (i = [0 : 1]) {
        translate([0, 140 + i * 22]) square([ecart_barres + fil_poignee, fil_poignee]);
    }
}

// ============================================================================
// 3. SOUS-ENSEMBLES 3D DU PANIER
// ============================================================================

module tore(d_moyen, d_fil) {
    rotate_extrude()
    translate([d_moyen / 2, 0, 0])
    circle(d = d_fil);
}

module piece_3d_grille_fond() {
    color("Silver") {
        // 13 barreaux paralleles Ø 4 mm
        for (x = [-210 : 35 : 210]) {
            len_y = 2 * sqrt(max(0, pow(panier_diam_int / 2, 2) - pow(x, 2)));
            translate([x, 0, pieds_hauteur])
            rotate([90, 0, 0])
            cylinder(h = len_y, d = 4, center = true);
        }
        // 3 traverses soudees dessous Ø 5 mm
        for (y = [-120, 0, 120]) {
            len_x = 2 * sqrt(max(0, pow(panier_diam_int / 2, 2) - pow(y, 2)));
            translate([0, y, pieds_hauteur - 3])
            rotate([0, 90, 0])
            cylinder(h = len_x, d = 5, center = true);
        }
    }
}

module piece_3d_cage_et_montants(eclate_c = 0) {
    color("Silver") {
        // 3 cerceaux horizontaux
        z_cerceaux = [hauteur_cerceau_bas, hauteur_cerceau_mil, hauteur_cerceau_haut];
        for (k = [0 : 2]) {
            translate([0, 0, z_cerceaux[k] + k * eclate_c * 0.4])
            tore(panier_diam_moyen, fil_cerceau);
        }
        // 8 montants verticaux peripheriques (de Z=0 a Z=235 mm)
        for (a = [0 : 45 : 315]) {
            rotate([0, 0, a])
            translate([panier_diam_moyen / 2, 0, 0])
            cylinder(h = hauteur_cerceau_haut, d = fil_cerceau);
        }
        // Etrier central de guidage sonde bouteille temoin + passant bain-marie
        translate([0, 0, hauteur_cerceau_haut + 2 * eclate_c * 0.4]) {
            rotate([0, 90, 0]) cylinder(h = panier_diam_int, d = 4, center = true);
            tore(34, 4);
        }
        translate([panier_diam_moyen / 2 - 8, 0, hauteur_cerceau_mil + eclate_c * 0.4])
        tore(14, 3);
    }
}

module piece_3d_barres_poignees_fixes() {
    r_angle = sqrt(2) * (ecart_barres / 2); // 215.0 mm (jeu 20 mm / paroi cuve)
    color("SteelBlue") {
        // 4 chandelles verticales aux sommets du carre 304 x 304 mm + pattes radiales
        for (a = [45 : 90 : 315]) {
            rotate([0, 0, a]) {
                // Chandelle verticale de Z = 235 a Z = 282 mm
                translate([r_angle, 0, hauteur_cerceau_haut])
                cylinder(h = barre_poignee_z - hauteur_cerceau_haut, d = fil_poignee);
                // Patte radiale horizontale reliant le cerceau haut (R=231.5) a la chandelle
                translate([r_angle, 0, hauteur_cerceau_haut])
                rotate([0, 90, 0])
                cylinder(h = panier_diam_moyen / 2 - r_angle, d = fil_poignee);
            }
        }
        // 2 barres horizontales fixes soudees (a X = -152 mm et X = +152 mm, Z = 282 mm)
        // Permettent la prise directe a 2 mains gantees OU l'accrochage des 4 crochets du chariot
        for (sx = [-1, 1]) {
            translate([sx * ecart_barres / 2, 0, barre_poignee_z])
            rotate([90, 0, 0])
            cylinder(h = ecart_barres + fil_poignee, d = fil_poignee, center = true);
        }
    }
}

module piece_3d_bouteilles_et_sondes(eclate_b = 0) {
    if (afficher_bouteilles) {
        for (i = [0 : len(positions_bouteilles) - 1]) {
            pos = positions_bouteilles[i];
            translate([pos[0], pos[1], pieds_hauteur + 2 + eclate_b]) {
                color(i == 0 ? "LightCyan" : "WhiteSmoke", 0.55) {
                    cylinder(h = 175, d = bouteille_diam);
                    translate([0, 0, 175]) cylinder(h = 45, d1 = bouteille_diam, d2 = 34);
                    translate([0, 0, 220]) cylinder(h = 35, d = 34);
                }
                if (i > 0) {
                    color("Crimson")
                    translate([0, 0, 245]) cylinder(h = 14, d = 38);
                }
            }
        }
        // Double sonde silicone (Rouge = bouteille temoin centrale, Bleue = bain-marie)
        color("Red") translate([0, 0, 110 + eclate_b * 1.4]) cylinder(h = 240, d = 5);
        color("DodgerBlue") translate([panier_diam_moyen / 2 - 8, 0, 110 + eclate_b * 1.4]) cylinder(h = 240, d = 5);
    }
}

module panier_complet(eclate_step = 0) {
    piece_3d_grille_fond();
    translate([0, 0, eclate_step * 0.6]) piece_3d_cage_et_montants(eclate_step);
    translate([0, 0, eclate_step * 1.8]) piece_3d_barres_poignees_fixes();
    piece_3d_bouteilles_et_sondes(eclate_step * 2.6);
}

module cuve_reference_fantome() {
    // Cuve bain-marie Ø 470 x 300 mm (fond int. a Z = 0 relatif au panier)
    color("RoyalBlue", 0.14)
    difference() {
        translate([0, 0, -2]) cylinder(h = 302, d = 474);
        cylinder(h = 302, d = 470);
    }
    // Niveau d'eau nominal (265 mm)
    color("DeepSkyBlue", 0.15)
    cylinder(h = 265, d = 469);
}

// ============================================================================
// 4. SELECTEUR DE VUE PRINCIPAL
// ============================================================================

if (mode_affichage == "assemblage") {
    if (coupe_panier) {
        difference() {
            panier_complet(0);
            translate([-300, -300, -10]) cube([600, 300, 400]);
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
            translate([-300, -300, -10]) cube([600, 300, 400]);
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
    translate([0, 0])   debit_2d_cerceaux();
    translate([0, 80])  debit_2d_grille_fond();
    translate([520, 80]) debit_2d_montants_et_poignees();
}
