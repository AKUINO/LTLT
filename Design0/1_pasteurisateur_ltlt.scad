// ============================================================================
// Architecture matérielle : Pasteurisateur bain-marie isolé LTLT (20 L)
// Conception initiale & paternité : Christophe Dupriez — AKUINO (https://www.akuino.net)
// Licence matérielle : CERN-OHL-S v2 (CERN Open Hardware Licence - Strongly Reciprocal)
// Documentation & guides : CC BY-SA 4.0 (Creative Commons Attribution - Partage à l'Identique)
//
// AVIS DE MARQUE : « AKUINO » est une marque protégée. La présente
// licence autorise la fabrication, la modification et la vente de l'équipement sous réserve
// de publier toute modification sous la même licence, mais N'ACCORDE PAS le droit d'utiliser
// les noms, logos ou labels de conformité « AKUINO » sans accord écrit préalable.
// ============================================================================

// ============================================================================
// MODULE 1 : PASTEURISATEUR LTLT 20L POLYVALENT (BIDON ALU/INOX & SEAU PP)
// ============================================================================
// Compatibilite verrouillee :
//   - Bidon laitier standard 20L/25L (corps Ø 300 mm, anses Ø 355 mm, col Ø 200 mm)
//   - Seau alimentaire PP 20L (Ø 330 x H 330 mm) + chapeau alu Ø 370 / col Ø 200 mm
// Tuyauterie gravitaire large : 1" (Ø 25 mm int. silicone 95°C)
//
// MODES D'AFFICHAGE (`mode_affichage`) :
//   "assemblage"         : Vue montee (regler `coupe_enveloppes` et `type_recipient`)
//   "eclate"             : Vue 3D eclatee de toutes les pieces
//   "2d_toutes_toles"    : Planche complete 2D pour export DXF / SVG (F6 -> Exporter)
//   "2d_parevent"        : Virole pare-vent developpee + encoche rechaud
//   "2d_cuve_virole"     : Virole cuve bain-marie developpee + percage bas 1"
//   "2d_cuve_fond"       : Disque fond de cuve (Ø 389 mm)
//   "2d_cheminee"        : Virole cheminee developpee + percage bas
//   "2d_demi_couvercles" : 4 toles inox des demi-couvercles sandwichs
//   "2d_ame_couvercles"  : 2 ames isolantes (18 mm, retrait radial 3 mm)
//   "2d_pattes_plots"    : Pattes-entretoises, plots fond, brides tube, pieds
// ============================================================================

mode_affichage   = "eclate"; // <--- CHOISIR LA VUE OU PIECE A EXPORTER
coupe_enveloppes = true;         // true = coupe les parois en mode "assemblage"
type_recipient   = "bidon_lait"; // "bidon_lait", "seau_pp", ou "vide"
masse_lait_kg    = 18;           // 10 a 20 kg
ecart_eclate     = 140;          // Espacement en mode "eclate" (mm)

$fn = 96;

// ----------------------------------------------------------------------------
// 1. COTES VERROUILLEES (en mm)
// ----------------------------------------------------------------------------
// A. Trepied & Pare-vent
hauteur_trepied      = 185;
parevent_hauteur     = 150;
parevent_diam        = 438;
parevent_ep          = 2.0;
parevent_diam_neutre = parevent_diam - parevent_ep;
ouverture_rechaud_l  = 270;
ouverture_rechaud_h  = 115;

// B. Cuve Bain-Marie (compatibilite Ø 370 mm chapeau seau PP & Ø 355 mm anses bidon)
cuve_diam_int        = 385;
cuve_ep              = 2.0;
cuve_diam_ext        = cuve_diam_int + 2*cuve_ep; // 389 mm
cuve_diam_neutre     = cuve_diam_int + cuve_ep;   // 387 mm
cuve_hauteur         = 420;
plots_hauteur        = 28;
z_traversee_basse    = 26;   // Axe piquage gravitaire 1"

