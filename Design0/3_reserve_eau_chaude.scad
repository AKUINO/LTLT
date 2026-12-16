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
// MODULE 3 : RESERVE D'EAU CHAUDE SOLAIRE ATMOSPHERIQUE (40L MURALE HAUTE)
// ============================================================================
// Ballon vertical isole, fixe en hauteur au mur (hors pression reseau) :
//   - Chauffage solaire en thermosiphon direct par CAPTEUR PLAN ARTISANAL VITRE
//     (caisson isole, absorbeur tole noire mate, serpentin cuivre/PEHD Ø 16 mm,
//     vitrage simple 4 mm) monte en bas du mur exterieur sous le ballon.
//   - CHEMINEE DE STRATIFICATION INTERNE : le retour chaud solaire entre bas
//     (25 % de hauteur utile, donc toujours immerge et amorce meme a faible
//     niveau) et monte dans un tube vertical perfore jusqu'en surface sans
//     casser la stratification.
//   - Aspiration flottante interne (flotteur PEHD + crepine + flexible silicone
//     95°C) puisant toujours la strate d'eau la plus chaude pres de la surface :
//       * Branche 1 : Descente gravitaire 1" vers le pasteurisateur
//       * Branche 2 : Manette CHAUDE (rouge) du double robinet melangeur de lavage
//   - Piquage bas de fond 1" (eau la plus froide/tiede du ballon) :
//       * Manette FROIDE/TIEDE (bleue) du double robinet melangeur de lavage
//         (deporte en facade Y = -260 mm, une sortie commune, deux manettes)
//   - Retour eau chaude pompee depuis le pasteurisateur en partie haute
//   - Event atmospherique / trop-plein au sommet
//
// MODES D'AFFICHAGE (`mode_affichage`) :
//   "assemblage"         : Ballon vertical + capteur plan vitre + double robinet
//   "eclate"             : Vue eclatee (ballon + couches internes du capteur plan)
//   "2d_supports_muraux" : Platines, goussets ballon et tole absorbeur capteur (DXF/SVG)
// ============================================================================

mode_affichage  = "assemblage"; // "assemblage", "eclate", "2d_supports_muraux"
coupe_ballon    = true;         // true = coupe le ballon pour voir flotteur et cheminee
niveau_eau_pct  = 50;           // Niveau de remplissage du ballon (25 a 95 %)
ecart_eclate    = 130;

$fn = 72;

// Dimensions ballon vertical 40L (mm)
ballon_diam_int = 320;
isolant_ep      = 40;
ballon_diam_ext = ballon_diam_int + 2*isolant_ep; // 400 mm
ballon_hauteur  = 580; // Volume utile ~40L
z_fond_int      = 40;
h_utile_int     = ballon_hauteur - 80; // 500 mm
z_surface_eau   = z_fond_int + h_utile_int * (niveau_eau_pct / 100);

// Dimensions capteur plan artisanal vitre (~0.5 m² pour 40L au Sahel)
capteur_l       = 600;  // Largeur caisson (mm)
capteur_h       = 850;  // Longueur caisson (mm)
capteur_ep      = 85;   // Epaisseur caisson (isolant 40 + absorbeur + lame air 25 + vitre 4)
capteur_angle   = 25;   // Inclinaison (degres)

// ============================================================================
// 1. PLATINES MURALES & TOLE ABSORBEUR 2D (EXPORT DXF / SVG)
// ============================================================================
module toles_2d_supports_muraux() {
    // 2 platines murales verticales ballon (480 x 50 mm, 4 trous Ø 10 mm)
    for (i = [0 : 1]) {
        translate([i * 70, 0])
        difference() {
            square([50, 480]);
            for (y_t = [35, 170, 310, 445]) translate([25, y_t]) circle(d = 10);
        }
    }
    // 2 bras horizontaux ballon (380 x 50 mm)
    for (i = [0 : 1]) {
        translate([160 + i * 70, 0]) square([50, 380]);
    }
    // 2 goussets triangulaires de renfort ballon (260 x 260 mm)
    for (i = [0 : 1]) {
        translate([320 + i * 280, 0])
        polygon(points=[[0,0], [260,0], [0,260]]);
    }
    // Tole absorbeur noire du capteur plan (560 x 810 mm)
    translate([0, 520])
    square([capteur_l - 40, capteur_h - 40]);
}

