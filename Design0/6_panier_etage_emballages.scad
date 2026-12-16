// ============================================================================
// MODULE 6A : PANIER A BOUTEILLES EN FIL INOX SOUDE (SANS DECOUPE LASER)
// - Compatible Cuve Senegal (Ø int. 385 mm x H 420 mm, plots 28 mm)
//   et Cuve Europe (Ø int. 350 mm x H 295 mm, grille 18 mm)
// - Poignees laterales basses restant sous les demi-couvercles isoles
// - Option 2 demi-paniers empilables pour bouteilles 500 mL (30 bout. = 15 L)
// ============================================================================

$fn = 48;

// ----------------------------------------------------------------------------
// 1. PARAMETRES CONFIGURABLES
// ----------------------------------------------------------------------------
mode_cuve           = "senegal";        // "senegal" ou "europe"
format_bouteille    = "bouteille_1L"; // "bouteille_1L" ou "bouteille_500ml"
mode_affichage      = "assemblage";      // "assemblage", "dans_cuve", "eclate"
afficher_bouteilles = true;             // true = visualise les bouteilles en place

// ----------------------------------------------------------------------------
// 2. COTES AUTOMATIQUES SELON CUVE & FORMAT DE BOUTEILLE
// ----------------------------------------------------------------------------
cuve_diam_int   = (mode_cuve == "senegal") ? 385 : 350;
cuve_hauteur    = (mode_cuve == "senegal") ? 420 : 295;
plots_hauteur   = (mode_cuve == "senegal") ? 28  : 18;

panier_diam     = (mode_cuve == "senegal") ? 360 : 328; // Jeu radial 11 a 12.5 mm
hauteur_utile   = cuve_hauteur - plots_hauteur - 12;    // S'arrete 12 mm sous le bord de cuve

nb_niveaux      = (format_bouteille == "bouteille_500ml" && mode_cuve == "senegal") ? 2 : 1;
h_panier        = (nb_niveaux == 2) ? 182 : min(275, hauteur_utile);
z_grille_guide  = (nb_niveaux == 2) ? 118 : 165;

fil_structure_d = 6; // Fil inox Ø 6 mm pour cercles principaux et poignees
fil_grille_d    = 4; // Fil inox Ø 4 mm pour fond et separateurs anti-choc
ecart_eclate    = (mode_affichage == "eclate") ? 90 : 0;

// ----------------------------------------------------------------------------
// 3. MODULES DU PANIER FILAIRE
// ----------------------------------------------------------------------------

// Anneau en fil inox cintré
module anneau_fil(diam, d_fil) {
    rotate_extrude()
    translate([diam/2 - d_fil/2, 0, 0])
    circle(d = d_fil);
}

// Grille de fond en fils croises (laisse > 75 % de passage libre a l'eau)
module grille_fond_fils(diam, d_fil, pas = 24) {
    intersection() {
        cylinder(h = d_fil * 2, d = diam - fil_structure_d, center = true);
        union() {
            for (x = [-diam/2 : pas : diam/2]) {
                translate([x, 0, 0]) rotate([90, 0, 0])
                cylinder(h = diam, d = d_fil, center = true);
            }
            for (y = [-diam/2 : pas : diam/2]) {
                translate([0, y, d_fil * 0.7]) rotate([0, 90, 0])
                cylinder(h = diam, d = d_fil, center = true);
            }
        }
    }
}

// Guide anti-entrechoquement a mi-hauteur (maintient chaque bouteille ecartee)
module separateur_bouteilles(diam, d_fil) {
    if (format_bouteille == "bouteille_1L") {
        n_b = (mode_cuve == "senegal") ? 9 : 7;
        // Anneau central delimitant la cheminee d'eau libre (Ø 75 mm)
        anneau_fil(75, d_fil);
        // Barreaux radiaux entre chaque bouteille
        for (i = [0 : n_b - 1]) {
            rotate([0, 0, (i + 0.5) * (360 / n_b)])
            translate([37.5, 0, 0]) rotate([0, 90, 0])
            cylinder(h = diam/2 - 40, d = d_fil);
        }
    } else {
        // Bouteilles 500 mL : 2 couronnes concentriques + cheminee centrale Ø 56 mm
        n_ext = (mode_cuve == "senegal") ? 11 : 9;
        n_int = (mode_cuve == "senegal") ? 4  : 3;
        anneau_fil(56, d_fil);
        anneau_fil((mode_cuve == "senegal") ? 204 : 172, d_fil);
        for (i = [0 : n_ext - 1]) {
            rotate([0, 0, (i + 0.5) * (360 / n_ext)])
            translate([(mode_cuve == "senegal") ? 102 : 86, 0, 0]) rotate([0, 90, 0])
            cylinder(h = diam/2 - ((mode_cuve == "senegal") ? 105 : 89), d = d_fil);
        }
        for (i = [0 : n_int - 1]) {
            rotate([0, 0, (i + 0.5) * (360 / n_int)])
            translate([28, 0, 0]) rotate([0, 90, 0])
            cylinder(h = ((mode_cuve == "senegal") ? 74 : 58), d = d_fil);
        }
    }
}

// Un panier a bouteilles unitaire complet
module panier_bouteilles_unitaire(avec_grandes_anses = true) {
    h_anse = avec_grandes_anses ? h_panier : h_panier;
    
