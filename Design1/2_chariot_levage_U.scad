// ============================================================================
// PLAN 2 : CHARIOT EN "U" DE LEVAGE ET D'EMPORT ANTI-BASCULEMENT
// Fichier : 2_chariot_levage_U.scad (100% ASCII)
// - Chassis ouvert en U (passage libre 625 mm autour cuve isolee Ø 588 mm)
// - Double traverse porteuse encastrant le fourreau-guide carre (40x40 mm)
// - Chape triangulee supportant l'axe du secteur quart de cercle (R = 165 mm, 4:1)
// - Cable interne au mat carre creux (35x35 mm) + palonnier H a 4 crochets a linguet
// ============================================================================
// MODE D'EMPLOI :
//   1. Choisir la vue dans `mode_affichage` ci-dessous :
//      - "assemblage"      : Vue 3D montee (avec simulation levee_panier_mm)
//      - "eclate"          : Vue 3D eclatee de tous les sous-ensembles
//      - "2d_toutes_toles" : Planche 2D des goussets, joues secteur et crochets
//      - "2d_goussets_chape": 2 plaques chape pivot + 2 goussets triangules (5 mm)
//      - "2d_secteur"      : 2 joues quart de cercle (R=172 mm) + semelle gorge
//      - "2d_crochets"     : 4 flancs de crochets a linguet pour palonnier (6 mm)
//   2. Export decoupe laser : F6 (Rendu) -> Fichier -> Exporter -> DXF / SVG.
// ============================================================================

mode_affichage      = "assemblage"; // <--- CHOISIR LA VUE OU LA PIECE 2D
levee_panier_mm     = 345;          // 0 = panier au fond de la cuve ; 345 = position haute
afficher_cuve_panier= true;         // En mode "assemblage" : affiche cuve + panier fantomes
ecart_eclate        = 130;          // Espacement en mode "eclate" (mm)

$fn = 72;

// ----------------------------------------------------------------------------
// 1. COTES STRUCTURELLES VERROUILLEES (en mm, Z = 0 au sol)
// ----------------------------------------------------------------------------

// A. Chassis en U & Portique vertical
largeur_libre_U     = 625;    // Passage libre autour de la cuve isolee (Ø 588 mm)
tube_chassis        = 30;     // Tube carre acier 30x30x2 mm
largeur_ext_chariot = largeur_libre_U + 2 * tube_chassis; // 685 mm
longueur_chariot    = 760;
hauteur_roulettes   = 85;
hauteur_portique    = 1460;   // Sommet des montants verticaux

// B. Double traverse haute & Fourreau-guide carre fixe (40x40x2 mm)
z_traverse_inf      = 975;    // Traverse porteuse basse
z_traverse_sup      = 1185;   // Traverse porteuse haute (entraxe 210 mm)
glissiere_ext       = 40;     // Tube carre 40x40x2 mm (int. 36 mm)
glissiere_long      = 240;    // De Z = 960 a Z = 1200 mm (encastre sur 210 mm)
z_glissiere_bas     = 960;

// C. Chape triangulee & Secteur quart de cercle (R = 165 mm, rapport 4:1)
rayon_secteur       = 165;    // Rayon primitif du secteur -> tangent en Y = 0
z_pivot_secteur     = 1545;   // Axe de pivot boulonne Ø 14 mm a Y = -165 mm
longueur_manche     = 660;    // Rapport 660 / 165 = 4:1
angle_levier        = -45 + (levee_panier_mm / 345) * 120; // -45 deg (bas) -> +75 deg (haut)

// D. Mat carre coulissant (35x35x2 mm) & Palonnier H a 4 crochets a linguet
mat_ext             = 35;     // Tube carre 35x35x2 mm (jeu 0.5 mm/face)
mat_long            = 510;    // Sommet a Z = 1140 (bas) -> 1485 mm (haut, garde 60 mm sous pivot)
z_mat_bas           = 630 + levee_panier_mm; // 630 mm en bas -> 975 mm en haut

