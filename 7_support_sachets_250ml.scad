// ============================================================================
// PLAN : SUPPORT TOLE PERFOREE & CLOISONS EMBOITEES — SACHETS PE 250 mL
// Fichier : 7_support_sachets_250ml.scad (100% ASCII)
// Adapte au panier Ø_int = 364 mm / cuve Ø_int = 385 x H_int = 327 mm (-12 mm couvercle)
// ============================================================================
// CONCEPTION DECOUPE LASER INOX 304 (ep. 1.5 mm) — QUASI ZERO SOUDURE :
//   1. FOND PERFORE HAUT DEBIT (ep. 1.5 mm, Ø 360 mm) :
//      - Maille quinconce de trous Ø 12 mm (pas 16 mm -> ~51% de vide) :
//        l'eau chaude monte librement sous chaque sachet, mais aucun sachet
//        ne peut passer au travers ni s'affaisser.
//   2. CLOISONS EMBOITEES A MI-BOIS ET AJOURÉES (ep. 1.5 mm, H = 85 mm) :
//      - 3 lames longitudinales + 9 lames transversales + 4 lames lateraux/extremites
//        emboitees par encoches laser (1.6 mm) sans aucune soudure interne !
//      - Chaque cloison est percee d'ouies de circulation Ø 20 mm au centre de
//        chaque alveole pour assurer la convection horizontale de l'eau entre
//        tous les sachets.
//      - Bords superieurs droits et lisses (zero pointe, zero fil saillant).
//   3. MAINTIEN PERIPHERIQUE & EMPILAGE 2 ETAGES (44 sachets = 11,0 L) :
//      - 4 montants-cornieres peripheriques (H = 146 mm) soudes par 4 points
//        sur le cerceau/fond, avec pion de centrage lisse sur la couronne externe
//        (loin des sachets).
//
// MODE D'EMPLOI :
//   - mode_affichage = "double_etage" : 2 etages empiles (44 sachets = 11,0 L)
//   - mode_affichage = "simple_etage" : 1 etage seul (22 sachets = 5,5 L)
//   - mode_affichage = "structure"    : Toles inox seules (sans sachets ni cuve)
//   - mode_affichage = "2d_debits"    : Planche 2D complete pour decoupe laser DXF
// ============================================================================

mode_affichage   = "structure"; // "double_etage", "simple_etage", "structure", "2d_debits"
afficher_sachets = true;           // true = affiche les sachets PE 250 mL remplis
afficher_cuve    = true;           // true = affiche cuve 385x327 & couvercle -12 mm

$fn = 48;

// ----------------------------------------------------------------------------
// 1. PARAMETRES DIMENSIONNELS VERROUILLES (en mm)
// ----------------------------------------------------------------------------
cuve_diam_int         = 385.0;
cuve_hauteur_int      = 327.0;
enfoncement_couvercle = 12.0; // Hauteur utile max = 315.0 mm
panier_fond_z         = 15.0;  // Hauteur utile au-dessus du fond panier = 300.0 mm

support_diam_ext      = 360.0; // Jeu radial 2 mm dans panier Ø_int = 364 mm
r_sup                 = support_diam_ext / 2.0; // 180.0 mm
ep_tole               = 1.5;   // Tole Inox 304 alimentaire ep. 1.5 mm
jeu_encoche           = 0.2;   // Largeur encoche laser = 1.7 mm pour tole 1.5 mm
larg_encoche          = ep_tole + jeu_encoche;

// Calibrage gaine polyethylène standard Senegal : 100 mm a plat
alveole_largeur       = 102.0; // 96 mm rempli + 6 mm jeu de glissement
alveole_pas           = 33.0;  // 31.5 mm libres + 1.5 mm tole -> lame d'eau des 2 cotes
hauteur_cloison       = 85.0;  // Hauteur des parois ajourees (haut 100% ouvert)
hauteur_etage         = 146.0; // Hauteur d'empilage (2 etages = 292 mm <= 300 mm dispo)
hauteur_sachet        = 142.0; // Hauteur sachet 250 mL rempli

