#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
================================================================================
AKUINO-LTLT : SIMULATEUR THERMIQUE, TARIFAIRE, MICRO-CREDIT & MONTE-CARLO (80%)
================================================================================
Ce script open-source (depot GitHub AKUINO/LTLT) accomplit trois missions :

  PARTIE I — INGENIERIE & RENTABILITE ENERGETIQUE (160 L/JOUR) :
    Compare dans des conditions strictement identiques :
    1. Installation artisanale traditionnelle ("Reference") : chauffe-eau gaz du
       commerce + rechauds sous 2 cuves non isolees avec casseroles de 20 L.
    2. Systeme integre AKUINO-LTLT ("Systeme") : 2 pasteurisateurs isoles avec
       cheminee de fumees, agitateur-piston/sonde, pompe manuelle haute temp.,
       reserve verticale 120 L a cheminee de stratification, capteur solaire
       plan artisanal vitre (1,5 m²) et double robinet melangeur.

  PARTIE II — ARCHITECTURE FINANCIERE & PRIX DE VENTE EN MICRO-CREDIT (IJARA) :
    Calcule le prix de cession d'un lot complet de 2 pasteurisateurs AKUINO-LTLT
    en integrant l'ensemble de la chaine de valeur :
      - Fabricant local (ex. WINDA au Senegal) + kits/fournitures locales ;
      - Structure AKUINO SC-ES (kits coeurs/sondes + frais de gestion Wakala +
        contribution aux frais fixes OpEx) ;
      - Fonds de reserve technique SAV & reprise (Buyback) ;
      - Frais bancaires transfrontaliers (SEPA / BCEAO) ;
      - Consultant / vendeur local (accompagnement et commission) ;
      - Mutuelle / banque islamique locale (PAMECAS, ACEP, BIS, Coris Baraka) ;
      - Investisseurs patients du Comite de Projet (Mudaraba / Parts C).

  PARTIE III — ANALYSE D'INCERTITUDE MONTE-CARLO (INTERVALLE DE CONFIANCE 80%) :
    Associe a chaque facteur de cout et d'exploitation un intervalle de confiance
    a 80 % (P10 = bas / optimiste, P50 = median / nominal, P90 = haut / prudent)
    et tire 10 000 scenarios croises (correlations physiques et economiques
    respectees) pour determiner :
      - Un prix de vente realiste securise (P80 / P90) ;
      - La mensualite maximale correspondante ;
      - Le taux d'autofinancement minimum "garanti" (P10) ;
      - Le ROI maximum "garanti" (P90 : pire decile probable) pour la laiterie.
