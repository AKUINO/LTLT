// ============================================================================
// MODULE 6B (v3) : PANIER A SACHETS 250 ML EN FIL INOX 304 SOUDE
// Correction :
//   - Alignement exact en hauteur (z = 55 mm et z = 115 mm) entre les
//     cerclages peripheriques et les tiges horizontales traversantes.
// ============================================================================

$fn = 64;

// ----------------------------------------------------------------------------
// 1. PARAMETRES CONFIGURABLES
// ----------------------------------------------------------------------------
mode_cuve           = "senegal";   // "senegal" (42 sachets) ou "europe" (15 sachets)
mode_affichage      = "assemblage"; // "assemblage", "dans_cuve", "eclate"
afficher_sachets    = true;        // true = visualise les sachets 250 mL en place
afficher_couvercles = true;        // true = affiche les 2 demi-couvercles isoles

// ----------------------------------------------------------------------------
// 2. COTES AUTOMATIQUES SELON LA CUVE
// ----------------------------------------------------------------------------
cuve_diam_int    = (mode_cuve == "senegal") ? 385 : 350;
cuve_hauteur     = (mode_cuve == "senegal") ? 420 : 295;
plots_hauteur    = (mode_cuve == "senegal") ? 28  : 18;

panier_diam      = (mode_cuve == "senegal") ? 364 : 330; // Jeu radial 10 a 10,5 mm
fil_structure_d  = 6; // Fil plein Inox 304 Ø 6 mm (cercles, montants, poignee centrale)
fil_grille_d     = 4; // Fil plein Inox 304 Ø 4 mm (cloisons fentes, fond, grille haute)

nb_niveaux       = (mode_cuve == "senegal") ? 2 : 1;
h_panier_etage   = 162;        // Sachet debout H=142 mm -> 2 niveaux = 324 mm (< 370 mm utile)
z_cloisons       = [55, 115];  // Hauteurs communes aux cerclages ET aux tiges horizontales
pas_fente        = 35;         // Pas entre cloisons (sachet ep. ~28 mm + 7 mm circulation eau)
h_arceau_poignee = (mode_cuve == "senegal") ? 450 : 335; // Emerge au-dessus des couvercles

// Ecartement des deux montants centraux : aligne sur les cloisons y = +-17,5 mm
ecart_arceau     = pas_fente; // 35 mm d'entraxe
ecart_eclate     = (mode_affichage == "eclate") ? 105 : 0;

// ----------------------------------------------------------------------------
// 3. MODULES ELEMENTAIRES DU RATELIER INOX
// ----------------------------------------------------------------------------

module anneau_fil(diam_axe, d_fil) {
    rotate_extrude()
    translate([diam_axe/2, 0, 0])
    circle(d = d_fil);
}

// Fond simplifie : 9 barreaux paralleles perpendiculaires aux sachets + 1 traverse
module grille_fond_simplifiee(diam_ext, d_fil) {
    r_int = diam_ext/2 - fil_structure_d/2;
    pas_fond = (mode_cuve == "senegal") ? 36 : 32;
    
    // 9 barreaux paralleles selon Y (chaque sachet de 105 mm repose sur 3 barreaux)
    for (i = [-4 : 4]) {
        x_pos = i * pas_fond;
        if (abs(x_pos) < r_int - 10) {
            corde = 2 * sqrt(pow(r_int, 2) - pow(x_pos, 2));
            translate([x_pos, 0, fil_structure_d/2 + d_fil*0.5])
            rotate([90, 0, 0])
            cylinder(h = corde, d = d_fil, center = true);
        }
    }
    // 1 seule traverse centrale selon X soudee dessous
    translate([0, 0, d_fil/2])
    rotate([0, 90, 0])
    cylinder(h = 2 * r_int, d = d_fil, center = true);
}

// Cloisons paralleles maintenant chaque sachet debout sur la tranche (pas 35 mm)
module cloisons_fentes_sachets(diam_ext, d_fil) {
    r_int = diam_ext/2 - fil_structure_d/2;
    n_demi_cloisons = (mode_cuve == "senegal") ? 4 : 3;
    
    for (k = [0 : n_demi_cloisons]) {
        for (s = [-1, 1]) {
            y_sep = s * (pas_fente/2 + k * pas_fente);
            if (abs(y_sep) < r_int - 12) {
                corde = 2 * sqrt(pow(r_int, 2) - pow(y_sep, 2));
                // 2 fils horizontaux par cloison aux memes hauteurs que les cerclages
                for (z_fil = z_cloisons) {
                    translate([0, y_sep, z_fil])
                    rotate([0, 90, 0])
                    cylinder(h = corde, d = d_fil, center = true);
                }
            }
        }
    }
}

// Arceau central de prehension (monte a z=450 mm dans l'axe des cloisons y = +-17,5 mm)
module arceau_poignee_centrale(h_tot, largeur_axe) {
    largeur_poignee = 110;
    for (s = [-1, 1]) {
        translate([0, s * largeur_axe/2, 4])
        cylinder(h = h_tot - 18, d = fil_structure_d);
        
        hull() {
            translate([0, s * largeur_axe/2, h_tot - 14]) sphere(d = fil_structure_d);
            translate([0, s * largeur_poignee/2, h_tot]) sphere(d = fil_structure_d);
        }
    }
    translate([0, -largeur_poignee/2, h_tot])
    rotate([-90, 0, 0])
    cylinder(h = largeur_poignee, d = fil_structure_d);
}

