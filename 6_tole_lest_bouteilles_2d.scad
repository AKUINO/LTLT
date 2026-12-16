// ============================================================================
// MODULE 6 (2D UNIQUEMENT) : TOLE PERFOREE TRIANGULAIRE ARRONDIS (12 BOUTEILLES)
// ============================================================================
// Piece 2D pure prete pour export DXF / SVG (F6 -> Fichier -> Exporter en DXF)
// Configuration exacte : triangle central de 3 bouteilles + 9 peripheriques
// Les 9 trous externes forment un triangle equilateral de 3 trous par cote
// (distance perpendiculaire des centres = 103.35 mm, bord des trous = 129.35 mm).
// Le disque Ø 368 mm est coupe droit le long de ces 3 cotes a `marge_bord_trou`
// (par defaut 20 mm devant les trous -> r_meplat = 149.35 mm).
// ============================================================================

$fn = 96;

// Parametres dimensionnels (en mm)
lest_diam          = 358.0; // Diametre hors-tout des 3 sommets arrondis (R = 184 mm)
trou_diam          = 52.0;  // Ø 52 mm (passage libre pour goulots/capsules TO48 = Ø 48 mm)
marge_bord_trou    = 20.0;  // Distance de matiere entre le bord des trous Ø 52 et la coupe droite (ex: 15 a 25 mm)

// Rayon perpendiculaire des 3 coupes droites (103.35 + 26 + marge_bord_trou)
r_meplat           = 103.35 + trou_diam / 2 + marge_bord_trou; // 149.35 mm par defaut

// Positions exactes des 12 bouteilles (3 au centre + 9 peripheriques en triangle)
positions_bouteilles = [
    [ -25.84,   44.75], // Bouteille 1  (triangle central)
    [-103.35,   89.50], // Bouteille 2  (cote gauche - haut)
    [ -25.84,  134.25], // Bouteille 3  (cote haut-droit - gauche)
    [-103.35,    0.00], // Bouteille 4  (cote gauche - milieu)
    [ -25.84,  -44.75], // Bouteille 5  (triangle central)
    [ -25.84, -134.25], // Bouteille 6  (cote bas-droit - gauche)
    [-103.35,  -89.50], // Bouteille 7  (cote gauche - bas)
    [  51.67,  -89.50], // Bouteille 8  (cote bas-droit - milieu)
    [  51.67,   -0.00], // Bouteille 9  (triangle central)
    [ 129.18,   44.75], // Bouteille 10 (cote haut-droit - droite)
    [ 129.18,  -44.75], // Bouteille 11 (cote bas-droit - droite)
    [  51.67,   89.50], // Bouteille 12 (cote haut-droit - milieu)
];

// Percage central en (0,0) : libre entre les 3 bouteilles centrales pour bouton/poignee amovible
avec_trou_poignee_centre = true;
diam_trou_poignee        = 8.2;

// ============================================================================
// GEOMETRIE 2D A PLAT
// ============================================================================
difference() {
    // Disque principal
    circle(d = lest_diam);

    // 1. Les 3 coupes droites le long des 3 cotes a 3 trous (60°, 180°, 300°)
    for (a = [60, 180, 300]) {
        rotate([0, 0, a])
        translate([r_meplat, -250])
        square([200, 500]);
    }

    // 2. Les 12 perforations Ø 52 mm (capsules TO48)
    for (pos = positions_bouteilles) {
        translate([pos[0], pos[1]])
        circle(d = trou_diam);
    }

    // 3. Trou central en (0,0)
    if (avec_trou_poignee_centre) {
        circle(d = diam_trou_poignee);
    }
}