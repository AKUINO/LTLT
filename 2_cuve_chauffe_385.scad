// ============================================================================
// PLAN 3 : CUVE DE CHAUFFE ISOLEE (Ø 380 x H 300 mm) & SUPPORT INTERIEUR 4 PIEDS
// Fichier : 3_cuve_chauffe_470.scad (100% ASCII)
// ============================================================================
// MODE D'EMPLOI :
//   1. Choisir la vue dans `mode_affichage` ci-dessous :
//      - "assemblage"         : Vue 3D montee (avec option coupe_enveloppes)
//      - "eclate"             : Vue 3D eclatee de toutes les pieces
//      - "2d_toutes_toles"    : Planche complete 2D (export DXF / SVG via F6)
//      - "2d_cuve_virole"     : Virole cuve developpee + trou vidange 1"
//      - "2d_cuve_fond"       : Disque fond de cuve (Ø 474) + anneau rebord
//      - "2d_cheminee"        : Virole cheminee-jupe developpee + encoche rechaud
//      - "2d_plateau_rechaud" : Disque interieur perfore (Ø 380) + virole rebord
//      - "2d_couvercle"       : Toles du bouchon-couvercle isole + ame isolante
//      - "2d_pattes_renforts" : Plats fond, reglette, pattes, pieds, feuillards
//   2. Export decoupe laser : F6 (Rendu) -> Fichier -> Exporter -> DXF / SVG.
// ============================================================================

mode_affichage      = "eclate"; // <--- CHOISIR LA VUE OU LA PIECE 2D
coupe_enveloppes    = true;     // En mode "assemblage" : coupe uniquement les parois ext.
afficher_couvercle  = true;     // En mode "assemblage" : affiche le couvercle isole
ecart_eclate        = 130;      // Espacement en mode "eclate" (mm)

$fn = 96;

// ----------------------------------------------------------------------------
// 1. COTES PRINCIPALES VERROUILLEES (en mm)
// ----------------------------------------------------------------------------

// A. Cuve bain-marie (Inox 2 mm ou Alu 2.5 mm)
cuve_diam_int       = 385;
cuve_ep             = 2.0;
cuve_diam_ext       = cuve_diam_int + 2 * cuve_ep; // 474 mm
cuve_diam_neutre    = cuve_diam_int + cuve_ep;   // 472 mm (fibre neutre roulage)
cuve_hauteur_int    = 310+12+5;//hauteur desiree + enfoncement du couvercle + espace pour la circulation d'eau chaude
h_virole_cuve       = cuve_hauteur_int + cuve_ep;  // 302 mm
rebord_diam_ext     = 402;
z_vidange_rel       = cuve_ep + 18;              // 20 mm depuis le dessous du fond

// B. Niveaux verticaux en assemblage (Z = 0 au sol)
z_bas_cheminee      = 35;     // Garde au sol 35 mm (evacuation liquides + air 360 deg)
z_fond_cuve         = 290;    // Fond exterieur de la cuve
z_bord_cuve         = z_fond_cuve + h_virole_cuve; // 592 mm
z_haut_cheminee     = z_bord_cuve + 15;            // 607 mm
h_virole_cheminee   = z_haut_cheminee - z_bas_cheminee; // 572 mm
z_debut_isolant     = 215;    // Jupe basse nue de Z=35 a 215 mm (zone flamme)

// C. Cheminee-jupe & Isolation thermique
espace_fumees       = 15;
cheminee_int_diam   = cuve_diam_ext + 2 * espace_fumees; // 504 mm
cheminee_ep         = 2.0;
cheminee_ext_diam   = cheminee_int_diam + 2 * cheminee_ep; // 508 mm
cheminee_diam_neutre= cheminee_int_diam + cheminee_ep;   // 506 mm
isolant_ep          = 40;
diam_ext_total      = cheminee_ext_diam + 2 * isolant_ep; // 588 mm (< 625 mm chariot)

