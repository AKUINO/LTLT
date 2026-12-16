// ============================================================================
// MODULE 6A (v4) : PANIER A BOUTEILLES INOX 304 (10 BOUTEILLES Ø 90 x 255 MM)
// Geometrie optimisee sans elargir le panier (Ø ext. 364 mm dans cuve 385 mm) :
//   - Arrangement 2 bouteilles centrales + 8 en couronne = 10 bouteilles (10 L)
//   - Jeu garanti de 1,0 a 13,5 mm entre chaque bouteille et la paroi
//   - Arceau central passant entre les 2 bouteilles centrales (z = 450 mm)
//   - Triple cerclage exterieur + fond simplifie a 7 barreaux (21 soudures)
// ============================================================================

$fn = 64;

// ----------------------------------------------------------------------------
// 1. PARAMETRES CONFIGURABLES
// ----------------------------------------------------------------------------
mode_cuve              = "senegal";      // "senegal" (10 bout. 1L) ou "europe" (8 bout. 1L)
format_bouteille       = "bouteille_1L"; // "bouteille_1L" (90x255) ou "bouteille_500ml" (72x175)
mode_affichage         = "assemblage";    // "assemblage", "dans_cuve", "eclate"
afficher_bouteilles    = true;           // true = visualise les 10 bouteilles en place
afficher_couvercles    = true;           // true = affiche les 2 demi-couvercles isoles

// ----------------------------------------------------------------------------
// 2. COTES AUTOMATIQUES SELON CUVE & FORMAT DE BOUTEILLE
// ----------------------------------------------------------------------------
cuve_diam_int    = (mode_cuve == "senegal") ? 385 : 350;
cuve_hauteur     = (mode_cuve == "senegal") ? 420 : 295;
plots_hauteur    = (mode_cuve == "senegal") ? 28  : 18;

panier_diam      = (mode_cuve == "senegal") ? 364 : 330; // Cotes d'origine conservees
fil_structure_d  = 6; // Fil plein Inox 304 Ø 6 mm (cercles, montants, arceau poignee)
fil_grille_d     = 4; // Fil plein Inox 304 Ø 4 mm (barreaux fond, berceau centre, rayons)

d_bouteille      = (format_bouteille == "bouteille_1L") ? 90  : 72;
h_bouteille      = (format_bouteille == "bouteille_1L") ? 255 : 175;
nb_niveaux       = (format_bouteille == "bouteille_500ml" && mode_cuve == "senegal") ? 2 : 1;

z_cercle_1       = 3;
z_cercle_2       = (nb_niveaux == 2) ? 75  : 95;
z_cercle_3       = (nb_niveaux == 2) ? 140 : 180;
h_panier_etage   = (nb_niveaux == 2) ? 182 : (z_cercle_3 + 8);
h_arceau_poignee = (mode_cuve == "senegal") ? 450 : 335;

// Angles exacts des 8 bouteilles exterieures (Senegal 1L : 2 centre + 8 couronne = 10)
angles_ext_10    = [23.28, 67.76, 112.24, 156.72, -156.72, -112.24, -67.76, -23.28];
r_ext_10         = 131.0; // Affleure l'interieur du panier Ø 364 mm (364/2 - 6 - 45 = 131)
x_centre_pair    = 45.5;  // Demi-entraxe des 2 bouteilles centrales (91 mm d'entraxe)

// Ecartement des montants verticaux de l'arceau central
ecart_arceau     = (mode_cuve == "senegal" && format_bouteille == "bouteille_1L") ? 104 : 80;
ecart_eclate     = (mode_affichage == "eclate") ? 110 : 0;

// ----------------------------------------------------------------------------
// 3. MODULES ELEMENTAIRES DU PANIER INOX
// ----------------------------------------------------------------------------

module anneau_fil(diam_axe, d_fil) {
    rotate_extrude()
    translate([diam_axe/2, 0, 0])
    circle(d = d_fil);
}

// Fond simplifie : 7 barreaux paralleles + 1 traverse centrale (21 soudures)
module grille_fond_7_barreaux(diam_ext, d_fil) {
    r_int = diam_ext/2 - fil_structure_d/2;
    pas = (mode_cuve == "senegal") ? 45 : 40;
    
    for (i = [-3 : 3]) {
        y_pos = i * pas;
        if (abs(y_pos) < r_int - 8) {
            corde = 2 * sqrt(pow(r_int, 2) - pow(y_pos, 2));
            translate([0, y_pos, fil_structure_d/2 + d_fil*0.5])
            rotate([0, 90, 0])
            cylinder(h = corde, d = d_fil, center = true);
        }
    }
    translate([0, 0, d_fil/2])
    rotate([90, 0, 0])
    cylinder(h = 2 * r_int, d = d_fil, center = true);
}