// C. Cheminee & Isolation
espace_fumees        = 22;
cheminee_int_diam    = cuve_diam_ext + 2*espace_fumees; // 433 mm
cheminee_ep          = 2.0;
cheminee_ext_diam    = cheminee_int_diam + 2*cheminee_ep; // 437 mm
cheminee_diam_neutre = cheminee_int_diam + cheminee_ep;   // 435 mm
cheminee_hauteur     = 440;
isolant_ep           = 40;
diam_ext_total       = cheminee_ext_diam + 2*isolant_ep; // 517 mm

// D. Demi-couvercles sandwichs (2 toles inox 1 mm + ame isolante 18 mm)
col_standard_diam    = 200;
dc_diam_int          = col_standard_diam + 6; // 206 mm
dc_diam_ext          = cuve_diam_ext + 3;     // 392 mm
dc_tole_ep           = 1.0;
dc_ame_ep            = 18.0;
dc_ep_tot            = 2*dc_tole_ep + dc_ame_ep; // 20 mm

// E. Colonne fixe de niveau & injection froide gravitaire (Ø 63 mm, piquage 1")
tube_diam_ext        = 63;
tube_diam_int        = 57;
x_tube               = -diam_ext_total/2 - tube_diam_ext/2 - 12; // -302 mm
tube_hauteur         = cuve_hauteur + 20;

// Niveaux Z
z_fond_cuve          = hauteur_trepied;
z_haut_cuve          = z_fond_cuve + cuve_hauteur;
z_base_recipient     = z_fond_cuve + plots_hauteur;
hauteur_eau_cuve     = (type_recipient == "vide") ? (110 + (masse_lait_kg - 10)*8.5)
                                                  : (195 + (masse_lait_kg - 10)*14.5);
z_niveau_eau         = z_fond_cuve + hauteur_eau_cuve;

// ============================================================================
// 2. MODULES 2D A PLAT (DECOUPE LASER / MANUELLE DXF)
// ============================================================================
module tole_2d_parevent() {
    L = PI * parevent_diam_neutre;
    difference() {
        square([L, parevent_hauteur]);
        translate([L/2 - ouverture_rechaud_l/2, -0.5])
        square([ouverture_rechaud_l, ouverture_rechaud_h + 0.5]);
    }
}

module tole_2d_cuve_virole() {
    L = PI * cuve_diam_neutre;
    difference() {
        square([L, cuve_hauteur]);
        // Percage passe-paroi 1" (Ø 33 mm)
        translate([L/2, z_traversee_basse]) circle(d = 33);
    }
}

module tole_2d_cuve_fond() {
    circle(d = cuve_diam_ext);
}

module tole_2d_cheminee() {
    L = PI * cheminee_diam_neutre;
    difference() {
        square([L, cheminee_hauteur]);
        translate([L/2, z_traversee_basse]) circle(d = 38);
    }
}

module piece_2d_demi_couvercle(retrait_radial = 0) {
    difference() {
        circle(d = dc_diam_ext - 2*retrait_radial);
        circle(d = dc_diam_int + 2*retrait_radial);
        translate([-dc_diam_ext, -dc_diam_ext])
        square([dc_diam_ext, 2*dc_diam_ext]);
        // Degagements poignees bidon (355 mm)
        for (s = [-1, 1]) {
            translate([0, s*142]) circle(d = 44 + 2*retrait_radial);
        }
        // Passages larges tuyaux silicone Ø 25/33 mm (aspiration flotteur + arrivee chaude)
        translate([cuve_diam_int/2 - 22, -22]) circle(d = 36 + 2*retrait_radial);
        translate([cuve_diam_int/2 - 22,  26]) circle(d = 36 + 2*retrait_radial);
    }
}

module toles_2d_pattes_et_accessoires() {
    // 8 pattes-entretoises cuve <-> cheminee (65 x 20 mm)
    for (i = [0 : 7]) {
        translate([i * 75, 0])
        difference() {
            square([65, 20]);
            translate([10, 10]) circle(d = 6.5);
            translate([55, 10]) circle(d = 6.5);
        }
    }
    // 4 plots de fond (90 x 28 mm)
    for (i = [0 : 3]) {
        translate([i * 100, 35]) square([90, plots_hauteur]);
    }
    // 2 brides colonne Ø 63 mm (240 x 16 mm)
    for (i = [0 : 1]) {
        translate([i * 255, 80])
        difference() {
            square([240, 16]);
            translate([10, 8]) circle(d = 6.5);
            translate([230, 8]) circle(d = 6.5);
        }
    }
    // 4 pieds de trepied (185 x 48 mm)
    for (i = [0 : 3]) {
        translate([i * 195, 110]) square([hauteur_trepied, 48]);
    }
}