// ============================================================================
// 2. SOUS-ENSEMBLES 3D
// ============================================================================
module piece_3d_consoles_murales() {
    color("DimGray")
    for (y_pos = [-125, 125]) {
        translate([-ballon_diam_ext/2 - 20, y_pos - 25, -40]) {
            cube([10, 50, 480]);
            translate([0, 0, 30]) cube([380, 50, 10]);
            translate([10, 20, 40])
            rotate([90, 0, 0])
            linear_extrude(height = 8) polygon(points=[[0,0], [240,0], [0,240]]);
        }
    }
}

module piece_3d_ballon_40L_vertical() {
    difference() {
        union() {
            color("Gainsboro")
            difference() {
                cylinder(h = ballon_hauteur, d = ballon_diam_ext);
                translate([0, 0, z_fond_int]) cylinder(h = h_utile_int, d = ballon_diam_int);
            }
            color("Gold")
            translate([0, 0, 5])
            difference() {
                cylinder(h = ballon_hauteur - 10, d = ballon_diam_ext - 4);
                translate([0, 0, z_fond_int - 5]) cylinder(h = h_utile_int, d = ballon_diam_int);
            }
            color("Orange", 0.28)
            translate([0, 0, z_fond_int + 1])
            cylinder(h = h_utile_int * (niveau_eau_pct / 100), d = ballon_diam_int - 2);
        }
        if (coupe_ballon && mode_affichage == "assemblage") {
            translate([-300, -300, -10]) cube([600, 300, 700]);
        }
    }
}

module piece_3d_cheminee_stratification() {
    x_chem = ballon_diam_int/2 - 38;
    z_retour_solaire = z_fond_int + 125; // 25 % de la hauteur utile
    
    // Piquage retour solaire traversant la paroi droite a 25% de hauteur
    color("Crimson")
    translate([x_chem, 0, z_retour_solaire])
    rotate([0, 90, 0]) cylinder(h = ballon_diam_ext/2 - x_chem + 120, d = 28);
    
    // Cheminee verticale interne perforee
    color("Coral")
    translate([x_chem, 0, z_fond_int + 30])
    difference() {
        cylinder(h = h_utile_int - 55, d = 46);
        translate([0, 0, -1]) cylinder(h = h_utile_int - 50, d = 40);
        for (z_h = [120 : 45 : h_utile_int - 80]) {
            translate([0, 0, z_h]) rotate([0, 90, 0]) cylinder(h = 60, d = 14, center = true);
            translate([0, 0, z_h + 22]) rotate([90, 0, 0]) cylinder(h = 60, d = 14, center = true);
        }
    }
}

module piece_3d_aspiration_flottante() {
    z_piquage_sortie = z_fond_int + 30;
    color("DarkGoldenrod")
    translate([-ballon_diam_ext/2 - 35, 0, z_piquage_sortie])
    rotate([0, 90, 0]) cylinder(h = 95, d = 33);

    z_flotteur = (mode_affichage == "eclate") ? (ballon_hauteur * 0.65) : z_surface_eau;
    translate([-15, 0, z_flotteur]) {
        color("Magenta")
        difference() {
            cylinder(h = 34, d = 64, center = true);
            cylinder(h = 38, d = 30, center = true);
        }
        color("Silver")
        translate([0, 0, -25]) cylinder(h = 26, d = 28);
    }

    color("Tomato")
    hull() {
        translate([-ballon_diam_int/2 + 15, 0, z_piquage_sortie]) sphere(d = 30);
        translate([-55, 0, (z_piquage_sortie + z_flotteur)/2]) sphere(d = 30);
    }
    color("Tomato")
    hull() {
        translate([-55, 0, (z_piquage_sortie + z_flotteur)/2]) sphere(d = 30);
        translate([-15, 0, z_flotteur - 32]) sphere(d = 30);
    }
}

module piece_3d_double_robinet_et_piquages() {
    z_piquage_chaud = z_fond_int + 30;
    y_facade        = -ballon_diam_ext/2 - 60; // -260 mm
    x_melangeur     = -60;
    z_melangeur     = -140;