// Panier-ratelier unitaire (niveau 0 avec grand arceau, niveau 1 empilable)
module panier_sachets_unitaire(avec_grand_arceau = true) {
    color("SteelBlue") {
        // 1. Cerclage bas (z = 3 mm) + fond simplifie a 9 barreaux
        translate([0, 0, 3]) anneau_fil(panier_diam - fil_structure_d, fil_structure_d);
        grille_fond_simplifiee(panier_diam, fil_grille_d);
        
        // 2. Cerclages median et haut (alignes sur z_cloisons = [55, 115])
        for (z_c = z_cloisons) {
            translate([0, 0, z_c]) anneau_fil(panier_diam - fil_structure_d, fil_structure_d);
        }
        
        // 3. Cloisons paralleles au pas de 35 mm (soudees sur les cerclages)
        cloisons_fentes_sachets(panier_diam, fil_grille_d);
        
        // 4. 4 montants verticaux peripheriques (definissent la hauteur d'empilage 162 mm)
        for (a = [0 : 90 : 270]) {
            rotate([0, 0, a])
            translate([panier_diam/2 - fil_structure_d/2, 0, 0])
            cylinder(h = h_panier_etage, d = fil_structure_d);
        }
        
        // 5. Arceau central de prehension (sur le panier de base ; traverse le 2e panier)
        if (avec_grand_arceau) {
            arceau_poignee_centrale(h_arceau_poignee, ecart_arceau);
        }
    }
}

// Grille superieure anti-flottaison (coulisse sur l'arceau central + 1 goupille inox)
module grille_anti_flottaison(diam_ext) {
    d_grille = diam_ext - 16;
    color("DarkOrange") {
        anneau_fil(d_grille, 5);
        // 7 barreaux paralleles de blocage
        r_g = d_grille/2;
        for (i = [-3 : 3]) {
            x_pos = i * 42;
            if (abs(x_pos) < r_g - 10) {
                corde = 2 * sqrt(pow(r_g, 2) - pow(x_pos, 2));
                translate([x_pos, 0, 0])
                rotate([90, 0, 0])
                cylinder(h = corde, d = fil_grille_d, center = true);
            }
        }
        // 2 douilles de guidage coulissant sur les montants centraux (y = +-17,5 mm)
        for (s = [-1, 1]) {
            translate([0, s * ecart_arceau/2, -2])
            difference() {
                cylinder(h = 18, d = 14);
                translate([0, 0, -1]) cylinder(h = 20, d = fil_structure_d + 1.2);
            }
        }
        // Goupille inox unique traversant les 2 montants centraux au-dessus des douilles
        translate([0, -(ecart_arceau/2 + 16), 12])
        rotate([-90, 0, 0])
        cylinder(h = ecart_arceau + 32, d = 4);
    }
}

// ----------------------------------------------------------------------------
// 4. REPRESENTATION DES SACHETS 250 ML EN PLACE (21 PAR NIVEAU AU SENEGAL)
// ----------------------------------------------------------------------------

module sachets_en_place() {
    if (afficher_sachets) {
        R_util = panier_diam/2 - 8;
        n_fentes_demi = (mode_cuve == "senegal") ? 4 : 3;
        
        color("White", 0.85)
        for (k = [-n_fentes_demi : n_fentes_demi]) {
            y_fente = k * pas_fente;
            y_bord = abs(y_fente) + 14;
            if (y_bord < R_util) {
                corde = 2 * sqrt(pow(R_util, 2) - pow(y_bord, 2));
                n_sach = floor((corde + 4) / 107); // Sachets de 103 mm + 4 mm jeu eau
                if (n_sach > 0) {
                    x_start = -((n_sach - 1) * 107) / 2;
                    for (m = [0 : n_sach - 1]) {
                        translate([x_start + m * 107, y_fente, 7])
                        scale([1, 0.25, 1])
                        cylinder(h = 142, d = 102);
                    }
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
    h_eau = plots_hauteur + 2 + (nb_niveaux - 1) * h_panier_etage + 166;
    color("DeepSkyBlue", 0.20)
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
module ensemble_panier_sachets() {
    for (n = [0 : nb_niveaux - 1]) {
        translate([0, 0, n * (h_panier_etage + ecart_eclate)]) {
            panier_sachets_unitaire(avec_grand_arceau = (n == 0));
            sachets_en_place();
        }
    }
    z_grille = (nb_niveaux - 1) * (h_panier_etage + ecart_eclate) + 152 + ecart_eclate * 0.55;
    translate([0, 0, z_grille])
    grille_anti_flottaison(panier_diam);
}

if (mode_affichage == "dans_cuve") {
    environnement_cuve();
    translate([0, 0, plots_hauteur + 2])
    ensemble_panier_sachets();
} else {
    ensemble_panier_sachets();
}