// ============================================================================
// 3. SOUS-ENSEMBLES 3D
// ============================================================================
module piece_3d_trepied_parevent() {
    color("DimGray") {
        difference() {
            translate([0, 0, 35]) cylinder(h = parevent_hauteur, d = parevent_diam);
            translate([0, 0, 30]) cylinder(h = parevent_hauteur + 10, d = parevent_diam - 2*parevent_ep);
            translate([-ouverture_rechaud_l/2, -parevent_diam/2 - 10, 34])
            cube([ouverture_rechaud_l, 140, ouverture_rechaud_h + 1]);
        }
        for (a = [45 : 90 : 315]) {
            rotate([0, 0, a]) translate([parevent_diam/2 - 18, -12, 0]) cube([24, 24, hauteur_trepied]);
        }
    }
}

module piece_3d_rechaud_gaz() {
    color("DarkSlateGray") {
        difference() {
            cylinder(h = 85, d = 250);
            translate([0, 0, -1]) cylinder(h = 87, d = 236);
            translate([-90, -140, -1]) cube([180, 100, 65]);
        }
        translate([0, 0, 75]) {
            difference() {
                cylinder(h = 24, d = 210);
                translate([0, 0, 5]) cylinder(h = 22, d = 175);
            }
            cylinder(h = 24, d = 115);
            translate([-12, -parevent_diam/2 - 55, 4]) cube([24, parevent_diam/2 + 55, 16]);
        }
    }
    color("DarkGoldenrod")
    translate([0, -parevent_diam/2 - 45, 87]) {
        for (x_rob = [-26, 0, 26]) {
            translate([x_rob, 0, 0]) {
                sphere(d = 16);
                translate([0, -14, 0]) rotate([-90, 0, 0]) cylinder(h = 14, d = 10);
            }
        }
    }
}

module piece_3d_cuve_bain_marie() {
    color("RoyalBlue") {
        cylinder(h = cuve_ep, d = cuve_diam_ext);
        difference() {
            cylinder(h = cuve_hauteur, d = cuve_diam_ext);
            translate([0, 0, cuve_ep]) cylinder(h = cuve_hauteur, d = cuve_diam_int);
            translate([-cuve_diam_ext/2 - 5, 0, z_traversee_basse])
            rotate([0, 90, 0]) cylinder(h = 15, d = 33);
        }
        for (a = [0 : 90 : 270]) {
            rotate([0, 0, a]) translate([105, -15, cuve_ep]) cube([30, 30, plots_hauteur]);
        }
        for (z_p = [35, cuve_hauteur - 40]) {
            for (a = [45 : 90 : 315]) {
                rotate([0, 0, a]) translate([cuve_diam_ext/2, -10, z_p]) cube([espace_fumees, 20, 3]);
            }
        }
    }
}

module piece_3d_cheminee() {
    color("SteelBlue")
    difference() {
        cylinder(h = cheminee_hauteur, d = cheminee_ext_diam);
        translate([0, 0, -1]) cylinder(h = cheminee_hauteur + 2, d = cheminee_int_diam);
        translate([-cheminee_ext_diam/2 - 10, 0, z_traversee_basse])
        rotate([0, 90, 0]) cylinder(h = 20, d = 38);
    }
}