// ============================================================================
// 2. CALEPINAGE DES 22 ALVEOLES PAR ETAGE [x, y, angle_deg]
// ============================================================================
alveoles_22 = [
    // Colonne centrale gauche (8 sachets)
    for (i = [0 : 7]) [-alveole_largeur/2, (-3.5 + i) * alveole_pas, 0],
    // Colonne centrale droite (8 sachets)
    for (i = [0 : 7]) [ alveole_largeur/2, (-3.5 + i) * alveole_pas, 0],
    // Extremites haute et basse (2 sachets)
    [0,  4.5 * alveole_pas, 0],
    [0, -4.5 * alveole_pas, 0],
    // Flanc gauche tourne a 90 deg (2 sachets)
    [-(alveole_largeur + 0.5 * alveole_pas), 0, 90],
    [-(alveole_largeur + 1.5 * alveole_pas), 0, 90],
    // Flanc droit tourne a 90 deg (2 sachets)
    [ (alveole_largeur + 0.5 * alveole_pas), 0, 90],
    [ (alveole_largeur + 1.5 * alveole_pas), 0, 90]
];

// ============================================================================
// 3. PROFILS 2D LASER (FOND PERFORE + CLOISONS A ENCOCHES ET OUIES)
// ============================================================================

// A. Disque de fond perfore Ø 360 mm (trous Ø 12 mm quinconce + 4 mortaises de pieds)
module fond_perfore_2d() {
    difference() {
        circle(d = support_diam_ext);

        // Maille quinconce de trous Ø 12 mm (pas X = 16 mm, pas Y = 14 mm -> ~50% vide)
        pas_x = 16.0;
        pas_y = 14.0;
        for (iy = [-12 : 12]) {
            y = iy * pas_y;
            decal_x = (abs(iy) % 2 == 1) ? pas_x / 2.0 : 0.0;
            for (ix = [-11 : 11]) {
                x = ix * pas_x + decal_x;
                // Garde une couronne pleine de 8 mm au bord exterieur pour la rigidite
                if (sqrt(x*x + y*y) <= r_sup - 12.0) {
                    translate([x, y]) circle(d = 12.0);
                }
            }
        }

        // 4 mortaises peripheriques (10 x 2 mm) a 45/135/225/315 deg pour tenons des 4 pieds
        for (a = [45, 135, 225, 315]) {
            rotate([0, 0, a])
            translate([r_sup - 5.0, 0])
            square([2.2, 10.2], center = true);
        }
    }
}

// B. Cloison longitudinale centrale ou laterale (L = 264 mm, H = 85 mm)
//    Encoches par le HAUT (pour recevoir les 9 lames transversales) + ouies Ø 22 mm
module cloison_longitudinale_2d(est_laterale = false) {
    L = 8 * alveole_pas; // 264.0 mm (de Y = -132 a +132 mm)
    difference() {
        // Rectangle avec coins superieurs adoucis (rayon 4 mm)
        hull() {
            translate([-L/2 + 1, 0]) square([L - 2, 10]);
            translate([-L/2 + 4, hauteur_cloison - 4]) circle(r = 4);
            translate([ L/2 - 4, hauteur_cloison - 4]) circle(r = 4);
        }

        // 9 encoches descendant depuis le haut (profondeur 43 mm) au pas de 33 mm
        for (i = [-4 : 4]) {
            translate([i * alveole_pas - larg_encoche/2, hauteur_cloison - 43.0])
            square([larg_encoche, 44.0]);
        }

        // Si cloison laterale (X = +-102 mm), 2 encoches supplementaires a Y = +-51 mm
        // pour emboiter les traverses des flancs a 90 deg
        if (est_laterale) {
            for (sy = [-1, 1]) {
                translate([sy * alveole_largeur/2 - larg_encoche/2, hauteur_cloison - 43.0])
                square([larg_encoche, 44.0]);
            }
        }

        // 8 larges ouies de circulation d'eau (Ø 20 mm) centrees dans chaque alveole
        for (i = [0 : 7]) {
            xc = (-3.5 + i) * alveole_pas;
            translate([xc, 36.0]) circle(d = 20.0);
        }
    }
}

