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
// MODULE 2 : AGITATEUR-PISTON SANITAIRE INOX + CHAPEAU ADAPTATEUR SEAU PP
// ============================================================================
// Regroupe les deux accessoires amovibles lies au brassage :
//   1. L'agitateur-piston manuel inox (disque lisseur Ø 160 mm, tige-sonde Ø 12 mm,
//      cloche telescopique sanitaire Ø 32 mm, couvercle Ø 202 mm avec collerette).
//   2. Le chapeau adaptateur en aluminium pour seau PP (Ø 330 mm) :
//      - Disque/chapeau Ø 370 mm avec jupe retombante de 25 mm
//      - Surmonte d'un cylindre court Ø 200 mm (H 80 mm) recevant le meme agitateur.
//
// MODES D'AFFICHAGE (`mode_affichage`) :
//   "assemblage"      : Agitateur pose sur le chapeau alu du seau PP
//   "eclate"          : Vue 3D eclatee de toutes les pieces
//   "2d_toutes_toles" : Planche 2D complete (chapeau, col Ø200, jupe Ø370, disque, couvercle)
//   "2d_chapeau_rondelle" : Rondelle superieure alu (OD 370 mm, ID 196 mm)
//   "2d_chapeau_viroles"  : Virole jupe Ø 370x25 mm + virole col Ø 200x80 mm
//   "2d_disque_agitateur" : Disque inox perfore Ø 160 mm (20 trous Ø 9 mm)
//   "2d_couvercle_agit"   : Couvercle inox Ø 204 mm de l'agitateur
// ============================================================================

mode_affichage = "assemblage"; // <--- CHOISIR LA VUE OU PIECE 2D
course_piston  = 80;           // 0 = position basse (fond), 230 = position haute
avec_chapeau_seau = true;      // true = affiche le chapeau alu Ø 370/200 mm dessous
ecart_eclate   = 110;

$fn = 96;

// Cotes principales (mm)
chapeau_od        = 370;
chapeau_jupe_h    = 25;
chapeau_col_d     = 200;
chapeau_col_h     = 80;
alu_ep            = 2.0;

couvercle_d       = 205;
collerette_d      = 22;
collerette_h      = 240;

tige_d            = 12;
tige_h            = 580;
cloche_d          = 32;
cloche_h          = 250;
disque_d          = 160;
disque_ep         = 2.0;

// ============================================================================
// 1. MODULES 2D A PLAT (EXPORT DXF / SVG)
// ============================================================================
module tole_2d_chapeau_rondelle() {
    difference() {
        circle(d = chapeau_od);
        circle(d = chapeau_col_d - 2*alu_ep);
    }
}

module tole_2d_chapeau_viroles() {
    // 1. Virole col superieur Ø 200 x 80 mm
    square([PI * (chapeau_col_d - alu_ep), chapeau_col_h]);
    // 2. Virole jupe exterieure Ø 370 x 25 mm
    translate([0, chapeau_col_h + 25])
    square([PI * (chapeau_od - alu_ep), chapeau_jupe_h]);
}

module tole_2d_disque_agitateur() {
    difference() {
        circle(d = disque_d);
        // 20 trous calibres Ø 9 mm en 2 couronnes
        for (i = [0 : 7]) rotate([0, 0, i*45]) translate([36, 0]) circle(d = 9);
        for (i = [0 : 11]) rotate([0, 0, i*30]) translate([62, 0]) circle(d = 9);
    }
}

module tole_2d_couvercle_agitateur() {
    difference() {
        circle(d = couvercle_d);
        circle(d = collerette_d - 2);
    }
}

// ============================================================================
// 2. SOUS-ENSEMBLES 3D
// ============================================================================
module piece_3d_chapeau_seau_pp(eclate = 0) {
    // Jupe Ø 370 mm
    color("Silver")
    difference() {
        cylinder(h = chapeau_jupe_h, d = chapeau_od);
        translate([0, 0, -1]) cylinder(h = chapeau_jupe_h + 2, d = chapeau_od - 2*alu_ep);
    }
    // Rondelle OD 370 / ID 196 mm
    color("LightSteelBlue")
    translate([0, 0, chapeau_jupe_h + eclate*0.5])
    linear_extrude(height = alu_ep) tole_2d_chapeau_rondelle();
    