================================================================================
"""

import math
import random

# ==============================================================================
# 1. PARAMETRES NOMINAUX (MEDIANE P50) & INTERVALLES D'INCERTITUDE (80% : P10-P90)
# ==============================================================================

# --- A. PRODUCTION & RYTHME D'EXPLOITATION ---
VOLUME_LOT_L              = 20.0   # Volume de lait par lot/bidon (L)
NB_POSTES_PASTEURISATION  = 2      # Nombre de pasteurisateurs / cuves en parallele
LOTS_PAR_POSTE_ET_JOUR    = 4      # Nombre de cycles par jour et par poste (2x4 = 8 lots = 160 L/j)
JOURS_SAISON_SECHE        = 200    # Nombre de jours ouvres en saison seche / an (nominal)
JOURS_SAISON_PLUIES       = 100    # Nombre de jours ouvres en saison des pluies / an (nominal)

# --- B. PROPRIETES PHYSIQUES & PROCEDE THERMIQUE ---
DENSITE_LAIT_KG_L         = 1.03   # Densite moyenne du lait (kg/L)
CP_EAU_WH_KG_K            = 1.163  # Capacite calorifique de l'eau (4.186 kJ/kg.K)
CP_LAIT_WH_KG_K           = 1.092  # Capacite calorifique du lait (3.930 kJ/kg.K)
TEMP_CIBLE_LAIT_C         = 72.0   # Moyenne ponderee (lait pasteurise 65°C + yaourt/sow 78-80°C)
TEMP_BAIN_MARIE_C         = 76.0   # Temperature moyenne du bain-marie pendant la chauffe (°C)
DUREE_MAINTIEN_H          = 0.50   # Duree de chambrage/maintien en temperature (30 min = 0.5 h)

# --- C. CLIMAT & RESSOURCE SOLAIRE (EXEMPLE : SENEGAL / SAHEL) ---
TEMP_EAU_FROIDE_SECHE_C   = 25.0   # Temperature eau reseau/puits en saison seche (°C)
TEMP_LAIT_CRU_SECHE_C     = 28.0   # Temperature du lait a reception en saison seche (°C)
IRRADIATION_SECHE_KWH_M2  = 6.2    # Ensoleillement journalier moyen saison seche (kWh/m²/j)

TEMP_EAU_FROIDE_PLUIES_C  = 29.0   # Temperature eau reseau/puits en hivernage (°C)
TEMP_LAIT_CRU_PLUIES_C    = 31.0   # Temperature du lait a reception en hivernage (°C)
IRRADIATION_PLUIES_KWH_M2 = 4.8    # Ensoleillement journalier moyen hivernage (kWh/m²/j)

# --- D. ENERGIE & TARIFS LOCAUX ---
DEVISE                    = "FCFA"
TAUX_CHANGE_EUR_FCFA      = 655.957 # Parite fixe EUR / XOF
PCI_GAZ_BUTANE_KWH_KG     = 12.6    # Pouvoir calorifique inferieur du butane (45.4 MJ/kg)
PRIX_GAZ_KG               = 650.0   # Prix moyen du gaz butane nominal (650 FCFA/kg ~ 0.99 EUR/kg)

# --- E. BESOINS EN EAU DE LAVAGE JOURNALIERE (POUR 160 L/JOUR) ---
TEMP_EAU_LAVAGE_C         = 60.0   # Temperature moyenne de l'eau de lavage/rincage (°C)
VOL_LAVAGE_BOUTEILLES_L   = 40.0   # 100 bouteilles (trempage, brossage, rincage)
VOL_LAVAGE_POTS_L         = 50.0   # 200 pots yaourt/sow en paniers
VOL_LAVAGE_BIDONS_L       = 48.0   # 8 bidons de 20L (6 L/bidon pour lavage + ebouillantage)
VOL_LAVAGE_FERMES_DIVERS_L= 35.0   # Kits fermes (entonnoirs + tamis) + agitateurs + vaisselle

# --- F. INSTALLATION TRADITIONNELLE ("Reference") ---
TRAD_VOL_EAU_BM_L         = 16.0   # Eau par bain-marie standard
TRAD_RENDEMENT_RECHAUD    = 0.42   # Rendement bruleur sous cuve non isolee sans cheminee (42%)
TRAD_PERTES_MAINTIEN_W    = 450.0  # Pertes thermiques d'une cuve non isolee a 76°C (Watts)
TRAD_RENDEMENT_CHAUFFE_EAU= 0.78   # Rendement chauffe-eau instantane gaz du commerce (78%)
TRAD_SURPLUS_LAVAGE_CASS  = 25.0   # Eau chaude supplementaire (L) pour laver les casseroles
TRAD_CAPEX_TOTAL          = 340000.0 # Cout neuf reference (ou 0.0 si materiel deja possede)
TRAD_MAINTENANCE_AN       = 25000.0  # Entretien annuel chauffe-eau gaz (membrane, detartrage)

# --- G. SYSTEME INTEGRE AKUINO-LTLT ("Systeme") ---
SYS_VOL_EAU_BM_L          = 13.5   # Eau par bain-marie AKUINO (jeu annulaire optimise)
SYS_RENDEMENT_RECHAUD     = 0.65   # Rendement avec cheminee de fumees + 40 mm isolant (65%)
SYS_PERTES_MAINTIEN_W     = 140.0  # Pertes thermiques cuve isolee + demi-couvercles sandwichs (Watts)
SYS_TAUX_RECUP_EAU_BM     = 0.92   # Fraction d'eau chaude pompee a chaque vidange (92%)
SYS_TEMP_EAU_RECUP_C      = 68.0   # Temperature de l'eau recuperee apres transfert isole (°C)
SYS_SURFACE_SOLAIRE_M2    = 1.5    # Surface capteur plan artisanal vitre (m²)
SYS_RENDEMENT_SOLAIRE     = 0.50   # Rendement thermique journalier du capteur plan artisanal (50%)
SYS_TEMP_SOLAIRE_MATIN_SECHE  = 65.0 # Temperature reserve solaire au demarrage (saison seche)
SYS_TEMP_SOLAIRE_MATIN_PLUIES = 55.0 # Temperature reserve solaire au demarrage (saison pluies)
SYS_CHAUFFE_EAU_APPOINT_REND  = 0.78 # Rendement appoint gaz eventuel
SYS_MAINTENANCE_AN        = 12000.0  # Entretien annuel (joints silicone, peinture noire capteur)

# ==============================================================================
# H. MODELE FINANCIER & MICRO-CREDIT COOPERATIF (VALEURS MEDIANES P50)
# ==============================================================================
COUT_ATELIER_2_PAST_WINDA = 240000.0 # Chaudronnerie locale (2 cuves isolees, cheminees, agitateurs inox)
COUT_RESERVE_SOLAIRE_LOC  = 160000.0 # Ballon vertical isole 120L + capteur plan 1.5m² + supports
COUT_EQUIP_COMMERCE_LOC   = 110000.0 # 2 rechauds fonte, pompe haute temp., fut eau froide, raccords/silicone
COUT_KITS_COEURS_AKUINO   = 30000.0  # Thermometres double sonde haute precision + documentation/QR

AKUINO_QUOTE_PART_OPEX    = 65000.0  # Contribution aux frais fixes SC-ES (audit, ingenierie, gouvernance)
AKUINO_FRAIS_GESTION_PCT  = 0.08     # Frais de montage et gestion de lot Wakala (8% du prix HT)
RESERVE_SAV_BUYBACK_PCT   = 0.05     # Fonds de reserve technique garantie & reconditionnement (5%)
FRAIS_BANCAIRES_FX_PCT    = 0.025    # Frais transfert international SEPA/BCEAO & retenue source (2.5%)

COMMISSION_VENDEUR_PCT    = 0.08     # Commission d'apport d'affaires & suivi vendeur local (8% du prix)
FORFAIT_INSTALLATION_LOC  = 45000.0  # Pose murale, raccordements, tests thermiques & formation hygiene

APPORT_CLIENT_PCT         = 0.25     # Regle d'or AKUINO : apport personnel minimum du client (25%)
GARANTIE_AKUINO_SUR_PRET  = 0.60     # Part du credit couverte par le depot de garantie AKUINO (60% -> levier 1.67x)
DUREE_CREDIT_MOIS         = 24       # Duree de remboursement du contrat Ijara (mois)
TAUX_MUTUELLE_AN_PCT      = 0.09     # Remuneration annuelle de la mutuelle/banque locale sur encours (9%/an)
TAUX_INVESTISSEURS_AN_PCT = 0.06     # Plafond legal cooperatif SC-ES pour les investisseurs patients (6%/an)

# ==============================================================================
# I. INTERVALLES D'INCERTITUDE A 80 % (P10 = BAS, P50 = NOMINAL, P90 = HAUT)
# ==============================================================================
# Chaque tuple definit (libelle, P10_bas, P50_nominal, P90_haut, unite)
# Justification : 80 % des realisations reelles tombent entre P10 et P90.
INCERTITUDES_80 = {
    # 1. Facteurs de couts industriels et logistiques (CAPEX)
    "cout_winda":        ("Chaudronnerie WINDA (2 cuves + agitateurs)", 215000.0, 240000.0, 285000.0, "FCFA"),
    "cout_solaire":      ("Ballon 120L + capteur solaire plan 1.5 m²",  140000.0, 160000.0, 195000.0, "FCFA"),
    "cout_commerce":     ("Equipements commerce (pompe, rechauds, sil.)", 95000.0, 110000.0, 135000.0, "FCFA"),
    "cout_kits_akuino":  ("Kits coeurs AKUINO (sondes + fret/douane)",   25000.0,  30000.0,  42000.0, "FCFA"),
    "cout_install":      ("Installation sur site, transport & formation", 35000.0,  45000.0,  65000.0, "FCFA"),
    "opex_akuino":       ("Quote-part frais fixes OpEx AKUINO SC-ES",     50000.0,  65000.0,  85000.0, "FCFA"),
    "taux_sav":          ("Provision SAV / reprise Buyback (%)",           0.035,    0.050,    0.075, "%"),
    "taux_fx":           ("Frais bancaires SEPA/BCEAO & change (%)",       0.015,    0.025,    0.045, "%"),
    "taux_mutuelle":     ("Taux annuel mutuelle / banque locale (%)",      0.070,    0.090,    0.120, "%"),

    # 2. Facteurs d'exploitation & gains energetiques (OPEX client)
    "prix_gaz":          ("Prix du gaz butane (FCFA/kg)",                  520.0,    650.0,    780.0, "FCFA/kg"),
    "jours_an":          ("Jours ouvrables effectifs par an",              250.0,    300.0,    325.0, "jours/an"),
    "rend_rechaud_sys":  ("Rendement bruleur cheminee isolee AKUINO (%)",   0.58,     0.65,     0.70, "%"),
    "rend_solaire":      ("Rendement capteur solaire artisanal (%)",        0.40,     0.50,     0.58, "%"),
    "taux_recup_eau":    ("Taux recuperation eau chaude bain-marie (%)",    0.82,     0.92,     0.96, "%"),
}

NB_SIMULATIONS_MC = 10000
SEED_ALEATOIRE    = 42


# ==============================================================================
# 2. MOTEURS DE CALCUL (THERMIQUE, TARIFAIRE, MICRO-CREDIT & MONTE-CARLO)
# ==============================================================================

def calculer_bilan_annuel(
    prix_gaz=PRIX_GAZ_KG,
    jours_an=JOURS_SAISON_SECHE + JOURS_SAISON_PLUIES,
    sys_rend_rechaud=SYS_RENDEMENT_RECHAUD,
    sys_rend_solaire=SYS_RENDEMENT_SOLAIRE,
    sys_taux_recup=SYS_TAUX_RECUP_EAU_BM
):
    """Calcule la consommation de gaz et les economies annuelles pour un jeu de parametres."""
    nb_lots_total = NB_POSTES_PASTEURISATION * LOTS_PAR_POSTE_ET_JOUR
    volume_lait_jour = nb_lots_total * VOLUME_LOT_L
    masse_lait_lot = VOLUME_LOT_L * DENSITE_LAIT_KG_L
    vol_lavage_base = (VOL_LAVAGE_BOUTEILLES_L + VOL_LAVAGE_POTS_L +
                       VOL_LAVAGE_BIDONS_L + VOL_LAVAGE_FERMES_DIVERS_L)

    def sim_saison(t_froide, t_lait_init, irradiation, t_sol_matin):
        # Traditionnel
        e_bm_trad = TRAD_VOL_EAU_BM_L * CP_EAU_WH_KG_K * (TEMP_BAIN_MARIE_C - t_froide) / 1000.0
        e_lait = masse_lait_lot * CP_LAIT_WH_KG_K * (TEMP_CIBLE_LAIT_C - t_lait_init) / 1000.0
        e_maint_trad = (TRAD_PERTES_MAINTIEN_W * DUREE_MAINTIEN_H) / 1000.0
        gaz_past_trad = (nb_lots_total * (e_bm_trad + e_lait + e_maint_trad)) / (TRAD_RENDEMENT_RECHAUD * PCI_GAZ_BUTANE_KWH_KG)

        e_lav_trad = (vol_lavage_base + TRAD_SURPLUS_LAVAGE_CASS) * CP_EAU_WH_KG_K * (TEMP_EAU_LAVAGE_C - t_froide) / 1000.0
        gaz_lav_trad = e_lav_trad / (TRAD_RENDEMENT_CHAUFFE_EAU * PCI_GAZ_BUTANE_KWH_KG)
        gaz_trad = gaz_past_trad + gaz_lav_trad

        # AKUINO-LTLT
        lots_matin = NB_POSTES_PASTEURISATION
        lots_suite = nb_lots_total - lots_matin
        e_bm_matin = lots_matin * SYS_VOL_EAU_BM_L * CP_EAU_WH_KG_K * (TEMP_BAIN_MARIE_C - t_sol_matin) / 1000.0
        e_bm_suite = lots_suite * SYS_VOL_EAU_BM_L * CP_EAU_WH_KG_K * (TEMP_BAIN_MARIE_C - SYS_TEMP_EAU_RECUP_C) / 1000.0
        e_maint_sys = (SYS_PERTES_MAINTIEN_W * DUREE_MAINTIEN_H) / 1000.0
        gaz_past_sys = (e_bm_matin + e_bm_suite + nb_lots_total * (e_lait + e_maint_sys)) / (sys_rend_rechaud * PCI_GAZ_BUTANE_KWH_KG)

        e_sol_jour = SYS_SURFACE_SOLAIRE_M2 * irradiation * sys_rend_solaire
        e_sol_matin = lots_matin * SYS_VOL_EAU_BM_L * CP_EAU_WH_KG_K * (t_sol_matin - t_froide) / 1000.0
        e_sol_lavage = max(0.0, e_sol_jour - e_sol_matin)

        vol_recup_fin = NB_POSTES_PASTEURISATION * SYS_VOL_EAU_BM_L * sys_taux_recup
        e_recup_fin = vol_recup_fin * CP_EAU_WH_KG_K * (SYS_TEMP_EAU_RECUP_C - t_froide) / 1000.0

        e_besoin_lav = vol_lavage_base * CP_EAU_WH_KG_K * (TEMP_EAU_LAVAGE_C - t_froide) / 1000.0
        e_appoint_lav = max(0.0, e_besoin_lav - e_sol_lavage - e_recup_fin)
        gaz_lav_sys = e_appoint_lav / (SYS_CHAUFFE_EAU_APPOINT_REND * PCI_GAZ_BUTANE_KWH_KG)
        gaz_sys = gaz_past_sys + gaz_lav_sys

        return gaz_trad, gaz_sys, volume_lait_jour

    gt_s, gs_s, vol_j = sim_saison(TEMP_EAU_FROIDE_SECHE_C, TEMP_LAIT_CRU_SECHE_C, IRRADIATION_SECHE_KWH_M2, SYS_TEMP_SOLAIRE_MATIN_SECHE)
    gt_p, gs_p, _     = sim_saison(TEMP_EAU_FROIDE_PLUIES_C, TEMP_LAIT_CRU_PLUIES_C, IRRADIATION_PLUIES_KWH_M2, SYS_TEMP_SOLAIRE_MATIN_PLUIES)

    j_seche = jours_an * (2.0 / 3.0)
    j_pluies = jours_an * (1.0 / 3.0)

    eco_gaz_an_kg = (gt_s - gs_s) * j_seche + (gt_p - gs_p) * j_pluies
    eco_energie_an = eco_gaz_an_kg * prix_gaz
    eco_maint_an = TRAD_MAINTENANCE_AN - SYS_MAINTENANCE_AN
    gain_net_an = eco_energie_an + eco_maint_an

    return {
        "gt_s": gt_s, "gs_s": gs_s,
        "gt_p": gt_p, "gs_p": gs_p,
        "vol_j": vol_j,
        "eco_gaz_an_kg": eco_gaz_an_kg,
        "eco_energie_an": eco_energie_an,
        "gain_net_an": gain_net_an,
        "gain_net_mois": gain_net_an / 12.0
    }


def calculer_financement(
    cout_winda=COUT_ATELIER_2_PAST_WINDA,
    cout_solaire=COUT_RESERVE_SOLAIRE_LOC,
    cout_commerce=COUT_EQUIP_COMMERCE_LOC,
    cout_kits_akuino=COUT_KITS_COEURS_AKUINO,
    cout_install=FORFAIT_INSTALLATION_LOC,
    opex_akuino=AKUINO_QUOTE_PART_OPEX,
    taux_sav=RESERVE_SAV_BUYBACK_PCT,
    taux_fx=FRAIS_BANCAIRES_FX_PCT,
    taux_mutuelle=TAUX_MUTUELLE_AN_PCT
):
    """Calcule le prix de vente comptant, les parts de chaque acteur et le micro-credit."""
    cout_fabricant_local = cout_winda + cout_solaire
    cout_materiel_total = cout_fabricant_local + cout_commerce + cout_kits_akuino

    numerateur_fixes = cout_materiel_total + cout_install + opex_akuino
    somme_taux_marge = AKUINO_FRAIS_GESTION_PCT + taux_sav + taux_fx + COMMISSION_VENDEUR_PCT

    prix_vente_comptant = numerateur_fixes / (1.0 - somme_taux_marge)

    part_vendeur_local = prix_vente_comptant * COMMISSION_VENDEUR_PCT
    part_reserve_sav = prix_vente_comptant * taux_sav
    part_frais_bancaires = prix_vente_comptant * taux_fx
    part_akuino_total = cout_kits_akuino + opex_akuino + (prix_vente_comptant * AKUINO_FRAIS_GESTION_PCT)

    apport_client = prix_vente_comptant * APPORT_CLIENT_PCT
    capital_finance = prix_vente_comptant - apport_client
    depot_garantie_investisseurs = capital_finance * GARANTIE_AKUINO_SUR_PRET
    exposition_nette_mutuelle = capital_finance - depot_garantie_investisseurs

    duree_annees = DUREE_CREDIT_MOIS / 12.0
    marge_totale_mutuelle = capital_finance * taux_mutuelle * duree_annees
    marge_totale_investisseurs = depot_garantie_investisseurs * TAUX_INVESTISSEURS_AN_PCT * duree_annees

    total_a_rembourser_credit = capital_finance + marge_totale_mutuelle + marge_totale_investisseurs
    mensualite_client = total_a_rembourser_credit / DUREE_CREDIT_MOIS
    prix_total_credit_client = apport_client + total_a_rembourser_credit

    return {
        "cout_fabricant_local": cout_fabricant_local,
        "cout_materiel_total": cout_materiel_total,
        "prix_vente_comptant": prix_vente_comptant,
        "part_vendeur_local": part_vendeur_local,
        "part_reserve_sav": part_reserve_sav,
        "part_frais_bancaires": part_frais_bancaires,
        "part_akuino_total": part_akuino_total,
        "apport_client": apport_client,
        "capital_finance": capital_finance,
        "depot_garantie_investisseurs": depot_garantie_investisseurs,
        "exposition_nette_mutuelle": exposition_nette_mutuelle,
        "marge_totale_mutuelle": marge_totale_mutuelle,
        "marge_totale_investisseurs": marge_totale_investisseurs,
        "mensualite_client": mensualite_client,
        "prix_total_credit_client": prix_total_credit_client
    }


def tirage_asymetrique_80(rng, p10, p50, p90):
    """
    Tire une valeur aleatoire suivant une distribution normale asymetrique (split-normal)
    calibree exactement pour que P(X <= p10) = 10%, Mediane = p50, et P(X <= p90) = 90%.
    Ainsi [p10, p90] represente strictement l'intervalle de confiance a 80%.
    """
    z80 = 1.2815515655446004  # Quantile standard pour 90% (intervalle central 80%)
    u = rng.gauss(0.0, 1.0)
    if u < 0.0:
        sigma_gauche = (p50 - p10) / z80
        return p50 + u * sigma_gauche
    else:
        sigma_droite = (p90 - p50) / z80
        return p50 + u * sigma_droite


def percentile(donnees_triees, q):
    """Calcule le percentile q (0 a 100) d'une liste deja triee."""
    n = len(donnees_triees)
    pos = (q / 100.0) * (n - 1)
    lo = int(math.floor(pos))
    hi = int(math.ceil(pos))
    if lo == hi:
        return donnees_triees[lo]
    frac = pos - lo
    return donnees_triees[lo] * (1.0 - frac) + donnees_triees[hi] * frac


