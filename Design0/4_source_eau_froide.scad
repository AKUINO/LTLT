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
// MODULE 4 : SOURCE D'EAU FROIDE GRAVITAIRE (REFROIDISSEMENT & LAVAGE)
// ============================================================================
// Eau propre (non necessairement potable) alimentant par gravite large (1" / Ø 25 mm) :
//   1. Le bas de la colonne de niveau/remplissage du pasteurisateur (refroidissement 43°C)
//   2. Un robinet de puisage / rincage pour le nettoyage de l'atelier
//
// MODES D'AFFICHAGE (`mode_affichage`) :
//   "assemblage" : Fut/reservoir sureleve + collecteur 1" + vannes de distribution
//   "eclate"     : Vue eclatee des composants
// ============================================================================

mode_affichage = "assemblage"; // "assemblage" ou "eclate"
ecart_eclate   = 110;
$fn = 72;

reservoir_d = 460;
reservoir_h = 620;

module piece_3d_support_reservoir() {
    color("DimGray") {
        for (a = [45 : 90 : 315]) {
            rotate([0, 0, a]) translate([reservoir_d/2 - 20, -15, 0]) cube([30, 30, 650]);
        }
        translate([0, 0, 635])
        difference() {
            cylinder(h = 15, d = reservoir_d + 20);
            translate([0, 0, -1]) cylinder(h = 17, d = reservoir_d - 40);
        }
    }
}

module piece_3d_reservoir_froid() {
    translate([0, 0, 650]) {
        color("DodgerBlue", 0.75)
        difference() {
            cylinder(h = reservoir_h, d = reservoir_d);
            translate([0, 0, 5]) cylinder(h = reservoir_h, d = reservoir_d - 8);
        }
        // Couvercle anti-poussiere
        color("RoyalBlue")
        translate([0, 0, reservoir_h]) cylinder(h = 18, d = reservoir_d + 12);
    }
}

module piece_3d_collecteur_gravitaire_1pouce() {
    translate([reservoir_d/2 - 10, 0, 675]) {
        // Passe-paroi 1" (Ø 33 mm ext)
        color("DarkGoldenrod") rotate([0, 90, 0]) cylinder(h = 90, d = 33);
        // Te de repartition 1"
        color("DarkGoldenrod") translate([85, 0, 0]) sphere(d = 42);
        
        // Branche 1 : Vanne + tuyau silicone 1" vers colonne pasteurisateur
        color("DarkGoldenrod") translate([85, 0, 0]) rotate([0, 90, 0]) cylinder(h = 70, d = 33);
        color("Crimson") translate([120, 0, 18]) cube([45, 10, 12], center=true); // Poignee vanne
        color("DodgerBlue") translate([155, 0, 0]) rotate([0, 90, 0]) cylinder(h = 120, d = 33);
        
        // Branche 2 : Robinet de rincage / lavage vers le bas
        color("DarkGoldenrod") translate([85, 0, -80]) cylinder(h = 80, d = 33);
        color("Crimson") translate([103, 0, -45]) cube([12, 10, 45], center=true);
    }
}

if (mode_affichage == "assemblage") {
    piece_3d_support_reservoir();
    piece_3d_reservoir_froid();
    piece_3d_collecteur_gravitaire_1pouce();
}
else if (mode_affichage == "eclate") {
    piece_3d_support_reservoir();
    translate([0, 0, ecart_eclate]) piece_3d_reservoir_froid();
    translate([ecart_eclate*1.5, 0, ecart_eclate]) piece_3d_collecteur_gravitaire_1pouce();
}