module piece_3d_isolant_et_feuillards() {
    color("Gold")
    translate([0, 0, 5])
    difference() {
        cylinder(h = cheminee_hauteur - 10, d = diam_ext_total - 2);
        translate([0, 0, -1]) cylinder(h = cheminee_hauteur, d = cheminee_ext_diam);
        translate([-diam_ext_total/2 - 5, 0, z_traversee_basse - 5])
        rotate([0, 90, 0]) cylinder(h = 60, d = 38);
    }
    color("LightSlateGray")
    translate([0, 0, 5])
    difference() {
        cylinder(h = cheminee_hauteur - 10, d = diam_ext_total);
        translate([0, 0, -1]) cylinder(h = cheminee_hauteur, d = diam_ext_total - 2);
        translate([-diam_ext_total/2 - 5, 0, z_traversee_basse - 5])
        rotate([0, 90, 0]) cylinder(h = 60, d = 38);
    }
    color("Black")
    for (z_f = [45, 215, 385]) {
        translate([0, 0, z_f])
        difference() {
            cylinder(h = 12, d = diam_ext_total + 3);
            translate([0, 0, -1]) cylinder(h = 14, d = diam_ext_total - 0.5);
        }
    }
}

module piece_3d_demi_couvercle_sandwich(cote = 1, eclate_couches = 0) {
    mirror([cote < 0 ? 1 : 0, 0, 0]) {
        color("LightSteelBlue")
        linear_extrude(height = dc_tole_ep) piece_2d_demi_couvercle(0);
        color("Gold")
        translate([0, 0, dc_tole_ep + eclate_couches])
        linear_extrude(height = dc_ame_ep) piece_2d_demi_couvercle(3);
        color("LightSteelBlue")
        translate([0, 0, dc_tole_ep + dc_ame_ep + 2*eclate_couches])
        linear_extrude(height = dc_tole_ep) piece_2d_demi_couvercle(0);
    }
}

module piece_3d_recipient() {
    if (type_recipient == "bidon_lait") {
        color("WhiteSmoke") {
            cylinder(h = 330, d = 300);
            translate([0, 0, 330]) cylinder(h = 75, d1 = 300, d2 = 200);
            translate([0, 0, 405]) cylinder(h = 65, d = 200);
            for (s = [-1, 1]) {
                translate([0, s*140, 352]) rotate([0, 90, 0])
                difference() {
                    cylinder(h = 14, d = 58, center=true);
                    cylinder(h = 18, d = 36, center=true);
                }
            }
        }
    } else if (type_recipient == "seau_pp") {
        // Seau PP Ø 330 x 330 mm + Chapeau Alu Ø 370 mm avec col Ø 200 x 80 mm
        color("Ivory") cylinder(h = 330, d = 330);
        color("Silver")
        translate([0, 0, 305]) {
            difference() {
                cylinder(h = 27, d = 370);
                translate([0, 0, -1]) cylinder(h = 26, d = 366);
                translate([0, 0, 24]) cylinder(h = 5, d = 196);
            }
            translate([0, 0, 25])
            difference() {
                cylinder(h = 80, d = 200);
                translate([0, 0, -1]) cylinder(h = 82, d = 196);
            }
        }
    }
}

module piece_3d_colonne_niveau_1pouce() {
    color("SeaGreen")
    difference() {
        cylinder(h = tube_hauteur, d = tube_diam_ext);
        translate([0, 0, 3]) cylinder(h = tube_hauteur, d = tube_diam_int);
        translate([-tube_diam_ext/2 - 5, 0, cuve_hauteur - 25])
        rotate([0, 90, 0]) cylinder(h = 15, d = 32);
    }
    // Liaison basse large 1" (Ø 33 mm ext / Ø 25 mm int)
    color("MediumSeaGreen")
    translate([tube_diam_int/2 - 2, 0, 16])
    rotate([0, 90, 0]) cylinder(h = abs(x_tube) - cuve_diam_int/2 - tube_diam_int/2 + 6, d = 33);
    // Te de vidange 1"
    color("DarkGoldenrod")
    translate([tube_diam_ext/2 + 22, 0, 16]) {
        sphere(d = 38);
        translate([0, -34, 0]) rotate([-90, 0, 0]) cylinder(h = 34, d = 28);
    }
    // Graduations 1 a 10
    color("Crimson")
    for (g = [1 : 10]) {
        translate([tube_diam_int/2 - 3, 14, 70 + g*28]) cube([4, 14, 3]);
    }
    color("DimGray")
    for (z_b = [35, 380]) {
        translate([tube_diam_ext/2 - 2, -10, z_b])
        cube([abs(x_tube) - diam_ext_total/2 - tube_diam_ext/2 + 4, 20, 12]);
    }
}