    // 1. Event atmospherique / trop-plein au sommet
    color("Silver")
    translate([0, 0, ballon_hauteur - 10]) cylinder(h = 95, d = 26);

    // 2. Retour eau chaude pompee depuis le pasteurisateur (haut gauche, 1")
    color("Tomato")
    translate([-ballon_diam_ext/2 - 45, 0, ballon_hauteur - 75])
    rotate([0, 90, 0]) cylinder(h = 95, d = 33);

    // 3. Depart froid thermosiphon solaire (bas droite, Z = z_fond_int + 25)
    color("SteelBlue")
    translate([ballon_diam_int/2 - 10, 0, z_fond_int + 25])
    rotate([0, 90, 0]) cylinder(h = 160, d = 28);

    // 4. Te 1" sur sortie aspiration flottante
    color("DarkGoldenrod") {
        translate([-ballon_diam_ext/2 - 45, 0, z_piquage_chaud]) sphere(d = 42);
        translate([-ballon_diam_ext/2 - 95, 0, z_piquage_chaud])
        rotate([0, 90, 0]) cylinder(h = 50, d = 33);
        translate([-ballon_diam_ext/2 - 95, 0, z_piquage_chaud - 70]) cylinder(h = 70, d = 33);
    }

    // ========================================================================
    // DOUBLE ROBINET MELANGEUR DE LAVAGE (DEPORTE EN FACADE Y = -260 mm)
    // ========================================================================
    color("Crimson") {
        translate([-ballon_diam_ext/2 - 45, y_facade, z_piquage_chaud])
        rotate([-90, 0, 0]) cylinder(h = abs(y_facade), d = 26);
        translate([-ballon_diam_ext/2 - 45, y_facade, z_melangeur])
        cylinder(h = z_piquage_chaud - z_melangeur, d = 26);
        translate([-ballon_diam_ext/2 - 45, y_facade, z_melangeur])
        rotate([0, 90, 0]) cylinder(h = abs(x_melangeur - (-ballon_diam_ext/2 - 45)) - 45, d = 26);
    }

    color("DodgerBlue") {
        translate([0, 0, z_melangeur])
        cylinder(h = z_fond_int - z_melangeur, d = 26);
        translate([0, y_facade, z_melangeur])
        rotate([-90, 0, 0]) cylinder(h = abs(y_facade), d = 26);
        translate([x_melangeur + 45, y_facade, z_melangeur])
        rotate([0, 90, 0]) cylinder(h = abs(x_melangeur + 45), d = 26);
    }

    translate([x_melangeur, y_facade, z_melangeur]) {
        color("DarkGoldenrod") rotate([0, -90, 0]) cylinder(h = 48, d = 32);
        color("Red") translate([-26, -24, 14]) cube([12, 42, 14], center = true);

        color("DarkGoldenrod") rotate([0, 90, 0]) cylinder(h = 48, d = 32);
        color("Blue") translate([26, -24, 14]) cube([12, 42, 14], center = true);

        color("DarkGoldenrod") {
            sphere(d = 38);
            translate([0, 0, -65]) cylinder(h = 65, d = 28);
            translate([0, -22, -82]) rotate([45, 0, 0]) cylinder(h = 32, d = 26);
        }
    }
}

