#!/bin/bash
set -e # Arrête le script immédiatement en cas d'erreur OpenSCAD

INPUT_FILE="2_cuve_chauffe_385.scad"
OUTPUT_DIR="export_cuve"
PIECES=("2d_cuve_virole" "2d_cuve_fond" "2d_cheminee" "2d_plateau_rechaud" "2d_couvercle" "2d_pattes_renforts")

mkdir -p "$OUTPUT_DIR"

echo "Génération des fichiers DXF depuis $INPUT_FILE..."

for p in "${PIECES[@]}"; do
echo " -> Export de $p.dxf"
openscad -o "$OUTPUT_DIR/2_${p}.dxf" -D "mode_affichage=\"${p}\"" "$INPUT_FILE"
done

echo "Terminé ! Les fichiers pour la cuve sont dans le dossier '$OUTPUT_DIR/'."

OUTPUT_DIR="export_panier"

mkdir -p "$OUTPUT_DIR"

INPUT_FILE="1_panier_12x1L_385.scad"
PIECES=("2d_cerceaux" "2d_grille_fond" "2d_montants")

echo "Génération des fichiers DXF depuis $INPUT_FILE..."

for p in "${PIECES[@]}"; do
echo " -> Export de $p.dxf"
openscad -o "$OUTPUT_DIR/1_${p}.dxf" -D "mode_affichage=\"${p}\"" "$INPUT_FILE"
done

INPUT_FILE="6_tole_lest_bouteilles_2d"
echo " -> Export de $INPUT_FILE.dxf"
openscad -o "$OUTPUT_DIR/$INPUT_FILE.dxf" "$INPUT_FILE.scad"

INPUT_FILE="7_support_sachets_250ml.scad"
PIECES=("2d_debits")

mkdir -p "$OUTPUT_DIR"

echo "Génération des fichiers DXF depuis $INPUT_FILE..."

for p in "${PIECES[@]}"; do
echo " -> Export de $p.dxf"
openscad -o "$OUTPUT_DIR/7_${p}.dxf" -D "mode_affichage=\"${p}\"" "$INPUT_FILE"
done


echo "Terminé ! Les fichiers sont dans le dossier '$OUTPUT_DIR/'."