    // Cylindre superieur Ø 200 x 80 mm
    color("Silver")
    translate([0, 0, chapeau_jupe_h + alu_ep + eclate])
    difference() {
        cylinder(h = chapeau_col_h, d = chapeau_col_d);
        translate([0, 0, -1]) cylinder(h = chapeau_col_h + 2, d = chapeau_col_d - 2*alu_ep);
    }
}

module piece_3d_couvercle_et_collerette() {
    color("SteelBlue") {
        // Rebords emboitants sur col Ø 200 mm
        difference() {
            cylinder(h = 18, d = couvercle_d);
            translate([0, 0, -1]) cylinder(h = 17, d = couvercle_d - 3);
            translate([0, 0, 15]) cylinder(h = 5, d = collerette_d - 2);
        }
        // Collerette fixe montante H 240 mm
        translate([0, 0, 17])
        difference() {
            cylinder(h = collerette_h, d = collerette_d);
            translate([0, 0, -1]) cylinder(h = collerette_h + 2, d = collerette_d - 3);
        }
    }
}

module piece_3d_piston_agitateur() {
    color("Gainsboro") {
        // Disque lisseur perfore en bas (Z = 0)
        linear_extrude(height = disque_ep) tole_2d_disque_agitateur();
        // Tige-sonde centrale Ø 12 mm
        cylinder(h = tige_h, d = tige_d);
        // Poignee en T en haut
        translate([-80, 0, tige_h]) rotate([0, 90, 0]) cylinder(h = 160, d = 16);
        // Tube-cloche sanitaire Ø 32 mm sous la poignee
        translate([0, 0, tige_h - cloche_h])
        difference() {
            cylinder(h = cloche_h, d = cloche_d);
            translate([0, 0, -1]) cylinder(h = cloche_h - 1, d = cloche_d - 3);
        }
    }
    // Cable sonde numerique sortant en haut
    color("DarkOrange")
    translate([0, 0, tige_h + 8]) cylinder(h = 60, d = 4);
}

// ============================================================================
// 3. SELECTEUR DE VUE PRINCIPAL
// ============================================================================
if (mode_affichage == "assemblage") {
    z_couvercle = avec_chapeau_seau ? (chapeau_jupe_h + alu_ep + chapeau_col_h) : 0;
    if (avec_chapeau_seau) piece_3d_chapeau_seau_pp(0);
    translate([0, 0, z_couvercle]) piece_3d_couvercle_et_collerette();
    translate([0, 0, z_couvercle - 310 + course_piston]) piece_3d_piston_agitateur();
}
else if (mode_affichage == "eclate") {
    piece_3d_chapeau_seau_pp(ecart_eclate * 0.6);
    translate([0, 0, 130 + ecart_eclate * 1.6]) piece_3d_couvercle_et_collerette();
    translate([0, 0, 130 + ecart_eclate * 3.0]) piece_3d_piston_agitateur();
}
else if (mode_affichage == "2d_chapeau_rondelle") tole_2d_chapeau_rondelle();
else if (mode_affichage == "2d_chapeau_viroles")  tole_2d_chapeau_viroles();
else if (mode_affichage == "2d_disque_agitateur") tole_2d_disque_agitateur();
else if (mode_affichage == "2d_couvercle_agit")   tole_2d_couvercle_agitateur();
else if (mode_affichage == "2d_toutes_toles") {
    translate([185, 185]) tole_2d_chapeau_rondelle();
    translate([0, 400])   tole_2d_chapeau_viroles();
    translate([480, 120]) tole_2d_disque_agitateur();
    translate([480, 320]) tole_2d_couvercle_agitateur();
}