// Berceau central et rayons anti-glissement soudes aux cerclages 2 et 3
module maintien_interne_centre(d_fil) {
    if (format_bouteille == "bouteille_1L" && mode_cuve == "senegal") {
        // Double anneau central (en 8) maintenant les 2 bouteilles du milieu
        for (s = [-1, 1]) {
            translate([s * x_centre_pair, 0, 0])
            anneau_fil(95, d_fil);
        }
        // 2 rayons horizontaux (a 0 et 180 deg) dans les grands intervalles de 13,5 mm
        for (s = [-1, 1]) {
            translate([s * (x_centre_pair + 47.5), 0, 0])
            rotate([0, s > 0 ? 90 : -90, 0])
            cylinder(h = panier_diam/2 - (x_centre_pair + 47.5) - fil_structure_d/2, d = d_fil);
        }
        // 2 rayons verticaux (a 90 et 270 deg) reliant les montants d'arceau au cerclage
        for (s = [-1, 1]) {
            translate([0, s * (ecart_arceau/2), 0])
            rotate([s > 0 ? -90 : 90, 0, 0])
            cylinder(h = panier_diam/2 - ecart_arceau/2 - fil_structure_d/2, d = d_fil);
        }
    }
    else if (format_bouteille == "bouteille_1L") {
        // Europe (cuve 350 mm) : 1 bouteille centrale + 7 en couronne = 8 bouteilles
        anneau_fil(98, d_fil);
        for (i = [0 : 6]) {
            ang = (90 - 180/7) + (i + 0.5) * (360 / 7);
            rotate([0, 0, ang])
            translate([49, 0, 0]) rotate([0, 90, 0])
            cylinder(h = panier_diam/2 - 52, d = d_fil);
        }
    }
    else {
        // Bouteilles 500 mL : 1 bouteille centrale + 6 + 6 = 13 bouteilles/niveau
        anneau_fil(80, d_fil);
        for (i = [0 : 5]) {
            ang = 60 + (i + 0.5) * 60;
            rotate([0, 0, ang])
            translate([40, 0, 0]) rotate([0, 90, 0])
            cylinder(h = panier_diam/2 - 43, d = d_fil);
        }
    }
}

// Arceau central de prehension (remonte a hauteur du col du bidon)
module arceau_poignee_centrale(h_tot, largeur_axe) {
    largeur_poignee = 120;
    for (s = [-1, 1]) {
        translate([0, s * largeur_axe/2, z_cercle_2])
        cylinder(h = h_tot - z_cercle_2 - 14, d = fil_structure_d);
        
        hull() {
            translate([0, s * largeur_axe/2, h_tot - 14]) sphere(d = fil_structure_d);
            translate([0, s * largeur_poignee/2, h_tot]) sphere(d = fil_structure_d);
        }
    }
    translate([0, -largeur_poignee/2, h_tot])
    rotate([-90, 0, 0])
    cylinder(h = largeur_poignee, d = fil_structure_d);
}

// Panier unitaire complet avec 3 cerclages exterieurs et 4 montants verticaux
module panier_bouteilles_unitaire(avec_grand_arceau = true) {
    color("SteelBlue") {
        // 1. Cerclage bas + fond a 7 barreaux paralleles
        translate([0, 0, z_cercle_1]) anneau_fil(panier_diam - fil_structure_d, fil_structure_d);
        grille_fond_7_barreaux(panier_diam, fil_grille_d);
        
        // 2. Cerclage median + berceau central et rayons
        translate([0, 0, z_cercle_2]) {
            anneau_fil(panier_diam - fil_structure_d, fil_structure_d);
            maintien_interne_centre(fil_grille_d);
        }
        
        // 3. Cerclage superieur anti-glissement + berceau central et rayons
        translate([0, 0, z_cercle_3]) {
            anneau_fil(panier_diam - fil_structure_d, fil_structure_d);
            maintien_interne_centre(fil_grille_d);
        }
        
        // 4. 4 montants verticaux peripheriques reliant les 3 cerclages
        for (a = [0 : 90 : 270]) {
            rotate([0, 0, a])
            translate([panier_diam/2 - fil_structure_d/2, 0, 0])
            cylinder(h = h_panier_etage, d = fil_structure_d);
        }
        
        // 5. Arceau central de prehension
        if (avec_grand_arceau) {
            arceau_poignee_centrale(h_arceau_poignee, ecart_arceau);
        }
    }
}

// ----------------------------------------------------------------------------
// 4. REPRESENTATION DES BOUTEILLES EN PLACE (VERIFICATION SANS COLLISION)
// ----------------------------------------------------------------------------