// D. Ouverture frontale (-Y) & Disque porte-rechaud interieur (Option A - 4 pieds M12)
ouverture_larg      = 330;    // Largeur ouverture frontale pour glisser le rechaud
ouverture_haut      = 140;    // Hauteur ouverture (Z = 35 -> 230 mm)
plateau_diam        = 320;    // Disque interieur perfore
plateau_ep          = 2.0;
rebord_plateau_h    = 10;
z_plateau_interne   = 35;     // Reglable de 35 a 120 mm selon la hauteur du rechaud

// E. Bouchon-couvercle isole
couv_diam_ext       = 400;
couv_jupe_diam      = 380;
couv_jupe_h         = 12;
couv_caisson_h      = 42;
couv_tole_ep        = 1.0;

// F. Clapet
// --- Dimensions du clapet (plus large et plus haut pour le recouvrement) ---
recouvrement_lat  = 20;   // Debord de chaque cote (total = +50 mm)
recouvrement_haut = 20;   // Debord en haut pour loger la vis papillon
recouvrement_bas  = 0;   // Debord en bas (ajustable)
clapet_ep         = 1.5;  // Epaisseur aluminium (mm)

clapet_larg = ouverture_larg + 2 * recouvrement_lat;            // 320 mm
clapet_haut = ouverture_haut + recouvrement_haut + recouvrement_bas; // 155 mm

// --- Percages et encoches de fixation ---
vis_diam       = 6.5;   // Passage libre pour vis M6
encoche_haut_h = 18;    // Hauteur du trou oblong haut (jeu pour serrage/reglage)
encoche_bas_h  = 22;    // Profondeur des 2 encoches ouvertes en bas (en U)
marge_vis_lat  = 12;    // Distance des vis basses par rapport au bord lateral
z_vis_bas      = 12;    // Hauteur de la butee des encoches basses
z_vis_haut     = clapet_haut - 15; // Position vis papillon (haut centre)

// --- Zone de decoupe gaz indicative (bas centre, a ajuster a la cisaille) ---
afficher_decoupe_gaz = true;
decoupe_gaz_larg     = 60;
decoupe_gaz_haut     = 45;

// ============================================================================
// 2. MODULES 2D A PLAT (DECOUPE LASER / TRACAGE MANUEL DXF)
// ============================================================================

// 2.1 Virole cuve bain-marie developpee + trou vidange 1" (Ø 33 mm)
module tole_2d_cuve_virole() {
    L = PI * cuve_diam_neutre;
    difference() {
        square([L, h_virole_cuve]);
        translate([L / 2, z_vidange_rel])
        circle(d = 33);
    }
}

// 2.2 Disque fond de cuve + anneau rebord superieur
module tole_2d_cuve_fond() {
    circle(d = cuve_diam_ext);
    translate([cuve_diam_ext + 30, 0])
    difference() {
        circle(d = rebord_diam_ext);
        circle(d = cuve_diam_int);
    }
}

// 2.3 Virole cheminee-jupe developpee
// Trou vidange Ø 38 mm au centre (+Y) et deux demi-encoches (180 x 195 mm) aux bouts (-Y)
module tole_2d_cheminee() {
    L = PI * cheminee_diam_neutre;
    z_trou_chem = (z_fond_cuve + z_vidange_rel) - z_bas_cheminee; // 275 mm
    difference() {
        square([L, h_virole_cheminee]);
        // Trou passe-paroi vidange 1" au centre
        translate([L / 2, z_trou_chem])
        circle(d = 38);
        // Demi-encoche gauche (180 x 195 mm)
        translate([-0.5, -0.5])
        square([ouverture_larg / 2 + 0.5, ouverture_haut + 0.5]);
        // Demi-encoche droite (180 x 195 mm)
        translate([L - ouverture_larg / 2, -0.5])
        square([ouverture_larg / 2 + 0.5, ouverture_haut + 0.5]);
    }
}