    color("SteelBlue") {
        // 1. Cercle de base + grille de fond
        translate([0, 0, fil_structure_d/2]) anneau_fil(panier_diam, fil_structure_d);
        translate([0, 0, fil_grille_d/2]) grille_fond_fils(panier_diam, fil_grille_d, 24);
        
        // 2. Cercle de guide anti-choc + separateurs a mi-hauteur
        translate([0, 0, z_grille_guide]) {
            anneau_fil(panier_diam, fil_structure_d);
            separateur_bouteilles(panier_diam, fil_grille_d);
        }
        
        // 3. Deux montants simples a 90 degres (maintien structural)
        for (a = [90, 270]) {
            rotate([0, 0, a])
            translate([panier_diam/2 - fil_structure_d/2, 0, 0])
            cylinder(h = z_grille_guide + 4, d = fil_structure_d);
        }
        
        // 4. Deux montants-poignees lateraux a 0 et 180 degres
        for (a = [0, 180]) {
            rotate([0, 0, a]) {
                translate([panier_diam/2 - fil_structure_d/2, -28, 0])
                cylinder(h = h_anse, d = fil_structure_d);
                translate([panier_diam/2 - fil_structure_d/2, 28, 0])
                cylinder(h = h_anse, d = fil_structure_d);
                // Barre horizontale de prise en main (rabattue vers l'interieur de 14 mm)
                translate([panier_diam/2 - 14, -28, h_anse])
                rotate([-90, 0, 0])
                cylinder(h = 56, d = fil_structure_d);
                // Retours obliques de la poignee
                for (y_p = [-28, 28]) {
                    hull() {
                        translate([panier_diam/2 - fil_structure_d/2, y_p, h_anse - 12]) sphere(d = fil_structure_d);
                        translate([panier_diam/2 - 14, y_p, h_anse]) sphere(d = fil_structure_d);
                    }
                }
            }
        }
    }
}

// Representation des bouteilles verre en place
module bouteilles_en_place() {
    if (afficher_bouteilles) {
        if (format_bouteille == "bouteille_1L") {
            n_b = (mode_cuve == "senegal") ? 9 : 7;
            r_b = (mode_cuve == "senegal") ? 131 : 114;
            for (i = [0 : n_b - 1]) {
                rotate([0, 0, i * (360 / n_b)])
                translate([r_b, 0, 6]) {
                    color("Honeydew", 0.72) {
                        cylinder(h = 175, d = 86);
                        translate([0, 0, 175]) cylinder(h = 45, d1 = 86, d2 = 34);
                        translate([0, 0, 220]) cylinder(h = 28, d = 34);
                    }
                    color("DarkOrange") translate([0, 0, 244]) cylinder(h = 9, d = 37);
                }
            }
        } else {
            n_ext = (mode_cuve == "senegal") ? 11 : 9;
            r_ext = (mode_cuve == "senegal") ? 139 : 122;
            n_int = (mode_cuve == "senegal") ? 4  : 3;
            r_int = (mode_cuve == "senegal") ? 65  : 57;
            for (i = [0 : n_ext - 1]) {
                rotate([0, 0, i * (360 / n_ext)])
                translate([r_ext, 0, 6]) {
                    color("Honeydew", 0.72) {
                        cylinder(h = 115, d = 72);
                        translate([0, 0, 115]) cylinder(h = 32, d1 = 72, d2 = 30);
                        translate([0, 0, 147]) cylinder(h = 22, d = 30);
                    }
                    color("DarkOrange") translate([0, 0, 165]) cylinder(h = 8, d = 33);
                }
            }
            for (i = [0 : n_int - 1]) {
                rotate([0, 0, i * (360 / n_int)])
                translate([r_int, 0, 6]) {
                    color("Honeydew", 0.72) {
                        cylinder(h = 115, d = 72);
                        translate([0, 0, 115]) cylinder(h = 32, d1 = 72, d2 = 30);
                        translate([0, 0, 147]) cylinder(h = 22, d = 30);
                    }
                    color("DarkOrange") translate([0, 0, 165]) cylinder(h = 8, d = 33);
                }
            }
        }
    }
}

// ----------------------------------------------------------------------------
// 4. ASSEMBLAGE & RENDU
// ----------------------------------------------------------------------------
module ensemble_panier_bouteilles() {
    for (n = [0 : nb_niveaux - 1]) {
        translate([0, 0, n * (h_panier + ecart_eclate)]) {
            panier_bouteilles_unitaire();
            bouteilles_en_place();
        }
    }
}

module cuve_reference() {
    color("RoyalBlue", 0.16)
    difference() {
        cylinder(h = cuve_hauteur, d = cuve_diam_int + 4);
        translate([0, 0, 2]) cylinder(h = cuve_hauteur + 2, d = cuve_diam_int);
    }
    color("DimGray")
    for (a = [0 : 90 : 270]) {
        rotate([0, 0, a]) translate([105, -15, 2]) cube([30, 30, plots_hauteur]);
    }
    color("DeepSkyBlue", 0.2)
    translate([0, 0, 2])
    cylinder(h = plots_hauteur + nb_niveaux * h_panier + 5, d = cuve_diam_int - 1);
}

if (mode_affichage == "dans_cuve") {
    cuve_reference();
    translate([0, 0, plots_hauteur + 2]) ensemble_panier_bouteilles();
} else {
    ensemble_panier_bouteilles();
}