// E. Cotes de reference cuve & panier (alignees sur Plans 1 et 3)
z_fond_cuve_int     = 292;
z_barre_panier_bas  = z_fond_cuve_int + 282; // 574 mm (axe des 2 barres fixes du panier)
ecart_barres_panier = 304;    // Carre 304 x 304 mm

// ============================================================================
// 2. MODULES 2D A PLAT (DECOUPE LASER TOLES CHAPE, SECTEUR & CROCHETS)
// ============================================================================

// 2.1 Plaques laterales de la chape de pivot + goussets triangules (tole 5 mm)
module tole_2d_goussets_chape() {
    // 2 flasques de chape (215 x 195 mm avec percage axe Ø 14.5 mm)
    for (i = [0 : 1]) {
        translate([i * 235, 0])
        difference() {
            hull() {
                square([215, 25]);
                translate([25, 175]) circle(d = 38);
                translate([190, 175]) circle(d = 38);
            }
            // Percage axe pivot Ø 14.5 mm (a 25 mm du bord avant, Z = 175 mm)
            translate([25, 175]) circle(d = 14.5);
        }
    }
    // 2 goussets triangules de renfort lateral (140 x 140 mm)
    for (i = [0 : 1]) {
        translate([480 + i * 155, 0])
        polygon([[0, 0], [140, 0], [0, 140]]);
    }
}

// 2.2 Joues laterales du secteur circulaire (tole 3 mm, R_ext = 172 mm)
module tole_2d_secteur() {
    R_ext = rayon_secteur + 7; // 172 mm (cree une gorge de 7 mm de profondeur pour le cable)
    for (i = [0 : 1]) {
        translate([i * 220, 0])
        difference() {
            intersection() {
                circle(r = R_ext);
                // Secteur angulaire de 145 degres
                polygon([[0, 0], [R_ext + 10, -20], [R_ext + 10, R_ext + 10], [-R_ext * 0.85, R_ext + 10]]);
            }
            // Evidement d'allegement central
            difference() {
                circle(r = R_ext - 32);
                circle(r = 32);
                rotate([0, 0, 45]) translate([0, -7]) square([R_ext, 14]);
                rotate([0, 0, 90]) translate([0, -7]) square([R_ext, 14]);
            }
            // Percage axe pivot Ø 14.5 mm + trou d'ancrage cable Ø 8.5 mm en pointe
            circle(d = 14.5);
            rotate([0, 0, 128]) translate([rayon_secteur - 12, 0]) circle(d = 8.5);
        }
    }
    // Semelle cintree de fond de gorge (developpe 395 x 14 mm)
    translate([0, -35]) square([PI * rayon_secteur * (138 / 180), 14]);
}

// 2.3 Flancs de crochets du palonnier H (tole inox/acier 6 mm)
module tole_2d_crochets_palonnier() {
    for (i = [0 : 3]) {
        translate([i * 65, 0])
        difference() {
            // Silhouette crochet en J venant saisir la barre Ø 10 mm par dessous
            polygon([
                [0, 0], [44, 0], [44, 24], [32, 24], [32, 12],
                [14, 12], [14, 62], [0, 62]
            ]);
            // Trou d'axe Ø 6.5 mm pour linguet de securite a ressort
            translate([7, 30]) circle(d = 6.5);
        }
    }
}

// ============================================================================
// 3. SOUS-ENSEMBLES 3D DU CHARIOT
// ============================================================================