// ============================================================================
// 1. GEOMETRIE 2D (EXPORTABLE EN DXF / SVG)
// ============================================================================
module clapet_2d() {
    difference() {
        // Plaque principale (coins superieurs legerement arrondis)
        hull() {
            translate([0, 0]) square([clapet_larg, 20]);
            translate([8, clapet_haut - 8]) circle(r = 8);
            translate([clapet_larg - 8, clapet_haut - 8]) circle(r = 8);
        }

        // 1. Encoche / trou oblong en haut au centre (vis papillon M6)
        hull() {
            translate([clapet_larg / 2, z_vis_haut - encoche_haut_h / 2]) circle(d = vis_diam);
            translate([clapet_larg / 2, z_vis_haut + encoche_haut_h / 2]) circle(d = vis_diam);
        }

        // 2. Deux encoches basses ouvertes vers le bas (emboitement sur vis non serrees)
        for (x_vis = [marge_vis_lat, clapet_larg - marge_vis_lat]) {
            hull() {
                translate([x_vis, -1]) circle(d = vis_diam);
                translate([x_vis, encoche_bas_h]) circle(d = vis_diam);
            }
        }

        // 3. Decoupe indicative passage venturi / arrivees de gaz (a ajuster a la cisaille)
        if (afficher_decoupe_gaz) {
            hull() {
                translate([clapet_larg / 2 - decoupe_gaz_larg / 2 + 10, -1])
                    square([decoupe_gaz_larg - 20, 2]);
                translate([clapet_larg / 2 - decoupe_gaz_larg / 2 + 10, decoupe_gaz_haut - 10])
                    circle(r = 10);
                translate([clapet_larg / 2 + decoupe_gaz_larg / 2 - 10, decoupe_gaz_haut - 10])
                    circle(r = 10);
            }
        }
    }
}

// ============================================================================
// 2. GEOMETRIE 3D (AVEC VISSERIE DE REPRESENTATION)
// ============================================================================
module clapet_3d() {
    // Plaque aluminium
    color("Silver")
    linear_extrude(height = clapet_ep)
    clapet_2d();

    // Representation de la vis papillon (haut centre)
    color("DarkGoldenrod")
    translate([clapet_larg / 2, z_vis_haut, clapet_ep]) {
        cylinder(h = 12, d = 6);
        translate([0, 0, 10]) {
            cylinder(h = 6, d = 12);
            // Ailes du papillon
            translate([-16, -2.5, 2]) cube([32, 5, 10]);
        }
    }

    // Representation des 2 vis guides basses (non serrees)
    color("DimGray")
    for (x_vis = [marge_vis_lat, clapet_larg - marge_vis_lat]) {
        translate([x_vis, z_vis_bas, clapet_ep]) {
            cylinder(h = 10, d = 6);
            translate([0, 0, 8]) cylinder(h = 4, d = 11); // Tete / rondelle d'arret
        }
    }
}

// 2.4 Disque porte-rechaud interieur perfore + bande de rebord
module tole_2d_plateau_rechaud() {
    // Disque Ø 380 mm avec trous d'air et 4 trous M12 (Ø 12.5 mm)
    difference() {
        circle(d = plateau_diam);
        for (r = [0, 65, 115], a = [0 : 45 : 315]) {
            rotate([0, 0, a]) translate([r, 0]) circle(d = 12.5);
        }
        for (a = [45 : 90 : 315]) {
            rotate([0, 0, a]) translate([142, 0]) circle(d = 12.5);
        }
    }
    // Virole rebord peripherique (H = 10 mm)
    translate([-plateau_diam / 2, -plateau_diam / 2 - 30])
    square([PI * (plateau_diam - 1.5), rebord_plateau_h]);
}