// C. Cloison transversale (L = 204 mm pour les 2 colonnes centrales, H = 85 mm)
//    Encoches par le BAS (pour s'emboiter sur les 3 cloisons longitudinales) + ouies Ø 24 mm
module cloison_transversale_2d(est_bord_extremite = false) {
    L = 2 * alveole_largeur; // 204.0 mm (de X = -102 a +102 mm)
    difference() {
        hull() {
            translate([-L/2 + 1, 0]) square([L - 2, 10]);
            translate([-L/2 + 4, hauteur_cloison - 4]) circle(r = 4);
            translate([ L/2 - 4, hauteur_cloison - 4]) circle(r = 4);
        }

        // 3 encoches montant depuis le bas (profondeur 42.5 mm) a X = -102, 0, +102 mm
        for (xl = [-alveole_largeur, 0, alveole_largeur]) {
            translate([xl - larg_encoche/2, -1.0])
            square([larg_encoche, 43.5]);
        }

        // Si traverse a Y = +-132 mm (bord des sachets haut/bas), 2 encoches hautes a X = +-51 mm
        if (est_bord_extremite) {
            for (sx = [-1, 1]) {
                translate([sx * alveole_largeur/2 - larg_encoche/2, hauteur_cloison - 43.0])
                square([larg_encoche, 44.0]);
            }
        }

        // 2 grandes ouies oblongues de circulation d'eau (56 x 28 mm) par colonne
        for (col = [-1, 1]) {
            hull() {
                translate([col * alveole_largeur/2 - 14, 38.0]) circle(d = 26.0);
                translate([col * alveole_largeur/2 + 14, 38.0]) circle(d = 26.0);
            }
        }
    }
}

// D. Petites lames des sachets d'extremite (haut/bas) et des flancs (gauche/droite)
module lame_extremite_long_2d() {
    // Relie Y = 132 a Y = 165 mm (L = 36 mm) a X = +-51 mm
    L = alveole_pas + 6.0;
    difference() {
        hull() {
            square([L, 10]);
            translate([3, hauteur_cloison - 3]) circle(r = 3);
            translate([L - 3, hauteur_cloison - 3]) circle(r = 3);
        }
        // Encoche basse a l'endroit de la traverse Y = 132 mm
        translate([3.0 - larg_encoche/2, -1.0]) square([larg_encoche, 43.5]);
        // Encoche haute au bout Y = 165 mm
        translate([3.0 + alveole_pas - larg_encoche/2, hauteur_cloison - 43.0]) square([larg_encoche, 44.0]);
    }
}

module lame_extremite_trans_2d() {
    // Ferme le bout Y = +-165 mm (L = 108 mm)
    L = alveole_largeur + 6.0;
    difference() {
        hull() {
            translate([-L/2, 0]) square([L, 10]);
            translate([-L/2 + 3, hauteur_cloison - 3]) circle(r = 3);
            translate([ L/2 - 3, hauteur_cloison - 3]) circle(r = 3);
        }
        for (sx = [-1, 1]) {
            translate([sx * alveole_largeur/2 - larg_encoche/2, -1.0])
            square([larg_encoche, 43.5]);
        }
        hull() {
            translate([-14, 38.0]) circle(d = 26.0);
            translate([ 14, 38.0]) circle(d = 26.0);
        }
    }
}

module lame_flanc_trans_2d() {
    // Relie X = 102 a X = 168 mm (L = 69 mm) a Y = +-51 mm
    L = 2 * alveole_pas + 6.0;
    difference() {
        hull() {
            square([L, 10]);
            translate([3, hauteur_cloison - 3]) circle(r = 3);
            translate([L - 3, hauteur_cloison - 3]) circle(r = 3);
        }
        // Encoche basse a X = 102 mm
        translate([3.0 - larg_encoche/2, -1.0]) square([larg_encoche, 43.5]);
        // 2 encoches hautes a X = 135 et 168 mm
        for (k = [1 : 2]) {
            translate([3.0 + k * alveole_pas - larg_encoche/2, hauteur_cloison - 43.0])
            square([larg_encoche, 44.0]);
        }
    }
}