module piece_3d_chassis_et_portique() {
    color("DimGray") {
        for (s = [-1, 1]) {
            x_lon = s * (largeur_libre_U / 2 + tube_chassis / 2) - tube_chassis / 2;
            // Deux longerons bas en U
            translate([x_lon, -longueur_chariot / 2, hauteur_roulettes])
            cube([tube_chassis, longueur_chariot, tube_chassis]);

            // Deux montants verticaux centres a Y = 0
            translate([x_lon, -tube_chassis / 2, hauteur_roulettes + tube_chassis])
            cube([tube_chassis, tube_chassis, hauteur_portique - hauteur_roulettes - tube_chassis]);

            // Deux etais diagonaux arriere (triangulation)
            hull() {
                translate([x_lon, longueur_chariot / 2 - tube_chassis, hauteur_roulettes + tube_chassis])
                cube([tube_chassis, tube_chassis, 10]);
                translate([x_lon, -tube_chassis / 2, z_traverse_sup])
                cube([tube_chassis, tube_chassis, 10]);
            }
        }
        // Traverse basse arriere (ferme le U a Y+)
        translate([-largeur_ext_chariot / 2, longueur_chariot / 2 - tube_chassis, hauteur_roulettes])
        cube([largeur_ext_chariot, tube_chassis, tube_chassis]);

        // DOUBLE traverse porteuse haute (encastre le guide sur 210 mm de hauteur)
        for (z_tr = [z_traverse_inf, z_traverse_sup]) {
            translate([-largeur_ext_chariot / 2, -tube_chassis / 2, z_tr])
            cube([largeur_ext_chariot, tube_chassis, tube_chassis]);
        }
    }
}

module piece_3d_roulettes() {
    color("Black")
    for (sx = [-1, 1], sy = [-1, 1]) {
        x_r = sx * (largeur_libre_U / 2 + tube_chassis / 2);
        y_r = sy * (longueur_chariot / 2 - 40);
        translate([x_r, y_r, 0]) {
            // Platine + fourche
            color("DimGray") translate([-18, -18, 68]) cube([36, 36, 17]);
            // Galet Ø 70 mm
            translate([0, 0, 35]) rotate([0, 90, 0]) cylinder(h = 26, d = 70, center = true);
        }
    }
}

module piece_3d_guide_et_chape_pivot() {
    // 1. Fourreau-guide carre fixe 40x40x2 mm (L = 240 mm) soude sur les 2 traverses
    color("SteelBlue") {
        translate([-glissiere_ext / 2, -glissiere_ext / 2, z_glissiere_bas])
        difference() {
            cube([glissiere_ext, glissiere_ext, glissiere_long]);
            translate([2, 2, -1]) cube([glissiere_ext - 4, glissiere_ext - 4, glissiere_long + 2]);
            // Trou goupille de verrouillage haute (au milieu du guide)
            translate([-5, glissiere_ext / 2, glissiere_long / 2])
            rotate([0, 90, 0]) cylinder(h = glissiere_ext + 10, d = 9);
        }
        // 2 goussets lateraux reliant le guide aux traverses
        for (s = [-1, 1]) {
            translate([s * (glissiere_ext / 2), -3, z_traverse_inf + tube_chassis])
            cube([25, 6, z_traverse_sup - (z_traverse_inf + tube_chassis)]);
        }
    }

    // 2. Chape superieure triangulee supportant l'axe du secteur (Y = -165, Z = 1545)
    color("DimGray") {
        // Console horizontale partant de la traverse sup (Z = 1215) vers l'avant (Y = -190)
        for (s = [-1, 1]) {
            translate([s * 18 - 3, -rayon_secteur - 25, z_traverse_sup + tube_chassis])
            cube([6, rayon_secteur + 45, z_pivot_secteur - (z_traverse_sup + tube_chassis) + 22]);

            // Jambe de force oblique reliant le montant lateral a la chape
            hull() {
                translate([s * (largeur_libre_U / 2), -12, z_traverse_sup + tube_chassis])
                cube([12, 24, 12]);
                translate([s * 18 - 3, -40, z_pivot_secteur - 20])
                cube([6, 40, 20]);
            }
        }
        // Boulon-axe de pivot Ø 14 mm traversant les deux joues de la chape
        color("Silver")
        translate([0, -rayon_secteur, z_pivot_secteur])
        rotate([0, 90, 0]) cylinder(h = 56, d = 14, center = true);
    }
}