// 2.5 Pieces 2D du bouchon-couvercle isole
module tole_2d_couvercle() {
    // A. Disque superieur Ø 484 mm avec encoche sonde (8 x 10 mm)
    difference() {
        circle(d = couv_diam_ext);
        translate([couv_diam_ext / 2 - 8, -5])
        square([12, 10]);
    }
    // B. Anneau inferieur de fermeture (Ø 484 / Ø 464 mm)
    translate([couv_diam_ext + 25, 0])
    difference() {
        circle(d = couv_diam_ext);
        circle(d = couv_jupe_diam);
    }
    // C. Ame isolante circulaire (Ø 458 mm, ep. 40 mm)
    translate([2 * (couv_diam_ext + 25), 0])
    circle(d = couv_jupe_diam - 6);
    // D. Virole exterieure couvercle (H = 42 mm)
    translate([-couv_diam_ext / 2, -couv_diam_ext / 2 - 30])
    square([PI * (couv_diam_ext - couv_tole_ep), couv_caisson_h]);
    // E. Jupe d'emboitement inferieure (H = 12 mm)
    translate([-couv_diam_ext / 2, -couv_diam_ext / 2 - 60])
    square([PI * (couv_jupe_diam - couv_tole_ep), couv_jupe_h]);
}

// 2.6 Plats de renfort, reglette, pattes-entretoises, pieds et feuillards
module toles_2d_pattes_renforts() {
    // A. 2 plats de renfort sous fond de cuve (360 x 20 mm)
    for (i = [0 : 1]) {
        translate([i * 380, 0]) square([360, 20]);
    }
    // B. 1 reglette inox graduee interieure (220 x 24 mm)
    translate([760, 0]) square([220, 24]);

    // C. 8 pattes-entretoises Z (65 x 20 mm)
    for (i = [0 : 7]) {
        translate([i * 75, 40]) square([65, 20]);
    }
    // D. 4 pieds de jupe (85 x 25 mm) + 4 patins au sol (35 x 25 mm)
    for (i = [0 : 3]) {
        translate([i * 95, 75]) square([85, 25]);
        translate([400 + i * 45, 75]) square([35, 25]);
    }
    // E. 3 feuillards de serrage isolant (1850 x 14 mm)
    for (i = [0 : 2]) {
        translate([0, 115 + i * 25]) square([1850, 14]);
    }
}

// ============================================================================
// 3. SOUS-ENSEMBLES 3D (ASSEMBLAGE & VUE ECLATEE)
// ============================================================================

module piece_3d_pieds_m12(eclate_ecrous = 0) {
    color("Gainsboro")
    for (a = [45 : 90 : 315]) {
        rotate([0, 0, a])
        translate([142, 0, 0]) {
            cylinder(h = z_plateau_interne + 12, d = 12); // Tige filetee M12
            cylinder(h = 4, d = 26);                        // Patin au sol
            // Contre-ecrou inferieur
            translate([0, 0, z_plateau_interne - 8 - eclate_ecrous * 0.3])
            cylinder(h = 8, d = 20, $fn = 6);
            // Ecrou superieur
            translate([0, 0, z_plateau_interne + 3 + eclate_ecrous * 0.6])
            cylinder(h = 8, d = 20, $fn = 6);
        }
    }
}

module piece_3d_disque_rechaud() {
    color("Silver") {
        linear_extrude(height = plateau_ep)
        difference() {
            circle(d = plateau_diam);
            for (r = [0, 65,115], a = [0 : 45 : 315]) {
                rotate([0, 0, a]) translate([r, 0]) circle(d = 12.5);
            }
            for (a = [45 : 90 : 315]) {
                rotate([0, 0, a]) translate([142, 0]) circle(d = 12.5);
            }
        }
        difference() {
            cylinder(h = rebord_plateau_h, d = plateau_diam);
            translate([0, 0, -1]) cylinder(h = rebord_plateau_h + 2, d = plateau_diam - 6);
        }
    }
}

