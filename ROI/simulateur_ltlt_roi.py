#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Simulateur energetique, tarifaire et financier (Monte-Carlo 10 000 scenarios)
Projet : AKUINO / LTLT — Unite modulaire de pasteurisation basse temperature (11-12 L)
Architecture simplifiee :
  - Cuve bain-marie isolee Ø 385 x 327 mm + cheminee 22 mm + couvercle sandwich
  - Panier fil inox Ø_int 364 mm (12 bouteilles TO48 = 12 L)
  - Tole de lestage laser Ø 358 mm (universelle bouteilles + sachets)
  - Support laser 2 etages (44 sachets PE 250 mL = 11 L)
  - Recuperation d'energie par seau de pre-chauffe / pre-refroidissement (sans pompe ni ballon solaire)
"""

import math
import random

# ==============================================================================
# 1. PARAMETRES MODIFIABLES (Intervalles P10 / P50 / P90 en FCFA ou unites)
# ==============================================================================
NOMBRE_SCENARIOS = 10000
FCFA_PAR_EUR     = 655.957
SEED             = 42

# Exploitation
LITRES_PAR_JOUR  = 100.0      # 100 L/j (~8 cycles de 12 L)
TRAD_CAPEX_NEUF  = 340000.0   # Installation traditionnelle neuve (FCFA)

# Couts directs locaux (1 poste complet)
COUT_CUVE_PANIER    = (115000.0, 130000.0, 155000.0) # Cuve Ø385x327 + panier Ø364 + couvercle + trepied
COUT_DECOUPE_LASER  = (38000.0,  45000.0,  58000.0)  # Tole lestage Ø358 + support 2 etages 44 sachets
COUT_EQUIP_COMMERCE = (28000.0,  35000.0,  45000.0)  # Rechaud gaz fonte + 3 seaux (1 isole) + quincaillerie
COUT_KIT_AKUINO     = (18000.0,  22000.0,  30000.0)  # Thermometre double sonde + regle + fret/douane
COUT_INSTALLATION   = (22000.0,  30000.0,  45000.0)  # Transport, mise en service, formation

# Structure & marges
OPEX_AKUINO         = (35000.0, 45000.0, 60000.0)    # Quote-part frais fixes
SAV_PCT             = (0.035, 0.050, 0.075)          # Provision SAV / reprise
FX_PCT              = (0.015, 0.025, 0.045)          # Frais bancaires / change
COMMISSION_PCT      = 0.05                           # Commission distribution

# Financement micro-credit cooperatif Ijara (24 mois)
APPORT_CLIENT_PCT   = 0.15
GARANTIE_PRET_PCT   = 0.60
DUREE_CREDIT_MOIS   = 24
TAUX_MUTUELLE_AN    = (0.07, 0.09, 0.12)

# Energie & exploitation
PRIX_GAZ_KG         = (520.0, 650.0, 780.0)          # FCFA/kg butane
JOURS_OUVRES_AN     = (250.0, 300.0, 325.0)
PCI_GAZ_KWH_KG      = 12.8
CP_LAIT_KWH_L_K     = 3.93 / 3600.0                  # ~0.001092 kWh/(L.K)
DELTA_T_CHAUFFE     = 45.0                           # 25°C -> 70°C moyen
COEFF_PERTES_CUVE   = 1.15                           # +15% eau bain-marie & inertie
REND_TRAD           = (0.32, 0.38, 0.43)             # Bruleur ouvert non isole
REND_AKUINO         = (0.56, 0.62, 0.68)             # Cheminee annulaire isolee
RECUP_SEAU_PCT      = (0.22, 0.30, 0.38)             # Recuperation par seau pre-chauffe/pre-refroid.
ECO_ENTRETIEN_AN    = 13000.0                        # Moins d'entretien (pas de chauffe-eau gaz / pompe)

# ==============================================================================
# 2. MOTEUR MONTE-CARLO
# ==============================================================================
def sample_skewed(p10, p50, p90):
    z = random.gauss(0.0, 1.0)
    sigma = (p50 - p10) / 1.28155 if z < 0 else (p90 - p50) / 1.28155
    return max(0.0, p50 + z * sigma)

def percentile(data, p):
    s = sorted(data)
    k = (len(s) - 1) * (p / 100.0)
    f, c = math.floor(k), math.ceil(k)
    return s[int(k)] if f == c else s[f] * (c - k) + s[c] * (k - f)

def main():
    random.seed(SEED)
    res = {k: [] for k in [
        "prix_comptant", "prix_credit", "mensualite", "garantie",
        "eco_mensuelle", "autofin", "roi_surcout", "roi_integral"
    ]}

    for _ in range(NOMBRE_SCENARIOS):
        cout_direct = (
            sample_skewed(*COUT_CUVE_PANIER)
            + sample_skewed(*COUT_DECOUPE_LASER)
            + sample_skewed(*COUT_EQUIP_COMMERCE)
            + sample_skewed(*COUT_KIT_AKUINO)
            + sample_skewed(*COUT_INSTALLATION)
        )
        opex = sample_skewed(*OPEX_AKUINO)
        sav = sample_skewed(*SAV_PCT)
        fx = sample_skewed(*FX_PCT)

        prix_comptant = (cout_direct + opex) / (1.0 - sav - fx - COMMISSION_PCT)
        apport = APPORT_CLIENT_PCT * prix_comptant
        pret = prix_comptant - apport
        taux_m = sample_skewed(*TAUX_MUTUELLE_AN) / 12.0
        mensualite = pret * (taux_m / (1.0 - (1.0 + taux_m) ** (-DUREE_CREDIT_MOIS)))
        prix_credit = apport + mensualite * DUREE_CREDIT_MOIS
        garantie = GARANTIE_PRET_PCT * pret

        prix_gaz = sample_skewed(*PRIX_GAZ_KG)
        jours_an = sample_skewed(*JOURS_OUVRES_AN)
        e_utile_j = LITRES_PAR_JOUR * CP_LAIT_KWH_L_K * DELTA_T_CHAUFFE * COEFF_PERTES_CUVE

        gaz_trad_an = (e_utile_j / sample_skewed(*REND_TRAD) / PCI_GAZ_KWH_KG) * jours_an
        recup = sample_skewed(*RECUP_SEAU_PCT)
        gaz_aku_an = (e_utile_j * (1.0 - recup) / sample_skewed(*REND_AKUINO) / PCI_GAZ_KWH_KG) * jours_an

        eco_an = max(0.0, (gaz_trad_an - gaz_aku_an) * prix_gaz) + ECO_ENTRETIEN_AN
        eco_m = eco_an / 12.0

        surcout = max(0.0, prix_credit - TRAD_CAPEX_NEUF)
        res["prix_comptant"].append(prix_comptant)
        res["prix_credit"].append(prix_credit)
        res["mensualite"].append(mensualite)
        res["garantie"].append(garantie)
        res["eco_mensuelle"].append(eco_m)
        res["autofin"].append((eco_m / mensualite) * 100.0)
        res["roi_surcout"].append(surcout / eco_m if eco_m > 0 else 999.0)
        res["roi_integral"].append(prix_credit / eco_m if eco_m > 0 else 999.0)

    print(f"=== AKUINO / LTLT 12 L — MONTE-CARLO ({NOMBRE_SCENARIOS} scenarios, {LITRES_PAR_JOUR:.0f} L/j) ===")
    lignes = [
        ("Prix comptant installe (FCFA)", "prix_comptant"),
        ("Prix total a credit 24m (FCFA)", "prix_credit"),
        ("Mensualite 24m (FCFA/m)", "mensualite"),
        ("Garantie invest. 60% (FCFA)", "garantie"),
        ("Economie mensuelle gaz+entr.", "eco_mensuelle"),
        ("Taux autofinancement (%)", "autofin"),
        ("ROI surcout vs neuf (mois)", "roi_surcout"),
        ("ROI integral ancien=0 (mois)", "roi_integral"),
    ]
    for label, key in lignes:
        arr = res[key]
        print(f"{label:32s} | P10={percentile(arr,10):9,.0f} | P50={percentile(arr,50):9,.0f} | P80={percentile(arr,80):9,.0f} | P90={percentile(arr,90):9,.0f}")

if __name__ == "__main__":
    main()
