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
// MODULE 5 : POMPE A MAIN DEMONTABLE HAUTE TEMPERATURE (85°C) + FLOTTEUR
// ============================================================================
// Alternative autoconstruite en inox/silicone (si aucune pompe metal 85°C
// n'est disponible localement) :
//   - Corps cylindrique inox Ø 54 mm (H 280 mm), bouchons filetes/goupilles sans outil
//   - Clapets a bille inox/PTFE (Ø 22 mm) sur sieges silicone haute temperature
//   - Raccords canneles larges (Ø 20-25 mm) pour tuyaux silicone 95°C
//   - Flotteur d'aspiration de surface + crepine inox
//
// MODES D'AFFICHAGE (`mode_affichage`) :
//   "assemblage"      : Pompe montee + flotteur d'aspiration
//   "eclate"          : Vue 3D eclatee de toutes les pieces internes (piston, billes, joints)
//   "2d_pieces_plates": Disques de piston et brides de fixation 2D (DXF)
// ============================================================================

mode_affichage = "eclate"; // "assemblage", "eclate", "2d_pieces_plates"
course_piston  = 110;
ecart_eclate   = 75;

$fn = 72;

corps_d_ext = 54;
corps_d_int = 50;
corps_h     = 280;

module toles_2d_pompe() {
    // 2 disques de piston inox (Ø 46 mm)
    for (i = [0 : 1]) {
        translate([i * 65, 0])
        difference() {
            circle(d = 46);
            circle(d = 12.5);
            for (a = [0 : 90 : 270]) rotate([0, 0, a]) translate([15, 0]) circle(d = 6);
        }
    }
    // 2 brides de fixation rapide (180 x 20 mm)
    for (i = [0 : 1]) {
        translate([0, 50 + i * 30])
        difference() {
            square([180, 20]);
            translate([10, 10]) circle(d = 6.5);
            translate([170, 10]) circle(d = 6.5);
        }
    }
}

module piece_3d_corps_pompe() {
    color("SteelBlue", 0.65)
    difference() {
        cylinder(h = corps_h, d = corps_d_ext);
        translate([0, 0, -1]) cylinder(h = corps_h + 2, d = corps_d_int);
        // Piquage lateral haut de refoulement (Ø 25 mm)
        translate([0, 0, corps_h - 35]) rotate([0, 90, 0]) cylinder(h = 40, d = 25);
    }
    // Embout lateral de refoulement
    color("DarkGoldenrod")
    translate([corps_d_ext/2 - 2, 0, corps_h - 35])
    rotate([0, 90, 0]) cylinder(h = 45, d = 25);
}

module piece_3d_clapet_pied() {
    // Bouchon inferieur demontable + raccord aspiration Ø 25 mm
    color("DarkGoldenrod") {
        difference() {
            cylinder(h = 28, d = corps_d_ext + 4);
            translate([0, 0, 6]) cylinder(h = 24, d = corps_d_int);
            translate([0, 0, -1]) cylinder(h = 10, d = 16); // Siege clapet
        }
        translate([0, 0, -38]) cylinder(h = 38, d = 25);
    }
    // Bille clapet anti-retour (Ø 22 mm)
    color("Crimson")
    translate([0, 0, 16]) sphere(d = 22);
}

module piece_3d_piston_et_poignee() {
    // Tige inox Ø 12 mm
    color("Gainsboro") {
        cylinder(h = 310, d = 12);
        // Poignee en T
        translate([-70, 0, 310]) rotate([0, 90, 0]) cylinder(h = 140, d = 18);
        // Disque porte-joint piston
        translate([0, 0, 12]) cylinder(h = 8, d = 46);
    }
    // Joint torique / coupelle silicone haute temperature (95°C)
    color("Tomato")
    translate([0, 0, 4])
    difference() {
        cylinder(h = 8, d = corps_d_int - 0.5);
        translate([0, 0, -1]) cylinder(h = 10, d = 12);
    }
}

module piece_3d_bouchon_haut() {
    color("DarkGoldenrod")
    difference() {
        cylinder(h = 22, d = corps_d_ext + 4);
        translate([0, 0, -1]) cylinder(h = 16, d = corps_d_int);
        translate([0, 0, -1]) cylinder(h = 25, d = 12.6);
    }
}

module piece_3d_flotteur_crepine() {
    // Flotteur PEHD/PP haute temperature
    color("Magenta")
    difference() {
        cylinder(h = 36, d = 48);
        translate([0, 0, -1]) cylinder(h = 38, d = 26);
    }
    // Crepine inox d'aspiration immergee 25 mm sous la surface
    color("Silver")
    translate([0, 0, -25]) cylinder(h = 25, d = 28);
}

if (mode_affichage == "assemblage") {
    piece_3d_clapet_pied();
    translate([0, 0, 22]) piece_3d_corps_pompe();
    translate([0, 0, 22 + corps_h - 14]) piece_3d_bouchon_haut();
    translate([0, 0, 45 + course_piston]) piece_3d_piston_et_poignee();
    translate([-130, 0, 150]) piece_3d_flotteur_crepine();
}
else if (mode_affichage == "eclate") {
    translate([0, 0, -ecart_eclate]) piece_3d_clapet_pied();
    translate([0, 0, 22]) piece_3d_corps_pompe();
    translate([0, 0, 22 + corps_h + ecart_eclate*0.8]) piece_3d_bouchon_haut();
    translate([0, 0, 22 + corps_h + ecart_eclate*2.2]) piece_3d_piston_et_poignee();
    translate([-140 - ecart_eclate, 0, 120]) piece_3d_flotteur_crepine();
}
else if (mode_affichage == "2d_pieces_plates") {
    toles_2d_pompe();
}