module piece_3d_cheminee_et_pieds() {
    color("SlateGray") {
        translate([0, 0, z_bas_cheminee])
        difference() {
            cylinder(h = h_virole_cheminee, d = cheminee_ext_diam);
            translate([0, 0, -1])
            cylinder(h = h_virole_cheminee + 2, d = cheminee_int_diam);
            // Decoupe frontale (-Y)
            translate([-ouverture_larg / 2, -cheminee_ext_diam, -1])
            cube([ouverture_larg, cheminee_ext_diam, ouverture_haut + 1]);
            // Percage passage vidange 1" (+Y)
            translate([0, 0, (z_fond_cuve + z_vidange_rel) - z_bas_cheminee])
            rotate([-90, 0, 0])
            cylinder(h = cheminee_ext_diam, d = 38);
        }
        // 4 pieds courts integres soudes au ras de la cheminee
        for (a = [35, 145, 212, 328]) {
            rotate([0, 0, a])
            translate([cheminee_ext_diam / 2 - 3, -12.5, 0]) {
                cube([18, 25, z_bas_cheminee + 50]);
                translate([-2, -5, 0]) cube([25, 35, 4]);
            }
        }
    }
}

// ============================================================================
// GEOMETRIE 3D (AVEC VISSERIE DE REPRESENTATION)
// ============================================================================
module clapet_3d() {
    // Plaque aluminium
    color("Silver")
    linear_extrude(height = clapet_ep)
    clapet_2d();

    // Representation de la vis papillon (haut centre)
    color("DarkGoldenrod")
    translate([clapet_larg / 2, z_vis_haut, clapet_ep]) {
        cylinder(h = 12, d = 6);
        translate([0, 0, 10]) {
            cylinder(h = 6, d = 12);
            // Ailes du papillon
            translate([-16, -2.5, 2]) cube([32, 5, 10]);
        }
    }

    // Representation des 2 vis guides basses (non serrees)
    color("DimGray")
    for (x_vis = [marge_vis_lat, clapet_larg - marge_vis_lat]) {
        translate([x_vis, z_vis_bas, clapet_ep]) {
            cylinder(h = 10, d = 6);
            translate([0, 0, 8]) cylinder(h = 4, d = 11); // Tete / rondelle d'arret
        }
    }
}

module piece_3d_cuve_bain_marie() {
    color("RoyalBlue") {
        // Virole + fond plat
        difference() {
            cylinder(h = h_virole_cuve, d = cuve_diam_ext);
            translate([0, 0, cuve_ep])
            cylinder(h = cuve_hauteur_int + 1, d = cuve_diam_int);
            // Percage vidange 1" (+Y)
            translate([0, 0, z_vidange_rel])
            rotate([-90, 0, 0])
            cylinder(h = cuve_diam_ext, d = 33);
        }
        // Rebord superieur plat (Ø 486 / 470 mm)
        translate([0, 0, h_virole_cuve - 3])
        difference() {
            cylinder(h = 3, d = rebord_diam_ext);
            translate([0, 0, -1]) cylinder(h = 5, d = cuve_diam_int);
        }
        // 2 plats de renfort sous le fond
        for (sx = [-1, 1]) {
            translate([sx * 110 - 10, -180, -6])
            cube([20, 360, 6]);
        }
        // Reglette inox graduee interieure (cote +X)
        color("LightSteelBlue")
        translate([cuve_diam_int / 2 - 3, -12, cuve_ep + 50])
        cube([2, 24, 220]);
        // 8 pattes-entretoises vers cheminee (4 hautes, 4 basses)
        color("SteelBlue")
        for (z_patte = [15, h_virole_cuve - 35], a = [45 : 90 : 315]) {
            rotate([0, 0, a])
            translate([cuve_diam_ext / 2, -10, z_patte])
            cube([espace_fumees, 20, 18]);
        }
    }
}

module piece_3d_isolation_et_feuillards() {
    h_isol = (z_haut_cheminee - 5) - z_debut_isolant;
    z_v_rel = (z_fond_cuve + z_vidange_rel) - z_debut_isolant;