module piece_3d_levier_secteur() {
    translate([0, -rayon_secteur, z_pivot_secteur])
    rotate([angle_levier, 0, 0]) {
        color("Firebrick") {
            // Manche arriere (660 mm vers Y+) + poignee en T
            translate([-12.5, 0, -12.5]) cube([25, longueur_manche, 25]);
            translate([-85, longueur_manche - 12, -12])
            rotate([0, 90, 0]) cylinder(h = 170, d = 24);

            // Secteur quart de cercle a gorge en U (R = 165 mm, 2 joues + semelle)
            for (s = [-1, 1]) {
                translate([s * 8.5, 0, 0])
                difference() {
                    rotate([0, 90, 0]) cylinder(h = 3, r = rayon_secteur + 7, center = true);
                    rotate([0, 90, 0]) cylinder(h = 6, r = rayon_secteur - 26, center = true);
                    translate([-5, -rayon_secteur - 15, 25]) cube([10, 2 * rayon_secteur + 30, rayon_secteur + 20]);
                    translate([-5, 0, -rayon_secteur - 15]) cube([10, rayon_secteur + 15, rayon_secteur + 20]);
                }
            }
            // Semelle interieure de la gorge (R = 165 mm)
            difference() {
                rotate([0, 90, 0]) cylinder(h = 14, r = rayon_secteur, center = true);
                rotate([0, 90, 0]) cylinder(h = 18, r = rayon_secteur - 12, center = true);
                translate([-10, -rayon_secteur - 15, 25]) cube([20, 2 * rayon_secteur + 30, rayon_secteur + 20]);
                translate([-10, 0, -rayon_secteur - 15]) cube([20, rayon_secteur + 15, rayon_secteur + 20]);
            }
            // Moyeu central + 2 rayons de renfort
            rotate([0, 90, 0]) cylinder(h = 26, d = 38, center = true);
            rotate([-45, 0, 0]) translate([-7, 0, -7]) cube([14, rayon_secteur, 14]);
            rotate([-90, 0, 0]) translate([-7, 0, -7]) cube([14, rayon_secteur, 14]);
        }
    }
}

module piece_3d_cable_et_mat_palonnier(eclate_step = 0) {
    // 1. Cable inox Ø 6 mm (tangent en Y = 0, descend A L'INTERIEUR du mat creux)
    z_ancrage_bas = z_mat_bas + 75;
    color("Gold")
    translate([0, 0, z_ancrage_bas + eclate_step * 0.8])
    cylinder(h = z_pivot_secteur - z_ancrage_bas, d = 6);

    // 2. Mat carre coulissant 35x35x2 mm (L = 510 mm) + palonnier H a 4 crochets
    translate([0, 0, z_mat_bas]) {
        color("Silver") {
            translate([-mat_ext / 2, -mat_ext / 2, 0])
            difference() {
                cube([mat_ext, mat_ext, mat_long]);
                translate([2, 2, -1]) cube([mat_ext - 4, mat_ext - 4, mat_long + 2]);
                // Trou boulon M8 d'ancrage bas du cable
                translate([-5, mat_ext / 2, 75]) rotate([0, 90, 0]) cylinder(h = mat_ext + 10, d = 8.5);
                // Trou goupille verrouillage position haute
                translate([-5, mat_ext / 2, 220]) rotate([0, 90, 0]) cylinder(h = mat_ext + 10, d = 9);
            }
            // Boulon M8 d'ancrage bas du cable
            translate([0, 0, 75]) rotate([0, 90, 0]) cylinder(h = 46, d = 8, center = true);
        }

        // Palonnier rigide en "H" (304 x 304 mm) + 4 crochets a linguet sous les barres fixes
        translate([0, 0, -eclate_step * 0.7]) {
            color("RoyalBlue") {
                // Traverse centrale selon X (L = 329 mm)
                translate([-ecart_barres_panier / 2 - 12.5, -12.5, 0])
                cube([ecart_barres_panier + 25, 25, 25]);

                // Deux longerons lateraux selon Y a X = +-152 mm (exactement au-dessus des barres)
                for (sx = [-1, 1]) {
                    translate([sx * ecart_barres_panier / 2 - 12.5, -ecart_barres_panier / 2 - 12.5, 0])
                    cube([25, ecart_barres_panier + 25, 25]);
                }
            }
            // 4 descentes verticales + crochets en J saisissant les 2 barres fixes (Z_rel = -56 mm)
            color("SteelBlue")
            for (sx = [-1, 1], sy = [-1, 1]) {
                translate([sx * ecart_barres_panier / 2, sy * (ecart_barres_panier / 2 - 18), 0]) {
                    // Tige verticale descendant jusqu'a Z_rel = -68 mm
                    translate([-10, -7, -68]) cube([20, 14, 68]);
                    // Retour horizontal sous la barre Ø 10 mm (Z_barre_rel = -56 mm)
                    translate([-10, -7, -68]) cube([sx * -34 + (sx < 0 ? 34 : 0), 14, 11]);
                    // Bec avant du crochet
                    translate([sx < 0 ? 14 : -24, -7, -68]) cube([10, 14, 22]);
                    // Linguet de securite orange articulé
                    color("DarkOrange")
                    translate([sx < 0 ? 6 : -10, -2, -52]) cube([4, 4, 22]);
                }
            }
        }
    }
}