module dessin_bouteille(d_corps, h_tot) {
    h_corps  = h_tot * 0.68;
    h_epaule = h_tot * 0.19;
    h_col    = h_tot * 0.13;
    d_col    = d_corps * 0.39;
    
    color("Honeydew", 0.76) {
        cylinder(h = h_corps, d = d_corps);
        translate([0, 0, h_corps]) cylinder(h = h_epaule, d1 = d_corps, d2 = d_col);
        translate([0, 0, h_corps + h_epaule]) cylinder(h = h_col, d = d_col);
    }
    color("DarkOrange")
    translate([0, 0, h_tot - 4]) cylinder(h = 8, d = d_col + 3);
}

module bouteilles_en_place() {
    if (afficher_bouteilles) {
        translate([0, 0, 7]) {
            if (format_bouteille == "bouteille_1L" && mode_cuve == "senegal") {
                // 2 bouteilles centrales cote a cote
                for (s = [-1, 1]) {
                    translate([s * x_centre_pair, 0, 0])
                    dessin_bouteille(d_bouteille, h_bouteille);
                }
                // 8 bouteilles en couronne peripherique = 10 bouteilles au total
                for (ang = angles_ext_10) {
                    rotate([0, 0, ang])
                    translate([r_ext_10, 0, 0])
                    dessin_bouteille(d_bouteille, h_bouteille);
                }
            }
            else if (format_bouteille == "bouteille_1L") {
                // Europe : 1 bouteille centrale + 7 en couronne = 8 bouteilles
                dessin_bouteille(d_bouteille, h_bouteille);
                for (i = [0 : 6]) {
                    rotate([0, 0, (90 - 180/7) + i * (360 / 7)])
                    translate([114, 0, 0])
                    dessin_bouteille(d_bouteille, h_bouteille);
                }
            }
            else {
                // Bouteilles 500 mL : 1 + 6 + 6 = 13 bouteilles/niveau (26 sur 2 niveaux)
                dessin_bouteille(d_bouteille, h_bouteille);
                r_int = (mode_cuve == "senegal") ? 78 : 74;
                r_ext = (mode_cuve == "senegal") ? 137 : 122;
                for (i = [0 : 5]) {
                    rotate([0, 0, 60 + i * 60]) translate([r_int, 0, 0]) dessin_bouteille(d_bouteille, h_bouteille);
                    rotate([0, 0, 90 + i * 60]) translate([r_ext, 0, 0]) dessin_bouteille(d_bouteille, h_bouteille);
                }
            }
        }
    }
}

// ----------------------------------------------------------------------------
// 5. ENVIRONNEMENT DE REFERENCE (CUVE, EAU & DEMI-COUVERCLES ISOLES)
// ----------------------------------------------------------------------------

module environnement_cuve() {
    color("RoyalBlue", 0.16)
    difference() {
        cylinder(h = cuve_hauteur, d = cuve_diam_int + 4);
        translate([0, 0, 2]) cylinder(h = cuve_hauteur + 2, d = cuve_diam_int);
    }
    color("DimGray")
    for (a = [0 : 90 : 270]) {
        rotate([0, 0, a]) translate([105, -15, 2]) cube([30, 30, plots_hauteur]);
    }
    h_eau = plots_hauteur + 7 + nb_niveaux * h_bouteille - 25;
    color("DeepSkyBlue", 0.18)
    translate([0, 0, 2])
    cylinder(h = min(h_eau, cuve_hauteur - 15), d = cuve_diam_int - 1);
    
    if (afficher_couvercles) {
        for (cote = [-1, 1]) {
            color("LightSteelBlue", 0.55)
            translate([0, 0, cuve_hauteur])
            difference() {
                cylinder(h = 20, d = cuve_diam_int + 8);
                translate([0, 0, -1]) cylinder(h = 22, d = 206);
                translate([cote < 0 ? 0 : -400, -400, -1]) cube([400, 800, 24]);
            }
        }
    }
}

// ----------------------------------------------------------------------------
// 6. RENDU FINAL
// ----------------------------------------------------------------------------
module ensemble_panier_bouteilles() {
    for (n = [0 : nb_niveaux - 1]) {
        translate([0, 0, n * (h_panier_etage + ecart_eclate)]) {
            panier_bouteilles_unitaire(avec_grand_arceau = (n == 0));
            bouteilles_en_place();
        }
    }
}

if (mode_affichage == "dans_cuve") {
    environnement_cuve();
    translate([0, 0, plots_hauteur + 2])
    ensemble_panier_bouteilles();
} else {
    ensemble_panier_bouteilles();
}