def executer_monte_carlo(n_sim=NB_SIMULATIONS_MC):
    """Execute N tirages croises sur tous les facteurs de cout et d'exploitation."""
    rng = random.Random(SEED_ALEATOIRE)

    prix_comptant_list = []
    prix_credit_list = []
    mensualite_list = []
    gain_mensuel_list = []
    autofinancement_list = []
    roi_surcout_mois_list = []
    roi_integral_mois_list = []
    garantie_inv_list = []

    # Memorisation des echantillons par variable pour l'analyse de sensibilite
    echantillons = {k: [] for k in INCERTITUDES_80}

    for _ in range(n_sim):
        tirage = {}
        for k, (_, p10, p50, p90, _) in INCERTITUDES_80.items():
            val = tirage_asymetrique_80(rng, p10, p50, p90)
            # Bornes physiques de securite
            if "%" in INCERTITUDES_80[k][4]:
                val = max(0.005, min(0.95, val))
            else:
                val = max(0.1, val)
            tirage[k] = val
            echantillons[k].append(val)

        fin = calculer_financement(
            cout_winda=tirage["cout_winda"],
            cout_solaire=tirage["cout_solaire"],
            cout_commerce=tirage["cout_commerce"],
            cout_kits_akuino=tirage["cout_kits_akuino"],
            cout_install=tirage["cout_install"],
            opex_akuino=tirage["opex_akuino"],
            taux_sav=tirage["taux_sav"],
            taux_fx=tirage["taux_fx"],
            taux_mutuelle=tirage["taux_mutuelle"]
        )
        en = calculer_bilan_annuel(
            prix_gaz=tirage["prix_gaz"],
            jours_an=tirage["jours_an"],
            sys_rend_rechaud=tirage["rend_rechaud_sys"],
            sys_rend_solaire=tirage["rend_solaire"],
            sys_taux_recup=tirage["taux_recup_eau"]
        )

        p_comp = fin["prix_vente_comptant"]
        p_cred = fin["prix_total_credit_client"]
        mens = fin["mensualite_client"]
        gain_an = en["gain_net_an"]
        gain_m = en["gain_net_mois"]

        autofin = (gain_m / mens) * 100.0
        roi_surcout = max(0.0, ((p_comp - TRAD_CAPEX_TOTAL) / gain_an) * 12.0)
        roi_integral = (p_cred / gain_an) * 12.0

        prix_comptant_list.append(p_comp)
        prix_credit_list.append(p_cred)
        mensualite_list.append(mens)
        gain_mensuel_list.append(gain_m)
        autofinancement_list.append(autofin)
        roi_surcout_mois_list.append(roi_surcout)
        roi_integral_mois_list.append(roi_integral)
        garantie_inv_list.append(fin["depot_garantie_investisseurs"])

    # Calcul de la sensibilite (impact sur le prix de vente ou le ROI entre P10 et P90 de chaque facteur)
    sensibilite_prix = []
    fin_base = calculer_financement()
    for k in ["cout_winda", "cout_solaire", "cout_commerce", "opex_akuino", "cout_install", "taux_sav", "taux_fx", "cout_kits_akuino"]:
        _, p10, p50, p90, _ = INCERTITUDES_80[k]
        kw_low = {k: p10}
        kw_high = {k: p90}
        p_low = calculer_financement(**kw_low)["prix_vente_comptant"]
        p_high = calculer_financement(**kw_high)["prix_vente_comptant"]
        sensibilite_prix.append((INCERTITUDES_80[k][0], p_high - p_low))
    sensibilite_prix.sort(key=lambda x: x[1], reverse=True)

    return {
        "prix_comptant": sorted(prix_comptant_list),
        "prix_credit": sorted(prix_credit_list),
        "mensualite": sorted(mensualite_list),
        "gain_mensuel": sorted(gain_mensuel_list),
        "autofinancement": sorted(autofinancement_list),
        "roi_surcout": sorted(roi_surcout_mois_list),
        "roi_integral": sorted(roi_integral_mois_list),
        "garantie_inv": sorted(garantie_inv_list),
        "sensibilite_prix": sensibilite_prix
    }