module lame_flanc_long_2d() {
    // Separe et ferme les 2 sachets de chaque flanc (L = 108 mm)
    L = alveole_largeur + 6.0;
    difference() {
        hull() {
            translate([-L/2, 0]) square([L, 10]);
            translate([-L/2 + 3, hauteur_cloison - 3]) circle(r = 3);
            translate([ L/2 - 3, hauteur_cloison - 3]) circle(r = 3);
        }
        for (sy = [-1, 1]) {
            translate([sy * alveole_largeur/2 - larg_encoche/2, -1.0])
            square([larg_encoche, 43.5]);
        }
        hull() {
            translate([-14, 38.0]) circle(d = 26.0);
            translate([ 14, 38.0]) circle(d = 26.0);
        }
    }
}

// E. Montant peripherique d'empilage (4 pieces, H = 146 mm, largeur 16 mm)
module montant_empilage_2d() {
    difference() {
        union() {
            // Corps principal (16 x 146 mm) avec sommet arrondi lisse
            hull() {
                square([16, 138]);
                translate([8, 146 - 8]) circle(r = 8);
            }
            // Tenon bas (10 x 4 mm) s'inserant dans la mortaise du fond perfore
            translate([3, -4]) square([10, 4]);
        }
        // Trou Ø 6 mm d'allegement et de passage d'eau
        translate([8, 115]) circle(d = 6);
    }
}

// ============================================================================
// 4. PLANCHE 2D COMPLETE POUR EXPORT DXF LASER ("2d_debits")
// ============================================================================
module planche_dxf_2d() {
    // 1. Disque de fond perfore Ø 360 mm (1 piece)
    translate([190, 190]) fond_perfore_2d();

    // 2. 3 Cloisons longitudinales (1 centrale + 2 laterales)
    translate([530, 10]) cloison_longitudinale_2d(false);
    translate([530, 105]) cloison_longitudinale_2d(true);
    translate([530, 200]) cloison_longitudinale_2d(true);

    // 3. 9 Cloisons transversales (7 courantes + 2 de bord d'extremite)
    for (i = [0 : 4]) {
        translate([800, 10 + i * 92]) cloison_transversale_2d(false);
    }
    for (i = [0 : 1]) {
        translate([1020, 10 + ((i+2) * 92)]) cloison_transversale_2d(false);
    }
    translate([1020, 10 ]) cloison_transversale_2d(true);
    translate([1020, 10 + 92]) cloison_transversale_2d(true);

    // 4. Lames extremites (4 longues + 2 transversales) & flancs (4 transversales + 4 longues)
    for (i = [0 : 3]) translate([400 + i * 45, 300]) lame_extremite_long_2d();
    for (i = [0 : 1]) translate([180 + i * 120, 400]) lame_extremite_trans_2d();
    for (i = [0 : 3]) translate([380 + i * 75, 400]) lame_flanc_trans_2d();
    for (i = [0 : 3]) translate([250 + i * 120, 500]) lame_flanc_long_2d();

    // 5. 4 Montants peripheriques d'empilage
    for (i = [0 : 3]) translate([10 + i * 24, 400]) montant_empilage_2d();
}

// ============================================================================
// 5. ASSEMBLAGE 3D D'UN ETAGE COMPLET
// ============================================================================
module extrusion_tole(ep = ep_tole) {
    linear_extrude(height = ep) children();
}