    // Laine de roche 40 mm
    color("Gold", 0.92)
    difference() {
        cylinder(h = h_isol, d = diam_ext_total - 2);
        translate([0, 0, -1]) cylinder(h = h_isol + 2, d = cheminee_ext_diam);
        translate([0, 0, z_v_rel]) rotate([-90, 0, 0]) cylinder(h = diam_ext_total, d = 44);
    }
    // Pare-vapeur aluminium exterieur
    color("LightSlateGray")
    difference() {
        cylinder(h = h_isol, d = diam_ext_total);
        translate([0, 0, -1]) cylinder(h = h_isol + 2, d = diam_ext_total - 2);
        translate([0, 0, z_v_rel]) rotate([-90, 0, 0]) cylinder(h = diam_ext_total, d = 44);
    }
    // 3 feuillards metalliques de serrage
    color("DimGray")
    for (z_f = [25, h_isol / 2, h_isol - 25]) {
        translate([0, 0, z_f])
        difference() {
            cylinder(h = 14, d = diam_ext_total + 3);
            translate([0, 0, -1]) cylinder(h = 16, d = diam_ext_total - 1);
        }
    }
}

module piece_3d_vidange_1_pouce() {
    color("DarkGoldenrod")
    rotate([-90, 0, 0]) {
        // Passe-paroi filete 1" (DN25)
        cylinder(h = (diam_ext_total - cuve_diam_int) / 2 + 35, d = 33);
        // Vanne a boisseau spherique 1" + embout cannele Ø 25 mm
        translate([0, 0, (diam_ext_total - cuve_diam_int) / 2 + 35]) {
            sphere(d = 46);
            cylinder(h = 45, d = 26);
            color("Crimson") translate([0, -35, 16]) cube([6, 70, 10]); // Manette
        }
    }
}

module piece_3d_couvercle_isole(eclate_couches = 0) {
    // 1. Jupe d'emboitement + anneau inferieur
    color("SteelBlue")
    translate([0, 0, -couv_jupe_h]) {
        difference() {
            cylinder(h = couv_jupe_h, d = couv_jupe_diam);
            translate([0, 0, -1]) cylinder(h = couv_jupe_h + 2, d = couv_jupe_diam - 4);
        }
        translate([0, 0, couv_jupe_h - 1])
        difference() {
            cylinder(h = 1, d = couv_diam_ext);
            translate([0, 0, -1]) cylinder(h = 3, d = couv_jupe_diam);
        }
    }
    // 2. Ame isolante 40 mm
    color("Gold", 0.9)
    translate([0, 0, 1 + eclate_couches])
    cylinder(h = couv_caisson_h - 2, d = couv_jupe_diam - 6);

    // 3. Caisson superieur + encoche sonde + poignee
    translate([0, 0, 2 * eclate_couches]) {
        difference() {
            union() {
                color("SteelBlue") cylinder(h = couv_caisson_h, d = couv_diam_ext);
                color("DimGray") translate([0, 0, couv_caisson_h + 16]) {
                    difference() {
                        cube([22, 110, 32], center = true);
                        cube([26, 84, 20], center = true);
                    }
                }
            }
            // Evidement interieur caisson (laisse paroi 1 mm)
            translate([0, 0, -1])
            cylinder(h = couv_caisson_h, d = couv_diam_ext - 2 * couv_tole_ep);
            // Encoche passage gaine sonde thermique
            translate([couv_diam_ext / 2 - 8, -5, -1])
            cube([12, 10, 12]);
        }
    }
}

// ============================================================================
// 4. SELECTEUR DE VUE PRINCIPAL
// ============================================================================