// ============================================================================
// 4. SELECTEUR DE VUE PRINCIPAL
// ============================================================================
if (mode_affichage == "assemblage") {
    difference() {
        union() {
            translate([0, 0, 20]) piece_3d_rechaud_gaz();
            piece_3d_trepied_parevent();
            translate([0, 0, z_fond_cuve]) piece_3d_cuve_bain_marie();
            translate([0, 0, z_fond_cuve]) piece_3d_cheminee();
            translate([0, 0, z_fond_cuve]) piece_3d_isolant_et_feuillards();
            translate([0, 0, z_haut_cuve]) piece_3d_demi_couvercle_sandwich(1, 0);
            translate([0, 0, z_haut_cuve]) piece_3d_demi_couvercle_sandwich(-1, 0);
            translate([x_tube, 0, z_fond_cuve + 10]) piece_3d_colonne_niveau_1pouce();
            // Eau bain-marie
//            color("DeepSkyBlue", 0.35)
//            translate([0, 0, z_fond_cuve + cuve_ep])
//            difference() {
//                cylinder(h = hauteur_eau_cuve - cuve_ep, d = cuve_diam_int - 1);
//                if (type_recipient != "vide")
//                    translate([0, 0, plots_hauteur]) cylinder(h = hauteur_eau_cuve, d = 332);
//            }
        }
        if (coupe_enveloppes) {
            translate([-500, -500, -10]) cube([1000, 500, 1000]);
        }
    }
    translate([0, 0, z_base_recipient]) piece_3d_recipient();
}
else if (mode_affichage == "eclate") {
    translate([0, -260 - ecart_eclate, 0]) piece_3d_rechaud_gaz();
    piece_3d_trepied_parevent();
    translate([0, 0, z_fond_cuve + ecart_eclate]) piece_3d_cuve_bain_marie();
    translate([0, 0, z_fond_cuve + cuve_hauteur + 2*ecart_eclate]) piece_3d_cheminee();
    translate([0, 0, z_fond_cuve + cuve_hauteur + cheminee_hauteur + 3*ecart_eclate])
    piece_3d_isolant_et_feuillards();
    z_top = z_fond_cuve + cuve_hauteur + 2*cheminee_hauteur + 4*ecart_eclate;
    translate([0, 0, z_top]) piece_3d_recipient();
    translate([ecart_eclate*0.8, 0, z_top + 180]) piece_3d_demi_couvercle_sandwich(1, 35);
    translate([-ecart_eclate*0.8, 0, z_top + 180]) piece_3d_demi_couvercle_sandwich(-1, 35);
    translate([x_tube - ecart_eclate, 0, z_fond_cuve + ecart_eclate]) piece_3d_colonne_niveau_1pouce();
}
else if (mode_affichage == "2d_parevent")        tole_2d_parevent();
else if (mode_affichage == "2d_cuve_virole")     tole_2d_cuve_virole();
else if (mode_affichage == "2d_cuve_fond")       tole_2d_cuve_fond();
else if (mode_affichage == "2d_cheminee")        tole_2d_cheminee();
else if (mode_affichage == "2d_demi_couvercles") {
    for (i = [0 : 3]) translate([i * (dc_diam_ext/2 + 25), 0]) piece_2d_demi_couvercle(0);
}
else if (mode_affichage == "2d_ame_couvercles") {
    for (i = [0 : 1]) translate([i * (dc_diam_ext/2 + 25), 0]) piece_2d_demi_couvercle(3);
}
else if (mode_affichage == "2d_pattes_plots")    toles_2d_pattes_et_accessoires();
else if (mode_affichage == "2d_toutes_toles") {
    translate([0, 0])    tole_2d_parevent();
    translate([0, 180])  tole_2d_cuve_virole();
    translate([0, 630])  tole_2d_cheminee();
    translate([1450, 210]) tole_2d_cuve_fond();
    for (i = [0 : 3]) translate([1360 + i * 220, 630]) piece_2d_demi_couvercle(0);
    //for (i = [0 : 1]) translate([1360 + i * 220, 1050]) piece_2d_demi_couvercle(3);
    translate([0, 1110]) toles_2d_pattes_et_accessoires();
}