module reference_cuve_et_panier_fantomes() {
    // Cuve isolee Ø 588 x H 607 mm
    color("RoyalBlue", 0.12)
    translate([0, 0, 35])
    difference() {
        cylinder(h = 572, d = 588);
        translate([0, 0, 255]) cylinder(h = 320, d = 470);
    }
    // Panier + 2 barres fixes soudees (suivent levee_panier_mm)
    translate([0, 0, z_fond_cuve_int + levee_panier_mm]) {
        color("Silver", 0.35)
        difference() {
            translate([0, 0, 15]) cylinder(h = 220, d = 468);
            translate([0, 0, 14]) cylinder(h = 222, d = 458);
        }
        // Les 2 barres-poignees fixes Ø 10 mm a Z_rel = 282 mm
        color("DarkGreen", 0.85)
        for (sx = [-1, 1]) {
            translate([sx * ecart_barres_panier / 2, 0, 282])
            rotate([90, 0, 0])
            cylinder(h = ecart_barres_panier + 10, d = 10, center = true);
        }
    }
}

// ============================================================================
// 4. SELECTEUR DE VUE PRINCIPAL
// ============================================================================

if (mode_affichage == "assemblage") {
    piece_3d_roulettes();
    piece_3d_chassis_et_portique();
    piece_3d_guide_et_chape_pivot();
    piece_3d_levier_secteur();
    piece_3d_cable_et_mat_palonnier(0);
    if (afficher_cuve_panier) {
        reference_cuve_et_panier_fantomes();
    }
}
else if (mode_affichage == "eclate") {
    // 1. 4 roulettes au sol
    piece_3d_roulettes();
    // 2. Chassis en U + portique souleves
    translate([0, 0, ecart_eclate * 0.8])
    piece_3d_chassis_et_portique();
    // 3. Fourreau-guide + chape pivot decales vers l'avant-haut
    translate([0, -ecart_eclate * 0.6, ecart_eclate * 1.9])
    piece_3d_guide_et_chape_pivot();
    // 4. Levier a secteur quart de cercle decale vers l'avant (Y-)
    translate([0, -ecart_eclate * 1.8, ecart_eclate * 2.5])
    piece_3d_levier_secteur();
    // 5. Cable + mat coulissant + palonnier H decales vers le bas-avant
    translate([0, 0, ecart_eclate * 0.3])
    piece_3d_cable_et_mat_palonnier(ecart_eclate);
}
else if (mode_affichage == "2d_goussets_chape") {
    tole_2d_goussets_chape();
}
else if (mode_affichage == "2d_secteur") {
    tole_2d_secteur();
}
else if (mode_affichage == "2d_crochets") {
    tole_2d_crochets_palonnier();
}
else if (mode_affichage == "2d_toutes_toles") {
    translate([0, 0])   tole_2d_goussets_chape();
    translate([0, 230]) tole_2d_secteur();
    translate([460, 230]) tole_2d_crochets_palonnier();
}