if (mode_affichage == "assemblage") {
    // Organes internes non coupes (visibles dans la coupe des enveloppes)
    piece_3d_pieds_m12(0);
    translate([0, 0, z_plateau_interne]) piece_3d_disque_rechaud();
    translate([0, cuve_diam_int / 2, z_fond_cuve + z_vidange_rel]) piece_3d_vidange_1_pouce();
    if (afficher_couvercle) {
        translate([0, 0, z_bord_cuve]) piece_3d_couvercle_isole(0);
    }

    // Enveloppes principales (coupees a 180 deg si coupe_enveloppes = true)
    difference() {
        union() {
            piece_3d_cheminee_et_pieds();
            translate([clapet_larg / 2, -(cheminee_ext_diam / 2), z_bas_cheminee]) rotate([90,0,180]) clapet_3d();
            translate([0, 0, z_fond_cuve]) piece_3d_cuve_bain_marie();
            translate([0, 0, z_debut_isolant]) piece_3d_isolation_et_feuillards();
        }
        if (coupe_enveloppes) {
            translate([-400, -400, -10]) cube([400, 800, 750]);
        }
    }
}

else if (mode_affichage == "eclate") {
    // 1. 4 pieds filetes M12 au sol
    piece_3d_pieds_m12(20);

    // 2. Disque porte-rechaud souleve au-dessus des tiges M12
    translate([0, 0, z_plateau_interne + ecart_eclate * 0.75])
    piece_3d_disque_rechaud();

    // 3. Jupe-cheminee soulevee au-dessus du disque
    translate([0, 0, ecart_eclate * 1.8])
    piece_3d_cheminee_et_pieds();
    translate([clapet_larg / 2, -(cheminee_ext_diam / 2) - ecart_eclate, ecart_eclate * 1.8]) rotate([90,0,180]) clapet_3d();

    // 4. Cuve bain-marie soulevee au-dessus de la cheminee
    z_cuve_ec = ecart_eclate * 1.8 + h_virole_cheminee + ecart_eclate;
    translate([0, 0, z_cuve_ec])
    piece_3d_cuve_bain_marie();

    // 5. Vanne de vidange 1" decalee vers l'arriere (+Y) en face de son percage
    translate([0, cuve_diam_int / 2 + ecart_eclate, z_cuve_ec + z_vidange_rel])
    piece_3d_vidange_1_pouce();

    // 6. Isolation + pare-vapeur + feuillards souleves au-dessus de la cuve
    z_isol_ec = z_cuve_ec + h_virole_cuve + ecart_eclate;
    translate([0, 0, z_isol_ec])
    piece_3d_isolation_et_feuillards();

    // 7. Bouchon-couvercle isole eclate en couches tout en haut
    z_couv_ec = z_isol_ec + (z_haut_cheminee - z_debut_isolant) + ecart_eclate;
    translate([0, 0, z_couv_ec])
    piece_3d_couvercle_isole(35);
}

// --- MODES 2D A PLAT POUR EXPORT DXF / SVG ---

else if (mode_affichage == "2d_cuve_virole") {
    tole_2d_cuve_virole();
}
else if (mode_affichage == "2d_cuve_fond") {
    tole_2d_cuve_fond();
}
else if (mode_affichage == "2d_cheminee") {
    tole_2d_cheminee();
    translate([0,610]) clapet_2d();
}
else if (mode_affichage == "2d_plateau_rechaud") {
    tole_2d_plateau_rechaud();
}
else if (mode_affichage == "2d_couvercle") {
    tole_2d_couvercle();
}
else if (mode_affichage == "2d_pattes_renforts") {
    toles_2d_pattes_renforts();
}
else if (mode_affichage == "2d_toutes_toles") {
    // Planche complete regroupee avec espacement de 35 mm entre sous-ensembles
    translate([0, 0])    tole_2d_cuve_virole();
    translate([0, 340])  tole_2d_cheminee();

    translate([1660, 240]) tole_2d_cuve_fond();
    translate([1850, 740]) tole_2d_plateau_rechaud();

    translate([250, 1220]) tole_2d_couvercle();
    translate([0, 1520])   toles_2d_pattes_renforts();
}