module piece_3d_capteur_plan_artisanal(eclate_couches = 0) {
    // Capteur plan artisanal vitre place PLUS BAS que le ballon (thermosiphon pur)
    // Fabrication locale : caisson tole/bois + 40 mm isolant + tole noire mate +
    // serpentin continu cuivre/PEHD Ø 16 mm (pente montante continue sans poche d'air) + vitre 4 mm.
    translate([ballon_diam_ext/2 + 250, 0, -780]) {
        // Chassis support mural exterieur
        color("DimGray")
        for (y_s = [-capteur_l/2 + 30, capteur_l/2 - 30]) {
            translate([-80, y_s - 15, 0]) cube([15, 30, 820]);
            translate([-80, y_s - 15, 790]) cube([360, 30, 15]);
        }

        rotate([0, -capteur_angle, 0]) {
            // 1. Caisson exterieur (tole galva pliée ou bois dur)
            color("SlateGray")
            difference() {
                translate([0, -capteur_l/2, 0]) cube([capteur_ep, capteur_l, capteur_h]);
                translate([4, -capteur_l/2 + 12, 12]) cube([capteur_ep, capteur_l - 24, capteur_h - 24]);
            }

            // 2. Isolant arriere (40 mm laine de roche / fibre coco)
            color("Gold")
            translate([4 + eclate_couches*0.3, -capteur_l/2 + 14, 14])
            cube([38, capteur_l - 28, capteur_h - 28]);

            // 3. Plaque absorbeur en tole peinte noir mat haute temperature
            color("Black")
            translate([43 + eclate_couches*0.7, -capteur_l/2 + 20, 20])
            cube([2, capteur_l - 40, capteur_h - 40]);

            // 4. Serpentin continu cuivre ou PEHD noir Ø 16 mm (montee progressive -> pas de bulle d'air)
            translate([53 + eclate_couches*1.1, 0, 0]) {
                // Entree basse froide (bas gauche du capteur)
                color("SteelBlue")
                translate([0, -capteur_l/2 - 55, 65])
                rotate([-90, 0, 0]) cylinder(h = 95, d = 20);

                // Passes horizontales legerement inclinees (pente montante)
                n_passes = 8;
                pas_z = (capteur_h - 130) / (n_passes - 1);
                for (i = [0 : n_passes - 1]) {
                    z_depart = 65 + i * pas_z;
                    z_arrivee = z_depart + pas_z * 0.45;
                    y_g = -capteur_l/2 + 55;
                    y_d =  capteur_l/2 - 55;
                    
                    // Tube droit incline
                    color("Chocolate")
                    hull() {
                        translate([0, (i % 2 == 0) ? y_g : y_d, z_depart]) sphere(d = 16);
                        translate([0, (i % 2 == 0) ? y_d : y_g, z_arrivee]) sphere(d = 16);
                    }
                    // Coude de liaison vers la passe superieure
                    if (i < n_passes - 1) {
                        y_coude = (i % 2 == 0) ? y_d : y_g;
                        color("Chocolate")
                        hull() {
                            translate([0, y_coude, z_arrivee]) sphere(d = 16);
                            translate([0, y_coude, z_depart + pas_z]) sphere(d = 16);
                        }
                    }
                }

                // Sortie haute chaude (haut gauche du capteur -> remonte vers ballon)
                z_sortie = 65 + (n_passes - 1)*pas_z + pas_z*0.45;
                color("Crimson")
                translate([0, -capteur_l/2 - 55, z_sortie])
                rotate([-90, 0, 0]) cylinder(h = 95, d = 20);
            }

            // 5. Vitrage simple clair 4 mm + corniere parclose de maintien
            color("LightCyan", 0.35)
            translate([capteur_ep - 6 + eclate_couches*1.6, -capteur_l/2 + 12, 12])
            cube([4, capteur_l - 24, capteur_h - 24]);
        }
    }
}

// ============================================================================
// 3. SELECTEUR DE VUE PRINCIPAL
// ============================================================================
if (mode_affichage == "assemblage") {
    piece_3d_consoles_murales();
    piece_3d_ballon_40L_vertical();
    piece_3d_cheminee_stratification();
    piece_3d_aspiration_flottante();
    piece_3d_double_robinet_et_piquages();
    piece_3d_capteur_plan_artisanal(0);
}
else if (mode_affichage == "eclate") {
    translate([-ecart_eclate, 0, 0]) piece_3d_consoles_murales();
    piece_3d_ballon_40L_vertical();
    translate([ecart_eclate*0.4, 0, ecart_eclate*0.4]) piece_3d_cheminee_stratification();
    translate([-ecart_eclate*0.4, 0, ecart_eclate*0.6]) piece_3d_aspiration_flottante();
    translate([0, 0, -ecart_eclate*0.5]) piece_3d_double_robinet_et_piquages();
    translate([ecart_eclate*1.6, 0, -ecart_eclate]) piece_3d_capteur_plan_artisanal(70);
}
else if (mode_affichage == "2d_supports_muraux") {
    toles_2d_supports_muraux();
}