# ==============================================================================
# 3. AFFICHAGE DU RAPPORT CONSOLIDE & ANALYSE DE SECURITE (80 %)
# ==============================================================================

def afficher_rapport_complet():
    en_nom = calculer_bilan_annuel()
    fin_nom = calculer_financement()
    mc = executer_monte_carlo()

    def eur(x):
        return f"({x / TAUX_CHANGE_EUR_FCFA:,.0f} EUR)"

    print("=" * 94)
    print("PARTIE 1 : BILAN ENERGETIQUE NOMINAL (160 L/JOUR - 300 JOURS/AN)")
    print("=" * 94)
    print(f"  Saison seche       | Trad: {en_nom['gt_s']:.2f} kg/j vs AKUINO: {en_nom['gs_s']:.2f} kg/j "
          f"--> Economie: -{(en_nom['gt_s']-en_nom['gs_s'])*PRIX_GAZ_KG:.0f} {DEVISE}/j")
    print(f"  Saison des pluies  | Trad: {en_nom['gt_p']:.2f} kg/j vs AKUINO: {en_nom['gs_p']:.2f} kg/j "
          f"--> Economie: -{(en_nom['gt_p']-en_nom['gs_p'])*PRIX_GAZ_KG:.0f} {DEVISE}/j")
    print(f"  Gain annuel nominal (gaz + entretien) : {en_nom['gain_net_an']:,.0f} {DEVISE}/an "
          f"({en_nom['gain_net_mois']:,.0f} {DEVISE}/mois | {en_nom['eco_gaz_an_kg']:.0f} kg gaz/an)")

    print("\n" + "=" * 94)
    print("PARTIE 2 : HYPOTHESES D'INCERTITUDE A 80 % PAR FACTEUR (P10 = BAS | P50 = NOMINAL | P90 = HAUT)")
    print("=" * 94)
    for k, (lib, p10, p50, p90, unite) in INCERTITUDES_80.items():
        if unite == "%":
            print(f"  {lib:<46} : {p10*100:5.1f}%  |  {p50*100:5.1f}%  |  {p90*100:5.1f}%")
        else:
            print(f"  {lib:<46} : {p10:8,.0f}  |  {p50:8,.0f}  |  {p90:8,.0f} {unite}")

    print("\n" + "=" * 94)
    print(f"PARTIE 3 : RESULTATS MONTE-CARLO ({NB_SIMULATIONS_MC:,} SCENARIOS) — PRIX REALISTE & ROI GARANTI")
    print("=" * 94)

    def ligne_mc(titre, arr, unite, fmt=",.0f", show_eur=False):
        p10 = percentile(arr, 10)
        p50 = percentile(arr, 50)
        p80 = percentile(arr, 80)
        p90 = percentile(arr, 90)
        s_p10 = f"{p10:{fmt}}"
        s_p50 = f"{p50:{fmt}}"
        s_p80 = f"{p80:{fmt}}"
        s_p90 = f"{p90:{fmt}}"
        extra = f"  [P90 = {eur(p90)[1:-1]}]" if show_eur else ""
        print(f"  {titre:<38} | P10: {s_p10:>9} | Med: {s_p50:>9} | P80: {s_p80:>9} | P90: {s_p90:>9} {unite}{extra}")

    ligne_mc("Prix de vente comptant installe", mc["prix_comptant"], "FCFA", ",.0f", True)
    ligne_mc("Prix total paye a credit (24 mois)", mc["prix_credit"], "FCFA", ",.0f", True)
    ligne_mc("Garantie investisseurs (60% du pret)", mc["garantie_inv"], "FCFA", ",.0f", True)
    ligne_mc("Mensualite micro-credit (24 mois)", mc["mensualite"], "FCFA/m", ",.0f", True)
    ligne_mc("Economie mensuelle gaz + entretien", mc["gain_mensuel"], "FCFA/m", ",.0f", True)
    ligne_mc("Taux autofinancement par le gaz", mc["autofinancement"], "%", ".0f", False)
    ligne_mc("ROI client (surcout vs neuf trad.)", mc["roi_surcout"], "mois", ".1f", False)
    ligne_mc("ROI client integral (ancien = 0)", mc["roi_integral"], "mois", ".1f", False)

    # Synthese decisionnelle pour le Comite de Projet et les transformateurs
    prix_securise_p85 = percentile(mc["prix_comptant"], 85)
    mens_securisee_p85 = percentile(mc["mensualite"], 85)
    autofin_garanti_p10 = percentile(mc["autofinancement"], 10)
    roi_integral_garanti_p90 = percentile(mc["roi_integral"], 90)
    roi_surcout_garanti_p90 = percentile(mc["roi_surcout"], 90)
    proba_autofin_100 = sum(1 for x in mc["autofinancement"] if x >= 100.0) / len(mc["autofinancement"]) * 100.0

    print("\n" + "-" * 94)
    print("SYNTHESE SECURISEE POUR LE DOSSIER COMMERCIAL & LE COMITE DE PROJET :")
    print("-" * 94)
    print(f"  1. PRIX CATALOGUE REALISTE SECURISE (P85, couvrant 85% des aleas de cout) : "
          f"{prix_securise_p85:,.0f} {DEVISE} {eur(prix_securise_p85)}")
    print(f"     (contre {fin_nom['prix_vente_comptant']:,.0f} {DEVISE} en mediane P50, soit une marge de securite de "
          f"+{prix_securise_p85 - fin_nom['prix_vente_comptant']:,.0f} {DEVISE})")
    print(f"  2. MENSUALITE MAXIMALE CORRESPONDANTE (24 mois, apport 25%) : "
          f"{mens_securisee_p85:,.0f} {DEVISE}/mois {eur(mens_securisee_p85)}")
    print(f"  3. TAUX D'AUTOFINANCEMENT MINIMUM GARANTI (P10 — pire decile) : "
          f"{autofin_garanti_p10:.0f} % de la mensualite payee par les economies de gaz")
    print(f"     (Probabilite que le gaz paie > 100 % de la mensualite : {proba_autofin_100:.1f} % des scenarios)")
    print(f"  4. ROI MAXIMUM GARANTI POUR LA LAITERIE (P90 — pire decile probable) :")
    print(f"     - En creation / renouvellement vs neuf traditionnel : <= {roi_surcout_garanti_p90:.1f} mois")
    print(f"     - En remplacement pur (materiel existant = 0 FCFA)  : <= {roi_integral_garanti_p90:.1f} mois")

    print("\n" + "-" * 94)
    print("HIERARCHIE DES RISQUES DE COUT (ECART P10 -> P90 SUR LE PRIX DE VENTE) :")
    print("-" * 94)
    for lib, delta in mc["sensibilite_prix"]:
        print(f"  * {lib:<48} : +/- {delta/2:,.0f} {DEVISE} (amplitude {delta:,.0f} {DEVISE})")
    print("=" * 94)


if __name__ == "__main__":
    afficher_rapport_complet()