module support_un_etage_3d() {
    color("LightSteelBlue") {
        // 1. Fond perfore Ø 360 mm (Z = 0..1.5 mm)
        extrusion_tole() fond_perfore_2d();

        // 2. 3 Cloisons longitudinales posees sur le fond (Z = 1.5 mm)
        translate([0, 0, ep_tole]) {
            rotate([90, 0, 90]) translate([0, 0, -ep_tole/2])
            extrusion_tole() cloison_longitudinale_2d(false);

            for (sx = [-1, 1]) {
                translate([sx * alveole_largeur, 0, 0])
                rotate([90, 0, 90]) translate([0, 0, -ep_tole/2])
                extrusion_tole() cloison_longitudinale_2d(true);
            }
        }

        // 3. 9 Cloisons transversales emboitees (Z = 1.5 mm)
        translate([0, 0, ep_tole]) {
            for (i = [-4 : 4]) {
                est_bord = (abs(i) == 4);
                translate([0, i * alveole_pas, 0])
                rotate([90, 0, 0]) translate([0, 0, -ep_tole/2])
                extrusion_tole() cloison_transversale_2d(est_bord);
            }
        }

        // 4. Extremites haut & bas (Y = +-132..165 mm)
        translate([0, 0, ep_tole]) {
            for (sy = [-1, 1]) {
                for (sx = [-1, 1]) {
                    translate([sx * alveole_largeur/2, sy * (4 * alveole_pas - 3.0), 0])
                    rotate([90, 0, sy > 0 ? 90 : -90]) translate([0, 0, -ep_tole/2])
                    extrusion_tole() lame_extremite_long_2d();
                }
                translate([0, sy * 5 * alveole_pas, 0])
                rotate([90, 0, 0]) translate([0, 0, -ep_tole/2])
                extrusion_tole() lame_extremite_trans_2d();
            }
        }

        // 5. Flancs gauche & droit (X = +-102..168 mm)
        translate([0, 0, ep_tole]) {
            for (sx = [-1, 1]) {
                for (sy = [-1, 1]) {
                    translate([sx * (alveole_largeur - 3.0), sy * alveole_largeur/2, 0])
                    rotate([90, 0, sx > 0 ? 0 : 180]) translate([0, 0, -ep_tole/2])
                    extrusion_tole() lame_flanc_trans_2d();
                }
                for (k = [1 : 2]) {
                    translate([sx * (alveole_largeur + k * alveole_pas), 0, 0])
                    rotate([90, 0, 90]) translate([0, 0, -ep_tole/2])
                    extrusion_tole() lame_flanc_long_2d();
                }
            }
        }

        // 6. 4 Montants peripheriques d'empilage (H = 146 mm)
        for (a = [45, 135, 225, 315]) {
            rotate([0, 0, a])
            translate([r_sup - 5.0, 0, ep_tole])
            rotate([90, 0, 90])
            translate([-8, 0, -ep_tole/2])
            extrusion_tole() montant_empilage_2d();
        }
    }
}

module sachet_250ml_gaine100() {
    color("LightCyan", 0.62)
    translate([0, 0, ep_tole + hauteur_sachet/2])
    scale([1.0, 0.26, 1.0])
    hull() {
        translate([0, 0, -hauteur_sachet/2 + 5]) cube([96, 96, 2], center = true);
        cylinder(d = 96, h = hauteur_sachet - 18, center = true);
        translate([0, 0, hauteur_sachet/2 - 5]) cube([96, 96, 2], center = true);
    }
}

module etage_complet(avec_sachets = true) {
    support_un_etage_3d();
    if (avec_sachets) {
        for (alv = alveoles_22) {
            translate([alv[0], alv[1], 0])
            rotate([0, 0, alv[2]])
            sachet_250ml_gaine100();
        }
    }
}

module cuve_et_panier_reference() {
    if (afficher_cuve) {
        color("RoyalBlue", 0.12)
        difference() {
            translate([0, 0, -2]) cylinder(h = cuve_hauteur_int + 2, d = cuve_diam_int + 4);
            cylinder(h = cuve_hauteur_int + 2, d = cuve_diam_int);
        }
        color("Orange", 0.20)
        translate([0, 0, cuve_hauteur_int - enfoncement_couvercle])
        difference() {
            cylinder(h = enfoncement_couvercle, d = cuve_diam_int - 2);
            translate([0, 0, -1]) cylinder(h = enfoncement_couvercle + 2, d = cuve_diam_int - 8);
        }
        color("DimGray", 0.45) {
            for (z_c = [15, 130, 230]) {
                translate([0, 0, z_c])
                rotate_extrude() translate([184.5, 0]) circle(d = 5);
            }
        }
    }
}

// ============================================================================
// 6. SELECTEUR DE VUE PRINCIPAL
// ============================================================================
if (mode_affichage == "double_etage") {
    cuve_et_panier_reference();
    translate([0, 0, panier_fond_z]) etage_complet(afficher_sachets);
    translate([0, 0, panier_fond_z + hauteur_etage]) etage_complet(afficher_sachets);
}
else if (mode_affichage == "simple_etage") {
    cuve_et_panier_reference();
    translate([0, 0, panier_fond_z]) etage_complet(afficher_sachets);
}
else if (mode_affichage == "structure") {
    support_un_etage_3d();
}
else if (mode_affichage == "2d_debits") {
    planche_dxf_2d();
}
